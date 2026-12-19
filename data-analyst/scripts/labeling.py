"""
Tarif Etiketleme Modülü (Alerjen, Beslenme Türü, Öğün, Kalori ve Süre Sınıfları)
-------------------------------------------------------------------------------
Kurallar docs/data-labeling-rules.md dokümanında açıklanmıştır.
recommender.py, build_deliverables.py ve notebook'lar bu modülü kullanır.
"""

# ------------------------------------------------------------------
# 1) Alerjen anahtar kelimeleri (malzeme adında geçerse alerjen var sayılır)
# ------------------------------------------------------------------
ALLERGEN_KEYWORDS = {
    "gluten": [
        "bulgur", "irmik", "makarna", "şehriye", "erişte", "yufka", "ekmek", "galeta",
        "bisküvi", "buğday", "arpa", "tarhana", "milföy", "kadayıf", "simit", "lavaş",
        "bazlama", "pide", "kraker", "gofret", "yulaf", "çavdar", "kuskus", "mantı",
        "soya sosu", "bira",
    ],
    "sut": [
        "süt", "yoğurt", "peynir", "tereyağ", "tereçağ", "krema", "kaymak", "kefir", "ayran",
        "labne", "lor", "kaşar", "mozzarella", "parmesan", "çökelek", "krem şanti",
        "beşamel", "dondurma", "nutella", "margarin",
    ],
    "yumurta": ["yumurta", "mayonez"],
    "kuruyemis": ["ceviz", "fındık", "fıstık", "badem", "kaju", "pralin", "nutella"],
    "susam": ["susam", "tahin"],
    "deniz_urunu": [
        "balık", "hamsi", "ton balığı", "somon", "levrek", "çupra", "karides", "midye",
        "kalamar", "ahtapot", "sardalya", "uskumru", "istavrit", "ançüez", "palamut",
    ],
    "soya": ["soya"],
    "hardal": ["hardal"],
}

# "un" tek başına kelime olarak geçiyorsa glutenlidir; aşağıdaki unlar glutensizdir
GLUTEN_FREE_FLOURS = ["mısır", "pirinç", "badem", "fındık", "nohut", "hindistan", "patates"]
# Süt alerjeni sayılmayan bitkisel "süt"ler
PLANT_MILKS = ["hindistan cevizi sütü", "badem sütü", "soya sütü", "yulaf sütü"]

MEAT_KEYWORDS = [
    "kıyma", "tavuk", "sucuk", "sosis", "pastırma", "jambon", "kavurma",
    "pirzola", "bonfile", "antrikot", "ciğer", "işkembe", "dana", "biftek",
    "et suyu", "kemik suyu", "jelatin", "kuşbaşı", "paça",
]
# Yanlış eşleşmeyi önlemek için tam kelime olarak aranır (örn. "hindistan", "salamura", "kuzu kulağı")
MEAT_TOKENS = {"et", "eti", "but", "hindi", "salam", "kuzu", "köfte", "kanat", "baget", "kelle"}
MEAT_EXCEPTIONS = ["kuzu kulağı", "köftelik"]

ALLERGEN_LABELS_TR = {
    "gluten": "Gluten", "sut": "Süt / Laktoz", "yumurta": "Yumurta", "kuruyemis": "Kabuklu Yemiş",
    "susam": "Susam", "deniz_urunu": "Balık / Deniz Ürünü", "soya": "Soya", "hardal": "Hardal",
}

CATEGORY_TO_MEAL = {
    "kahvaltı": "kahvalti",
    "çorba": "ogle_aksam",
    "ana yemek": "ogle_aksam",
    "salata": "ogle_aksam",
    "turşu": "ogle_aksam",
    "atıştırmalık": "ara_ogun",
    "tatlı": "ara_ogun",
    "içecek": "ara_ogun",
}


def _ingredient_names(recipe):
    return [
        str(m.get("isim", "")).strip().lower()
        for m in recipe.get("malzemeler", [])
        if isinstance(m, dict) and str(m.get("isim", "")).strip()
    ]


def ingredient_allergens(name: str) -> set:
    """Tek bir malzeme adının içerdiği alerjen kodlarını döner."""
    name = name.lower()
    found = set()
    tokens = name.split()
    for code, keywords in ALLERGEN_KEYWORDS.items():
        if code == "sut" and any(p in name for p in PLANT_MILKS):
            continue
        if any(k in name for k in keywords):
            found.add(code)
    if "un" in tokens and not any(f in name for f in GLUTEN_FREE_FLOURS):
        found.add("gluten")
    return found


def is_meat(name: str) -> bool:
    name = name.lower()
    if any(e in name for e in MEAT_EXCEPTIONS):
        return False
    return any(k in name for k in MEAT_KEYWORDS) or bool(MEAT_TOKENS & set(name.split()))


def is_honey(name: str) -> bool:
    tokens = name.lower().split()
    return "bal" in tokens and "kabağı" not in tokens


def kalori_araligi(kcal_per_serving) -> str:
    kcal = float(kcal_per_serving or 0)
    if kcal < 300:
        return "dusuk"
    if kcal <= 600:
        return "orta"
    return "yuksek"


def sure_sinifi(total_minutes) -> str:
    total = float(total_minutes or 0)
    if total <= 30:
        return "hizli"
    if total <= 60:
        return "orta"
    return "uzun"


def label_recipe(recipe: dict) -> dict:
    """Bir tarif için tüm etiketleri hesaplar."""
    names = _ingredient_names(recipe)
    allergens = set()
    has_meat = has_fish = has_dairy = has_egg = has_honey = False
    for n in names:
        a = ingredient_allergens(n)
        allergens |= a
        has_fish |= "deniz_urunu" in a
        has_dairy |= "sut" in a
        has_egg |= "yumurta" in a
        has_meat |= is_meat(n)
        has_honey |= is_honey(n)

    if has_meat:
        diet = "etli"
    elif has_fish:
        diet = "pesketaryen"
    elif has_dairy or has_egg or has_honey:
        diet = "vejetaryen"
    else:
        diet = "vegan"

    total_time = int(recipe.get("hazirlik_suresi_dk", 0) or 0) + int(recipe.get("pisirme_suresi_dk", 0) or 0)
    return {
        "alerjenler": sorted(allergens),
        "beslenme_turu": diet,
        "vejetaryen_uygun": diet in ("vegan", "vejetaryen"),
        "vegan_uygun": diet == "vegan",
        "glutensiz": "gluten" not in allergens,
        "ogun_turu": CATEGORY_TO_MEAL.get(str(recipe.get("kategori", "")).lower(), "ogle_aksam"),
        "kalori_araligi": kalori_araligi(recipe.get("porsiyon_basi_kalori_kcal")),
        "toplam_sure_dk": total_time,
        "sure_sinifi": sure_sinifi(total_time),
    }
