$ErrorActionPreference = 'Stop'

$countriesUrl = 'https://raw.githubusercontent.com/mledoze/countries/master/countries.json'
$ratesUrl = 'https://open.er-api.com/v6/latest/USD'

$countries = (Invoke-WebRequest -UseBasicParsing -Uri $countriesUrl).Content | ConvertFrom-Json
$rateData = (Invoke-WebRequest -UseBasicParsing -Uri $ratesUrl).Content | ConvertFrom-Json
$rates = $rateData.rates

$langMap = @{
  ara='ar'; bos='bs'; bul='bg'; cat='ca'; ces='cs'; dan='da'; deu='de'; ell='el'; eng='en';
  spa='es'; est='et'; fas='fa'; fin='fi'; fra='fr'; gle='ga'; guj='gu'; heb='he'; hin='hi';
  hrv='hr'; hun='hu'; hye='hy'; ind='id'; isl='is'; ita='it'; jpn='ja'; kan='kn'; kaz='kk';
  kor='ko'; lit='lt'; lav='lv'; mkd='mk'; mal='ml'; msa='ms'; nld='nl'; nor='nb'; pan='pa';
  pol='pl'; por='pt'; ron='ro'; rus='ru'; slk='sk'; slv='sl'; srp='sr'; sqi='sq'; swe='sv';
  tam='ta'; tel='te'; tha='th'; tur='tr'; ukr='uk'; urd='ur'; uzb='uz'; vie='vi'; zho='zh'; prs='fa'
}

$rows = @()
foreach ($c in $countries) {
  if ($c.independent -ne $true) { continue }

  $currency = @($c.currencies.PSObject.Properties.Name)[0]
  if (-not $currency) { $currency = 'USD' }
  $currencyOverrides = @{ 'ZW' = 'ZWG' }
  if ($currencyOverrides.ContainsKey($c.cca2)) { $currency = $currencyOverrides[$c.cca2] }

  $rate = $rates.$currency
  if (-not $rate) {
    if ($currency -eq 'KPW') { $rate = 900 }
    else { $rate = 1 }
  }
  $rate = [math]::Round([double]$rate, 6)

  $lang = @($c.languages.PSObject.Properties.Name)[0]
  if (-not $lang) { $lang = 'en' }
  $langOverrides = @{ 'ZW' = 'en' }
  if ($langOverrides.ContainsKey($c.cca2)) { $lang = $langOverrides[$c.cca2] }
  if ($langMap.ContainsKey($lang)) { $lang = $langMap[$lang] }

  $base = $lang.Substring(0, 2)
  $translation = switch ($base) {
    'en' { if ($c.cca2 -eq 'GB') { 'en-GB' } else { 'en-US' } }
    'es' { 'es-ES' }
    'fr' { 'fr-FR' }
    'de' { 'de-DE' }
    'pt' { 'pt-BR' }
    default { 'en-US' }
  }

  $locale = "$lang-$($c.cca2)"
  $flag = -join ($c.cca2.ToUpper().ToCharArray() | ForEach-Object { [char]::ConvertFromUtf32(0x1F1E6 + [int][char]$_ - 65) })
  $name = $c.name.common
  $rows += '  ["{0}","{1}","{2}","{3}","{4}",{5},"{6}"]' -f $name, $c.cca2, $currency, $locale, $translation, $rate, $flag
}

$sorted = $rows | Sort-Object
$out = "window.REGION_DATA = [`n" + ($sorted -join ",`n") + "`n];`n"

$target = 'C:\ADAM\web\assets\data\regions.js'
New-Item -ItemType Directory -Force -Path (Split-Path $target) | Out-Null
Set-Content -Path $target -Value $out -Encoding UTF8
"Wrote $($sorted.Count) countries to $target"
