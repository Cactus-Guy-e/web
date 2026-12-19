$ErrorActionPreference = 'Stop'

$strings = [ordered]@{
  greeting = 'Hello, Sandwich Lover!'
  tagline = 'Eat Fresh. Live Fresh.'
  navHome = 'Home'
  navMenu = 'Menu'
  navOffers = 'Offers'
  navAbout = 'About'
  navSupport = 'Support'
  searchPlaceholder = 'Search your favorite sandwich...'
  regionTitle = 'Language & region'
  searchResults = 'Search Results'
  showing = 'Showing'
  resultSuffix = 'results for'
  clearSearch = 'Clear search'
  noMatches = 'No sandwiches match your search. Try another ingredient or category.'
  popularSubs = 'Popular Subs'
  popularSubDesc = 'Fresh picks, made just the way you like them.'
  viewAll = 'View All'
  offerEyebrow = 'Exclusive Offer'
  offerHeading = 'Up to 25% Off'
  offerSub = 'On selected combos'
  orderNow = 'Order Now'
  aboutHeading = 'Fresh By Design'
  supportHeading = 'Need a Hand?'
  supportDesc = 'Questions about your order? Our team is happy to help.'
  callTitle = 'Call our team'
  callDesc = 'Every day, 8am - 10pm'
  emailTitle = 'Send an email'
  emailDesc = 'We reply within one business day'
  chatTitle = 'Live chat'
  chatDesc = 'Get answers in just a few minutes'
  onlineNow = 'Online now'
  faqTitle = 'Frequently Asked Questions'
  needHelp = 'Need help?'
  yourBag = 'Your Bag'
  emptyBag = 'Your bag is empty'
  emptyBagDesc = 'Add a sandwich to get started.'
  subtotal = 'Subtotal'
  taxesCalc = 'Taxes calculated at checkout'
  checkout = 'Checkout'
  viewDetails = 'View details'
  addToBag = 'Add to Bag'
  aboutThis = 'About this sandwich'
  whatsInside = "What's inside"
  nutrition = 'Nutrition'
  chooseSize = 'Choose your size'
  pickBread = 'Pick your bread'
  makeItYours = 'Make it yours'
  included = 'Included'
  footerSupport = 'Customer Support'
  copyright = '© 2026 Steaming Chef. All rights reserved.'
  name_italian = 'Italian B.M.T.'
  name_chicken = 'Chicken Teriyaki'
  name_veggie = 'Veggie Delite'
  name_turkey = 'Turkey Breast'
  name_spicy = 'Spicy Italian'
  name_meatball = 'Meatball Marinara'
  name_wrap1 = 'Chicken Caesar Wrap'
  name_wrap2 = 'Spicy Veggie Wrap'
  name_salad1 = 'Garden Fresh Salad'
  name_drink1 = 'Fresh Lemonade'
  name_cookie1 = 'Chocolate Chip Cookie'
  name_side1 = 'Crispy Side Fries'
  taxLabel = 'Tax (8%)'
  totalLabel = 'Total'
  chatReplyCustomize = 'Just tap any sandwich! You can pick your size, bread, and extras before adding it to your bag.'
  chatReplyTrack = 'Your order is being freshly made. Most orders are ready in 5-10 minutes - we will show a notification when it is ready.'
  chatReplyDelivery = 'Delivery is available on selected combos. Call us at 1 (800) 555-0142 and we will check your area.'
  chatReplyDefault = 'Thanks for reaching out! A member of our team will jump in shortly. For anything urgent, give us a call.'
  heroLimited = 'Limited Time'
  heroBigFlavor = 'Big Flavor.'
  heroFreshChoice = 'Fresh Choice.'
  heroDesc1 = 'Made fresh. Made for you. Every single time.'
  heroBuildEyebrow = 'Build Your Own'
  heroBuildTitle1 = 'Your Sub.'
  heroBuildTitle2 = 'Your Rules.'
  heroBuildDesc = 'Pick your bread, pile on the good stuff, and make it yours.'
  buildASub = 'Build a Sub'
  heroFreshEyebrow = 'Fresh Daily'
  heroVeggieTitle1 = 'Veggie Good.'
  heroVeggieTitle2 = 'All Green.'
  heroVeggieDesc = 'Crunchy, colorful, and packed with plants. Guilt-free and delicious.'
  catAll = 'All'
  catSubs = 'Subs'
  catWraps = 'Wraps'
  catSalads = 'Salads'
  catDrinks = 'Drinks'
  catCookies = 'Cookies'
  catSides = 'Sides'
  badgeBestseller = 'BESTSELLER'
  badgePopular = 'POPULAR'
  badgeLowCal = 'LOW CAL'
  badgeFavorite = 'FAVORITE'
  badgeSpicy = 'SPICY'
  badgeClassic = 'CLASSIC'
  badgeCold = 'COLD'
  badgeBakedFresh = 'BAKED FRESH'
  badgeShareable = 'SHAREABLE'
  size6 = '6 inch'
  size12 = '12 inch'
  breadItalian = 'Italian'
  breadWheat = 'Wheat'
  breadFlatbread = 'Flatbread'
  breadLettuce = 'Lettuce Wrap'
  extraAvocado = 'Avocado'
  extraBacon = 'Crispy Bacon'
  extraCheese = 'Extra Cheese'
  extraPeppers = 'Banana Peppers'
  val1Title = 'Made Fresh Daily'
  val1Desc = 'Baked bread, crisp veggies, and ingredients prepped every morning.'
  val2Title = 'Ready in Minutes'
  val2Desc = 'Order ahead and skip the line. Your sub is waiting when you arrive.'
  val3Title = 'Built Your Way'
  val3Desc = 'Every bread, spread, and topping is a choice. Nothing is one-size-fits-all.'
  chatWithUs = 'Chat with us'
  faq1Q = 'How do I customize my sub?'
  faq1A = 'Tap any sandwich to choose your size, bread, and extra toppings. Your price updates as you build it.'
  faq2Q = 'Can I order ahead and pick up?'
  faq2A = "Yes! Add items to your bag, check out, and we'll have everything ready when you arrive."
  faq3Q = 'What are your opening hours?'
  faq3A = "We're open seven days a week, from 8am to 10pm. Fresh bread is baked every morning."
  faq4Q = 'Do you offer delivery?'
  faq4A = 'Delivery is available on selected combos. Chat with us or call your local store for details.'
  drawerAbout = 'About us'
  drawerFresh = 'Fresh is'
  drawerBetter = 'always better.'
  drawerOrderAhead = 'Order ahead and pick up in minutes.'
  searchCountries = 'Search countries'
  cartWaiting = 'Your order is waiting'
  cartItem = 'item in your bag'
  cartItems = 'items in your bag'
  regular = 'Regular'
  supportTitle = 'Support'
  supportOnline = "We're online"
  chatWelcome = 'Hi there! Welcome to Steaming Chef support. How can we help today?'
  chatPrompt1 = 'Customize a sub'
  chatPrompt2 = 'Track my order'
  chatPrompt3 = 'Delivery info'
  typeMessage = 'Type your message'
  callLink = 'Call'
  emailLink = 'Email'
  checkoutTitle = 'Checkout'
  step1 = 'Step 1 of 3 - Your details'
  step2 = 'Step 2 of 3 - Payment'
  stepDone = 'Order confirmed'
  howOrder = 'How would you like your order?'
  pickup = 'Pickup'
  pickupDesc = 'Ready in 10 minutes'
  delivery = 'Delivery'
  deliveryDesc = 'To your door in 25 minutes'
  yourName = 'Your name'
  phoneNumber = 'Phone number'
  emailAddress = 'Email address'
  deliveryAddress = 'Delivery address'
  continuePayment = 'Continue to payment'
  paymentMethod = 'Payment method'
  cardEnding = 'Card ending in 4242'
  cashPickup = 'Cash on pickup'
  digitalWallet = 'Digital wallet'
  back = 'Back'
  placeOrder = 'Place order'
  orderPlaced = 'Order Placed!'
  thanksPrefix = 'Thanks,'
  thanksSuffix = '. Your food is being made fresh.'
  orderNumber = 'Order number'
  estimatedTime = 'Estimated time'
  orderType = 'Order type'
  totalPaid = 'Total paid'
  backToMenu = 'Back to menu'
  errName = 'Please enter your name.'
  errPhone = 'Please enter a phone number.'
  errAddress = 'Please enter a delivery address.'
  toastAdded = 'Added to bag'
  toastOrder = 'Order placed! Watch for your confirmation.'
  toastNotify = 'You have 3 new offers waiting'
  toastFilter = 'Tip: tap a category to filter the menu'
  toastProfile = 'Profile coming soon - enjoy your sandwich!'
  desc_italian = 'Genoa salami, spicy pepperoni, Black Forest ham & cheese'
  desc_chicken = 'Grilled chicken, teriyaki sauce, lettuce, tomatoes, onions & cheese'
  desc_veggie = 'Fresh lettuce, tomatoes, cucumbers, green peppers, onions & olives'
  desc_turkey = 'Tender turkey breast with crisp lettuce and tomato'
  desc_spicy = 'Pepperoni, salami, provolone, banana peppers & spicy mustard'
  desc_meatball = 'Juicy meatballs in marinara with melted cheese'
  desc_wrap1 = 'Grilled chicken, romaine, parmesan & creamy Caesar dressing'
  desc_wrap2 = 'Crisp veggies, hummus and a kick of chipotle sauce'
  desc_salad1 = 'A colorful bowl of greens, tomatoes, cucumbers & olives'
  desc_drink1 = 'Real lemons, lightly sweetened and served ice cold'
  desc_cookie1 = 'Soft-baked with gooey chocolate chips in every bite'
  desc_side1 = 'Golden, salted and perfect for dipping'
  long_italian = 'Our most-loved sub, stacked with Genoa salami, spicy pepperoni and Black Forest ham, then finished with melty cheese and crisp vegetables. Toasted on fresh-baked Italian bread and dressed with your choice of sauce - it is a classic for a reason.'
  long_chicken = 'Tender grilled chicken breast glazed in our sweet-savory teriyaki sauce, layered with lettuce, tomatoes, onions and melted cheese. A satisfying, protein-packed favorite that tastes like it came straight off the grill.'
  long_veggie = 'A garden of crunch in every bite. Fresh lettuce, tomatoes, cucumbers, green peppers, onions and olives piled high on your choice of bread. Light, bright, and full of flavor - proof that vegetables can be the main event.'
  long_turkey = 'Slow-roasted, thin-sliced turkey breast with a delicate, savory flavor. We pair it with crisp lettuce, ripe tomato and your favorite sauce for a clean, classic sub that never disappoints.'
  long_spicy = 'For people who like a little heat. Pepperoni and salami are layered with provolone, tangy banana peppers and spicy mustard, then toasted until the cheese melts. Bold, salty and wonderfully messy.'
  long_meatball = 'Juicy, seasoned meatballs simmered in a rich tomato marinara and tucked into a warm sub roll with melted cheese. It is hearty, comforting, and the perfect choice when you want something truly filling.'
  long_wrap1 = 'All the goodness of a Caesar salad, rolled up. Grilled chicken, crisp romaine, shaved parmesan and creamy Caesar dressing are wrapped in a soft flour tortilla for a portable lunch with serious flavor.'
  long_wrap2 = 'Crunchy seasonal vegetables, creamy hummus and a smoky chipotle kick, all wrapped in a warm tortilla. Fresh, colorful and satisfying without weighing you down.'
  long_salad1 = 'A vibrant bowl of fresh greens, cherry tomatoes, cucumbers, chickpeas and olives, tossed with a light vinaigrette. Bright, crunchy and full of wholesome ingredients.'
  long_drink1 = 'Made from real squeezed lemons, lightly sweetened and served over ice. The perfect bright, refreshing partner to any sandwich.'
  long_cookie1 = 'Baked fresh every morning with a soft center, crisp edges and generous pools of chocolate. The ideal sweet finish to your meal.'
  long_side1 = 'Golden, crispy fries with a fluffy center, lightly salted and served hot. Great on their own or shared with your table.'
}

