"""
Kalori & Besin Değeri Hesaplama Modülü
-------------------------------------
Tariflerdeki her malzemenin miktar + birim bilgisini (örn. "2 su bardağı un")
yaklaşık grama çevirir ve data/nutrition_reference.csv içindeki 100 gramlık
besin değerleriyle çarparak tarifin toplam ve porsiyon başı kalorisini hesaplar.

Bu dosya hem add_calories.py (JSON zenginleştirme) hem de
import_calories_to_mysql.py (veritabanı güncelleme) tarafından kullanılır.
"""

import csv
import re

from clean_data import get_ingredient_category

# ------------------------------------------------------------------
# 1) Birim dönüşüm tabloları
# ------------------------------------------------------------------
# Hacim birimleri -> mililitre (ml). Gram = ml * malzemenin yoğunluğu
VOLUME_ML = {
    "su bardağı": 200,
    "su bardağından 1 parmak az": 180,
    "su bardağından 2 parmak az": 160,
    "büyük çay bardağı": 120,
    "çay bardağı": 100,
    "küçük çay bardağı": 80,
    "kase": 250,
    "küçük kase": 150,
    "yemek kaşığı": 15,
    "yemek kaşığı dolusu": 20,
    "kaşık": 15,
    "tatlı kaşığı": 10,
    "tatlı kaşık": 10,
    "çay kaşığı": 5,
    "kahve fincanı": 70,
    "türk kahve fincanı": 70,
    "litre": 1000,
    "lt": 1000,
    "ml": 1,
    "damla": 0.05,
}

# Ağırlık birimleri -> gram
WEIGHT_G = {"gr": 1, "g": 1, "gram": 1, "kilo": 1000, "kg": 1000}

# Adet benzeri birimler -> malzemenin piece_g değeri kullanılır
PIECE_UNITS = {"adet", "ad", "tane", "parça", "limon"}
SIZE_MULTIPLIER = {"küçük boy": 0.7, "orta boy": 1.0, "büyük boy": 1.4}

# Malzemeden bağımsız sabit gramajlar
FIXED_UNIT_G = {
    "diş": 5, "dış": 5, "tutam": 3, "çimdik": 0.5, "demet": 50, "büyük demet": 80,
    "sap": 15, "dal": 3, "yaprak": 10, "dilim": 30, "kavanoz": 300,
    "büyük kavanoz": 500, "kutu": 400, "konserve": 220,
}

# Malzemeye özel birim gramajları (genel kuraldan farklı olanlar)
SPECIAL_UNIT_G = {
    ("sucuk", "dilim"): 8,
    ("kaşar peyniri", "dilim"): 25,
    ("ıspanak", "demet"): 400,
    ("semizotu", "demet"): 250,
    ("pazı", "demet"): 300,
    ("pırasa", "sap"): 200,
    ("pırasa", "adet"): 200,
    ("baklavalık yufka", "yaprak"): 18,
    ("taze soğan", "dal"): 15,
    ("karanfil", "diş"): 0.1,
    ("limon", "dilim"): 10,
}

# Referans tablosunda farklı isimle duran malzemeler
ALIASES = {
    "tereçağı": "tereyağı",
    "beşamel sos için: tereyağı": "tereyağı",
    "toz krem şanti": "krem şanti tozu",
    "krem şanti": "krem şanti tozu",
    "şeker": "toz şeker",
    "süzme bal": "bal",
    "üzüm pekmezi": "pekmez",
    "kuru maya": "instant kuru maya",
    "pötibör bisküvi": "petibör bisküvi",
    "kakaolu petibör bisküvi": "petibör bisküvi",
    "kaya tuzu": "tuz",
    "silme tuz": "tuz",
    "çörekotu": "çörek otu",
    "susam ya da çörek otu": "susam",
    "kaynar su": "su",
    "hazır garnitür": "garnitür",
    "hazır çikolata sosu": "çikolata sosu",
    "beyaz lahana": "lahana",
    "bostan patlıcanı": "patlıcan",
    "hazır közlenmiş patlıcan": "patlıcan",
    "çanak enginar": "enginar",
    "kaşar peynir dilimleri": "kaşar peyniri",
    "zeytin": "yeşil zeytin",
    "mısır": "konserve mısır",
    "haşlanmış konserve mısır": "konserve mısır",
    "taze bezelye": "bezelye",
    "aşurelik buğday": "buğday",
    "çekilmiş ceviz": "ceviz",
    "portakal kabuğu": "portakal kabuğu rendesi",
    "limon kabuğu": "limon kabuğu rendesi",
    "bayat ekmek": "ekmek içi",
    "pilavlık pirinç": "pirinç",
    "pilavlık bulgur": "bulgur",
    "köftelik ince bulgur": "ince bulgur",
    "kısırlık bulgur": "bulgur",
    "kalın bulgur": "bulgur",
    "orta yağlı kıyma": "kıyma",
    "rendelenmiş sarımsak": "sarımsak",
    "taze kekik": "taze nane",
    "taze biberiye": "taze nane",
    "brüksel lahanası": "brokoli",
}

