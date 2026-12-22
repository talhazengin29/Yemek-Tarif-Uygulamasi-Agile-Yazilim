// ==========================================================================
// MARKA VE API YAPILANDIRMASI
// İsim ve logoyu en son tek buradan saniyeler içinde değiştirebilirsin.
// ==========================================================================
window.BRAND_CONFIG = {
  name: 'Harmanla',
  tagline: 'Malzemeni yaz, lezzetini harmanla.',
  letter: 'H',
};

// Mevcut backend endpointlerini bağlamak için hazır şablon
window.API_CONFIG = {
  baseUrl: '', // Örn: 'https://api.siteniz.com'
  endpoints: {
    login: '/api/auth/login',
    register: '/api/auth/register',
    recipes: '/api/recipes',
    aiChat: '/api/ai/suggest',
  },
};

window.CATEGORIES = [
  { id: 'tumu', label: 'Tümü', icon: '✦' },
  { id: 'ana yemek', label: 'Ana Yemek', icon: '🍲' },
  { id: 'tatlı', label: 'Tatlı', icon: '🍰' },
  { id: 'salata', label: 'Salata', icon: '🥗' },
  { id: 'çorba', label: 'Çorba', icon: '🥣' },
  { id: 'kahvaltı', label: 'Kahvaltı', icon: '🍳' },
  { id: 'atıştırmalık', label: 'Atıştırmalık', icon: '🥨' },
  { id: 'içecek', label: 'İçecek', icon: '🥤' },
  { id: 'turşu', label: 'Turşu', icon: '🥒' },
];

window.FALLBACK_IMAGE = 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=800&q=80';