$regionsFile = 'C:\ADAM\web\assets\data\regions.js'
$regions = Get-Content $regionsFile -Raw
$langs = [regex]::Matches($regions, '","([A-Za-z]{2,3})-[A-Z]{2}"') |
  ForEach-Object { ($_.Groups[1].Value -split '-')[0] } |
  Sort-Object -Unique

$mapUrl = 'https://raw.githubusercontent.com/inventaire/wikidata-lang/master/mappings/iso_639_1_code_by_iso_639_3_code.json'
$codeMap = (Invoke-WebRequest -UseBasicParsing -Uri $mapUrl).Content | ConvertFrom-Json
$manualMap = @{ cnr = 'sr'; crs = 'fr'; bar = 'de'; bjz = 'es'; prs = 'fa'; bis = 'fr'; nno = 'no' }

function Get-GoogleCode($code) {
  if ($manualMap.ContainsKey($code)) { return $manualMap[$code] }
  if ($code.Length -eq 2) { return $code }
  $prop = $codeMap.PSObject.Properties[$code]
  if ($prop) { return $prop.Value }
  return $null
}

$joined = ($strings.Values -join "`n")
$result = [ordered]@{}

foreach ($lang in $langs) {
  if ($lang -eq 'en') { continue }
  $googleCode = Get-GoogleCode $lang
  if (-not $googleCode) {
    Write-Warning "Skipping '$lang': no translation code"
    continue
  }
  $url = 'https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&tl=' + $googleCode + '&dt=t&q=' + [uri]::EscapeDataString($joined)
  try {
    $json = (Invoke-WebRequest -UseBasicParsing -Uri $url -TimeoutSec 40).Content | ConvertFrom-Json
    $text = ($json[0] | ForEach-Object { $_[0] }) -join ''
    $parts = $text -split "`n"
    if ($parts.Count -ne $strings.Count) {
      Write-Warning "Skipping '$lang': expected $($strings.Count) parts, got $($parts.Count)"
      continue
    }
    $dict = [ordered]@{}
    $i = 0
    foreach ($key in $strings.Keys) {
      $dict[$key] = $parts[$i].Trim()
      $i++
    }
    $result[$lang] = $dict
    Write-Host "Translated $lang -> $googleCode"
  } catch {
    Write-Warning "Skipping '$lang': $_"
  }
}

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine('window.UI_TRANSLATIONS = {')
$firstLang = $true
foreach ($lang in $result.Keys) {
  if (-not $firstLang) { [void]$sb.AppendLine(',') }
  $firstLang = $false
  $safeLang = $lang -replace '\\', '\\\\' -replace '"', '\"'
  [void]$sb.Append("  `"$safeLang`": {")
  $firstKey = $true
  foreach ($key in $result[$lang].Keys) {
    if (-not $firstKey) { [void]$sb.Append(',') }
    $firstKey = $false
    $val = $result[$lang][$key] -replace '\\', '\\\\' -replace '"', '\"' -replace "`r", '' -replace "`n", '\n'
    $safeKey = $key -replace '\\', '\\\\' -replace '"', '\"'
    [void]$sb.Append("`n    `"$safeKey`": `"$val`"")
  }
  [void]$sb.AppendLine("`n  }")
}
[void]$sb.AppendLine('};')

$target = 'C:\ADAM\web\assets\data\translations.js'
New-Item -ItemType Directory -Force -Path (Split-Path $target) | Out-Null
Set-Content -Path $target -Value $sb.ToString() -Encoding UTF8
"Wrote translations for $($result.Count) languages to $target"