# İsmin başındaki sıfatlar (tam eşleşme bulunamazsa sırayla silinir)
STRIP_PREFIXES = [
    "beşamel sos için: ", "ince doğranmış ", "rendelenmiş ", "haşlanmış ",
    "doğranmış ", "dövülmüş ", "çekilmiş ", "kavrulmuş ", "közlenmiş ",
    "hazır ", "taze ", "kuru ", "küçük boy ", "orta boy ", "büyük boy ",
]

# Referans tablosunda olmayan malzemeler için kategori ortalaması (kcal / 100 g)
CATEGORY_FALLBACK_KCAL = {
    "Et & Şarküteri": 220,
    "Süt Ürünleri": 250,
    "Sebze & Meyve": 35,
    "Baharat & Katkı": 250,
    "Bakliyat & Tahıl": 350,
    "Yağ & Sos": 400,
    "Tatlı & Kuruyemiş": 450,
    "Temel Gıda": 150,
}
FALLBACK_ROW = {"density_g_per_ml": 0.7, "piece_g": 100.0, "package_g": None, "default_g": 20.0}


# ------------------------------------------------------------------
# 2) Yardımcı fonksiyonlar
# ------------------------------------------------------------------
def _to_float(value):
    if value is None or str(value).strip() == "":
        return None
    return float(value)