window.RECIPES = [
  {
    id: 1,
    title: 'Köz Patlıcanlı Beğendili Köfte',
    category: 'ana-yemek',
    categoryLabel: 'Ana Yemek',
    description: 'İpeksi köz patlıcan beğendi yatağında, baharatlı ızgara köfte ve sıcak tereyağlı biber sosu.',
    image: 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=1000&q=85',
    time: 40,
    calories: 485,
    difficulty: 'Orta',
    rating: 4.9,
    servings: 4,
    ingredients: [
      { name: 'Orta yağlı dana kıyma', amount: 500, unit: 'g' },
      { name: 'Bostan patlıcan', amount: 3, unit: 'adet' },
      { name: 'Kaşar peyniri (rendelenmiş)', amount: 120, unit: 'g' },
      { name: 'Tereyağı', amount: 2, unit: 'yemek kaşığı' },
      { name: 'Süt', amount: 200, unit: 'ml' },
      { name: 'Un', amount: 1.5, unit: 'yemek kaşığı' },
    ],
    steps: [
      'Patlıcanları közleyip kabuklarını soyun ve incecik doğrayın.',
      'Kıyma, rendelenmiş soğan, kimyon, tuz ve karabiberi yoğurup köfteleri şekillendirin.',
      'Tereyağında unu kokusu çıkana kadar kavurun, sütü yavaşça ekleyip patlıcan ve kaşarla bağlayın.',
      'Köfteleri döküm tavada mühürleyip sıcak beğendinin üzerine yerleştirin ve tereyağlı pul biber gezdirin.',
    ],
    chefTip: 'Beğendiye bir tutam muskat rendesi eklemek restoran seviyesinde derin bir aroma verir.',
  },
  {
    id: 2,
    title: 'Kremalı Mantarlı Trüf Tagliatelle',
    category: 'makarna',
    categoryLabel: 'Makarna & Hamur',
    description: 'Taze kestane mantarı, sarımsaklı kadife sos, parmesan ve aromatik trüf yağı dokunuşu.',
    image: 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?auto=format&fit=crop&w=1000&q=85',
    time: 22,
    calories: 520,
    difficulty: 'Kolay',
    rating: 4.8,
    servings: 2,
    ingredients: [
      { name: 'Tagliatelle makarna', amount: 250, unit: 'g' },
      { name: 'Kestane mantarı', amount: 300, unit: 'g' },
      { name: 'Sıvı krema', amount: 200, unit: 'ml' },
      { name: 'Parmesan peyniri', amount: 60, unit: 'g' },
      { name: 'Sarımsak', amount: 2, unit: 'diş' },
    ],
    steps: [
      'Makarnayı bol tuzlu suda al dente kıvamında haşlayın ve yarım bardak haşlama suyu ayırın.',
      'Mantarları yüksek ateşte suyunu salmadan karamelize edin, sarımsağı ekleyin.',
      'Kremayı ve parmesan yarısını ekleyip sosu bağlayın, makarnayla harmanlayın.',
      'Tabakladıktan sonra taze karabiber ve birkaç damla trüf yağı ile servis edin.',
    ],
    chefTip: 'Ayırdığınız makarna suyundan 2-3 kaşık eklemek sosun makarnaya ipeksi şekilde tutunmasını sağlar.',
  },
  {
    id: 3,
    title: 'Somonlu Avokadolu Poke Bowl',
    category: 'saglikli',
    categoryLabel: 'Sağlıklı & Fit',
    description: 'Susamlı fırın somon, kremamsı avokado, edamame ve narenciyeli soya sosuyla hafif bir kase.',
    image: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=1000&q=85',
    time: 25,
    calories: 410,
    difficulty: 'Kolay',
    rating: 4.9,
    servings: 2,
    ingredients: [
      { name: 'Somon fileto', amount: 280, unit: 'g' },
      { name: 'Yasemin pirinç', amount: 150, unit: 'g' },
      { name: 'Olgun avokado', amount: 1, unit: 'adet' },
      { name: 'Salatalık', amount: 1, unit: 'adet' },
      { name: 'Soya sosu', amount: 2, unit: 'yemek kaşığı' },
    ],
    steps: [
      'Pirinci yıkayıp suyunu çektirin ve soğumaya bırakın.',
      'Küpler halinde doğranmış somonu soya sosu ve susam yağı ile 10 dakika marine edin.',
      'Somonları tavada kısa süre soteleyin veya 190°C fırında 12 dakika pişirin.',
      'Kaseye pirinci alıp üzerine somon, dilim avokado, salatalık ve kavrulmuş susam ekleyin.',
    ],
    chefTip: 'Sosu servisten hemen önce gezdirin ki sebzelerin taze çıtırlığı kaybolmasın.',
  },
  {
    id: 4,
    title: 'Köz Domates & Fesleğen Çorbası',
    category: 'corba',
    categoryLabel: 'Çorba',
    description: 'Fırında karamelize olmuş domates, sarımsak ve taze fesleğenle kadife kıvamında sıcacık başlangıç.',
    image: 'https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=1000&q=85',
    time: 35,
    calories: 195,
    difficulty: 'Kolay',
    rating: 4.7,
    servings: 4,
    ingredients: [
      { name: 'Olgun domates', amount: 1, unit: 'kg' },
      { name: 'Kırmızı kapya biber', amount: 2, unit: 'adet' },
      { name: 'Sarımsak', amount: 4, unit: 'diş' },
      { name: 'Taze fesleğen', amount: 1, unit: 'demet' },
      { name: 'Zeytinyağı', amount: 3, unit: 'yemek kaşığı' },
    ],
    steps: [
      'Domates, biber ve sarımsağı zeytinyağı ve tuzla harmanlayıp 200°C fırında 25 dakika közleyin.',
      'Fırından çıkan malzemeleri tencereye alıp sıcak sebze suyu ekleyin.',
      'Taze fesleğen yapraklarını ekleyip pürüzsüz olana kadar blenderdan geçirin.',
      'Kızarmış ekşi mayalı ekmek ve parmesan kırıntılarıyla servis edin.',
    ],
    chefTip: 'Közleme tepsisinde kalan karamelize suyu mutlaka çorbaya ekleyin; lezzetin sırrı orada.',
  },
  {
    id: 5,
    title: 'Bitter Çikolatalı Akışkan Sufle',
    category: 'tatli',
    categoryLabel: 'Tatlı',
    description: 'Dışı hafif kıtır, içi sıcak ve yoğun bitter çikolata dolgulu klasik Fransız tatlısı.',
    image: 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=1000&q=85',
    time: 18,
    calories: 360,
    difficulty: 'Orta',
    rating: 5.0,
    servings: 2,
    ingredients: [
      { name: 'Bitter çikolata (%70)', amount: 100, unit: 'g' },
      { name: 'Tereyağı', amount: 60, unit: 'g' },
      { name: 'Yumurta', amount: 2, unit: 'adet' },
      { name: 'Toz şeker', amount: 50, unit: 'g' },
      { name: 'Un', amount: 35, unit: 'g' },
    ],
    steps: [
      'Fırını 200°C önceden ısıtın ve sufle kaplarını tereyağı + kakao ile kaplayın.',
      'Bitter çikolata ve tereyağını benmari usulü eritip ılımaya bırakın.',
      'Yumurta ve şekeri açık renk alana kadar çırpın, çikolatayı ve unu nazikçe yedirin.',
      'Kaplara paylaştırıp tam 9-10 dakika pişirin ve sıcakken pudra şekeri serpin.',
    ],
    chefTip: 'Sufleyi fırından çıkarır çıkarmaz servis edin; 1-2 dakika beklerse içi katılaşmaya başlar.',
  },
  {
    id: 6,
    title: 'Ekşi Mayalı Avokado & Poşe Yumurta',
    category: 'kahvalti',
    categoryLabel: 'Kahvaltı',
    description: 'Kızarmış ekşi mayalı ekmek üzerinde limonlu avokado ezmesi, tam kıvamında poşe yumurta ve çörek otu.',
    image: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?auto=format&fit=crop&w=1000&q=85',
    time: 12,
    calories: 310,
    difficulty: 'Kolay',
    rating: 4.8,
    servings: 2,
    ingredients: [
      { name: 'Ekşi mayalı ekmek', amount: 2, unit: 'dilim' },
      { name: 'Avokado', amount: 1, unit: 'adet' },
      { name: 'Yumurta', amount: 2, unit: 'adet' },
      { name: 'Limon suyu', amount: 1, unit: 'yemek kaşığı' },
      { name: 'Pul biber', amount: 1, unit: 'çay kaşığı' },
    ],
    steps: [
      'Ekmek dilimlerini tavada veya ızgarada altın rengi alana kadar kızartın.',
      'Avokadoyu limon suyu, deniz tuzu ve karabiber ile çatalla pütürlü şekilde ezin.',
      'Hafif kaynayan sirkeli suda yumurtaları 3 dakika poşe edin.',
      'Ekmeğin üzerine avokado, yumurta, pul biber ve zeytinyağı ekleyip servis edin.',
    ],
    chefTip: 'Taze yumurta kullanmak poşe sırasında akının dağılmadan top gibi kalmasını sağlar.',
  },
];

window.QUICK_AI_PROMPTS = [
  'Elimde tavuk, krema ve mantar var',
  '15 dakikada sağlıklı akşam yemeği öner',
  'Şekersiz pratik tatlı tarifi ver',
  'Evde kalan ekmekleri nasıl değerlendiririm?',
];

window.generateAIReply = (prompt) => {
  const lower = prompt.toLowerCase();
  if (lower.includes('tavuk') || lower.includes('mantar') || lower.includes('krema')) {
    return `Harika malzemeler! Sana **20 Dakikada Kremalı Sarımsaklı Mantarlı Tavuk** öneriyorum:\n\n` +
      `• **Malzemeler:** 400g tavuk göğsü/but, 250g mantar, 200ml krema, 2 diş sarımsak, tereyağı, kekik.\n` +
      `• **Yapılışı:** Tavukları yüksek ateşte mühürleyip kenara al. Aynı tavada mantar ve sarımsağı sotele, kremayı ve kekiği ekleyip kaynat. Tavukları geri ekleyip 4-5 dk sosla bütünleştir.\n` +
      `• **Şef İpucu:** Yanına tereyağlı yasemin pilavı veya tam buğday makarna muhteşem gider!`;
  }
  if (lower.includes('15') || lower.includes('sağlık') || lower.includes('fit')) {
    return `Hızlı ve hafif bir akşam için **Akdeniz Ton Balıklı Kinoa Kasesi** (12 dk):\n\n` +
      `• Haşlanmış kinoa (veya bulgur), 1 kutu zeytinyağlı ton balığı, çeri domates, salatalık, mısır ve limonlu zeytinyağı sos.\n` +
      `• Protein oranı yüksek (~32g) ve oldukça tok tutar!`;
  }
  if (lower.includes('tatlı') || lower.includes('şekersiz')) {
    return `Fırın bile gerektirmeyen **Kakaolu Hurmalı Enerji Topları**:\n\n` +
      `• 10 adet yumuşak hurma, 1 su bardağı yulaf, 2 yemek kaşığı kakao, 1 yemek kaşığı fıstık ezmesi.\n` +
      `• Hepsini robottan geçir, ceviz büyüklüğünde yuvarla ve Hindistan cevizine bulayıp 15 dk dolapta dinlendir.`;
  }
  return `"${prompt}" için mutfaktan harika bir fikir çıkardım!\n\n` +
    `• Mevcut malzemelerini önce yüksek ateşte kısa süre mühürleyerek doğal aromalarını ortaya çıkar.\n` +
    `• Sarımsak, taze baharat (kekik/fesleğen) ve birkaç damla limon suyu ile lezzeti dengede tut.\n` +
    `• Dilersen elindeki malzemeleri virgülle yaz; sana özel ölçülü ve adım adım bir tarif hazırlayayım!`;
};