def load_reference(path="data/nutrition_reference.csv"):
    """nutrition_reference.csv dosyasını {malzeme_adı: satır} sözlüğü olarak döner."""
    ref = {}
    with open(path, "r", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            name = row["ingredient_name"].strip().lower()
            ref[name] = {
                "kcal": float(row["kcal_per_100g"]),
                "protein": float(row["protein_g"]),
                "carb": float(row["carb_g"]),
                "fat": float(row["fat_g"]),
                "density_g_per_ml": _to_float(row["density_g_per_ml"]) or 0.7,
                "piece_g": _to_float(row["piece_g"]),
                "package_g": _to_float(row["package_g"]),
                "default_g": _to_float(row["default_g"]) or 0.0,
            }
    return ref


def resolve_ingredient(name, ref):
    """Malzeme adını referans tablosundaki karşılığına çözer. Bulamazsa None döner."""
    name = str(name).strip().lower()
    if name in ref:
        return name
    if name in ALIASES and ALIASES[name] in ref:
        return ALIASES[name]
    for prefix in STRIP_PREFIXES:
        if name.startswith(prefix):
            stripped = name[len(prefix):]
            if stripped in ref:
                return stripped
            if stripped in ALIASES and ALIASES[stripped] in ref:
                return ALIASES[stripped]
    return None


def parse_quantity(miktar):
    """'2', '0.5', '1,5', '1/2', '2-3' gibi değerleri sayıya çevirir. Sayı yoksa None."""
    text = str(miktar or "").strip().replace(",", ".")
    if not text:
        return None
    m = re.match(r"^(\d+(?:\.\d+)?)\s*[-–]\s*(\d+(?:\.\d+)?)", text)  # 2-3 -> 2.5
    if m:
        return (float(m.group(1)) + float(m.group(2))) / 2
    m = re.match(r"^(\d+)\s*/\s*(\d+)", text)  # 1/2 -> 0.5
    if m and float(m.group(2)) != 0:
        return float(m.group(1)) / float(m.group(2))
    m = re.match(r"^(\d+(?:\.\d+)?)", text)
    if m:
        return float(m.group(1))
    return None


def parse_servings(porsiyon, default=4):
    """'4 Kişilik' veya '6.0' -> 4 / 6. Okunamazsa varsayılan 4."""
    m = re.search(r"(\d+(?:\.\d+)?)", str(porsiyon or ""))
    if m and float(m.group(1)) > 0:
        return float(m.group(1))
    return float(default)


def estimate_grams(name, miktar, birim, row):
    """Tek bir malzeme satırının yaklaşık gram karşılığını ve kullanılan yöntemi döner."""
    unit = str(birim or "").strip().lower()
    qty = parse_quantity(miktar)
    has_text_amount = str(miktar or "").strip() != ""

    # Miktar hiç yazılmamış ("yeteri kadar") -> malzemenin varsayılan kullanımı
    if qty is None:
        factor = 0.5 if has_text_amount else 1.0  # "az miktar" -> yarısı
        if unit == "" or not has_text_amount:
            return row["default_g"] * factor, "varsayilan"
        qty = 1.0

    special = SPECIAL_UNIT_G.get((name, unit))
    if special is not None:
        return qty * special, "ozel_birim"

    if unit in WEIGHT_G:
        return qty * WEIGHT_G[unit], "agirlik"

    if unit in VOLUME_ML:
        return qty * VOLUME_ML[unit] * row["density_g_per_ml"], "hacim"

    piece_g = row["piece_g"] or row["default_g"] or 0.0
    if unit == "" or unit in PIECE_UNITS:
        return qty * piece_g, "adet"
    if unit in SIZE_MULTIPLIER:
        return qty * piece_g * SIZE_MULTIPLIER[unit], "adet"

    if unit in ("paket", "poşet", "şişe"):
        pkg = row["package_g"] or (200 * row["density_g_per_ml"] if unit == "şişe" else 10)
        return qty * pkg, "paket"

    m = re.search(r"(\d+)\s*(gr|g|gram)\b", unit)  # örn. "paket (80 gr)"
    if m:
        return qty * float(m.group(1)), "agirlik"

    if unit in FIXED_UNIT_G:
        return qty * FIXED_UNIT_G[unit], "sabit_birim"

    return qty * (row["default_g"] or 0.0), "bilinmeyen_birim"


def calculate_recipe_nutrition(malzemeler, porsiyon, ref):
    """
    Bir tarifin toplam ve porsiyon başı kalori/makro değerlerini hesaplar.
    Ayrıca her malzemeye 'tahmini_gram' ve 'kalori_kcal' alanlarını ekler.
    """
    totals = {"kcal": 0.0, "protein": 0.0, "carb": 0.0, "fat": 0.0}
    matched_rows, total_rows = 0, 0
    details = []

    for malz in malzemeler or []:
        if not isinstance(malz, dict):
            continue
        raw_name = str(malz.get("isim", "")).strip().lower()
        if not raw_name:
            continue
        total_rows += 1

        ref_name = resolve_ingredient(raw_name, ref)
        if ref_name:
            row = ref[ref_name]
            matched_rows += 1
            source = "referans"
        else:
            category = get_ingredient_category(raw_name)
            row = dict(FALLBACK_ROW, kcal=CATEGORY_FALLBACK_KCAL.get(category, 150),
                       protein=0.0, carb=0.0, fat=0.0)
            source = f"kategori_ortalamasi ({category})"

        grams, method = estimate_grams(ref_name or raw_name, malz.get("miktar"), malz.get("birim"), row)
        kcal = grams * row["kcal"] / 100
        totals["kcal"] += kcal
        totals["protein"] += grams * row["protein"] / 100
        totals["carb"] += grams * row["carb"] / 100
        totals["fat"] += grams * row["fat"] / 100

        details.append({
            "isim": raw_name,
            "tahmini_gram": round(grams, 1),
            "kalori_kcal": round(kcal, 1),
            "hesaplama_yontemi": method,
            "kaynak": source,
        })

    servings = parse_servings(porsiyon)
    return {
        "toplam_kalori_kcal": round(totals["kcal"]),
        "porsiyon_sayisi": servings,
        "porsiyon_basi_kalori_kcal": round(totals["kcal"] / servings),
        "porsiyon_basi_protein_g": round(totals["protein"] / servings, 1),
        "porsiyon_basi_karbonhidrat_g": round(totals["carb"] / servings, 1),
        "porsiyon_basi_yag_g": round(totals["fat"] / servings, 1),
        "kalori_kapsama_orani": round(matched_rows * 100 / total_rows, 1) if total_rows else 0.0,
        "malzeme_detaylari": details,
    }
