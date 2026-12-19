# 1. Aynı malzemenin farklı/hatalı yazımlarını standartlaştırma sözlüğü (3. & 4. Hafta Görevi)
INGREDIENT_SYNONYMS = {
    # Tereyağı varyasyonları ve yazım hataları
    "tere yağı": "tereyağı",
    "tereayağı": "tereyağı",
    "tereyağ": "tereyağı",
    "tereğağı": "tereyağı",
    "tereyağı ya da margarin": "tereyağı",
    # Sıvı yağ varyasyonları
    "sıvıyağ": "sıvı yağ",
    # Soğan varyasyonları
    "kuru soğan": "soğan",
    "orta boy soğan": "soğan",
    "orta boy kuru soğan": "soğan",
    "küçük boy kuru soğan": "soğan",
    "küçük boy soğan": "soğan",
    "büyük boy kuru soğan": "soğan",
    "taze yeşil soğan": "taze soğan",
    "yeşil soğan": "taze soğan",
    "arpacı soğan": "arpacık soğan",
    # Sarımsak yazım hataları
    "sarimsak": "sarımsak",
    "sarıkmsak": "sarımsak",
    # Peynir varyasyonları
    "kaşar peynir": "kaşar peyniri",
    "rendelenmiş kaşar peynir": "kaşar peyniri",
    "rendelenmiş kaşar peyniri": "kaşar peyniri",
    "lor peynir": "lor peyniri",
    "rendelenmiş beyaz peynir": "beyaz peynir",
    # Salça ve Sebze varyasyonları
    "dolusudomates salçası": "domates salçası",
    "orta boy domates": "domates",
    "çeri domatesi": "çeri domates",
    "orta boy patates": "patates",
    "orta boy havuç": "havuç",
    "kültür mantarı": "mantar",
    "konservemısır": "konserve mısır",
    "haşlanmış nohut": "nohut",
    "haşlanmış bezelye": "bezelye",
    # Biber ve Baharat varyasyonları
    "kırmızı pulbiber": "kırmızı pul biber",
    "pul biber": "kırmızı pul biber",
    "pulbiber": "kırmızı pul biber",
    "kırmızı kapya biber": "kapya biber",
    # Et & Tavuk varyasyonları
    "kuşbaşı doğranmış et": "kuşbaşı et",
    "köftelik kıyma": "kıyma",
    "kavrulmuş kıyma": "kıyma",
    "tavuk göğsü fileto": "tavuk göğsü",
    # Kuruyemiş varyasyonları
    "ceviz içi": "ceviz",
    "kırık ceviz": "ceviz",
    "dövülmüş ceviz": "ceviz",
    "ceviz kırığı": "ceviz",
    "fındık kırığı": "fındık",
    "dövülmüş fındık": "fındık",
    # Su, Süt, Krema, Yumurta varyasyonları
    "sıcak su": "su",
    "ılık su": "su",
    "soğuk su": "su",
    "içme suyu": "su",
    "ılık süt": "süt",
    "soğuk süt": "süt",
    "sıvı krema": "krema",
    "süt kreması": "krema",
    "yumurta beyazı": "yumurta akı",
}


# 2. Malzeme kategorisi belirleme fonksiyonu (1. & 3. Hafta Görevi)
def get_ingredient_category(ing_name: str) -> str:
    name = ing_name.lower()
    if any(k in name for k in ["et", "kıyma", "tavuk", "sucuk", "sosis", "pastırma", "jambon", "balık", "ton balığı", "hindi"]):
        return "Et & Şarküteri"
    if any(k in name for k in ["süt", "yoğurt", "peynir", "tereyağ", "krema", "kaymak", "kefir", "ayran", "margarin"]):
        return "Süt Ürünleri"
    if any(k in name for k in ["domates", "soğan", "sarımsak", "biber", "patates", "havuç", "maydanoz", "dereotu", "salatalık", "kabak", "patlıcan", "ıspanak", "mantar", "limon", "pırasa", "karnabahar", "brokoli", "kereviz", "semizotu", "lahana", "pazı", "fesleğen", "roka", "marul", "elma", "muz", "çilek", "portakal", "vişne", "şeftali", "pancar"]):
        return "Sebze & Meyve"
    if any(k in name for k in ["tuz", "karabiber", "pul biber", "toz biber", "kekik", "kimyon", "nane", "tarçın", "köri", "zerdeçal", "sumak", "mahlep", "karanfil", "yenibahar", "vanilya", "kabartma tozu", "karbonat", "susam", "çörek otu", "haşhaş"]):
        return "Baharat & Katkı"
    if any(k in name for k in ["un", "pirinç", "bulgur", "makarna", "şehriye", "erişte", "mercimek", "nohut", "fasulye", "bezelye", "nişasta", "irmik", "buğday", "yufka", "ekmek", "bisküvi", "galeta", "mısır"]):
        return "Bakliyat & Tahıl"
    if any(k in name for k in ["yağ", "salça", "sirke", "nar ekşisi", "sos", "mayonez", "ketçap", "hardal", "tahin", "pekmez", "bal"]):
        return "Yağ & Sos"
    if any(k in name for k in ["şeker", "çikolata", "kakao", "krem şanti", "ceviz", "fındık", "fıstık", "badem", "hindistan cevizi", "üzüm"]):
        return "Tatlı & Kuruyemiş"
    return "Temel Gıda"


def standardize_ingredients(malzemeler):
    if not isinstance(malzemeler, list):
        return []
    cleaned_list = []
    for malz in malzemeler:
        if isinstance(malz, dict):
            raw_name = str(malz.get("isim", "")).strip().lower()
            std_name = INGREDIENT_SYNONYMS.get(raw_name, raw_name)
            malz["isim"] = std_name
            malz["malzeme_kategorisi"] = get_ingredient_category(std_name)
            cleaned_list.append(malz)
        else:
            raw_name = str(malz).strip().lower()
            std_name = INGREDIENT_SYNONYMS.get(raw_name, raw_name)
            cleaned_list.append({
                "isim": std_name,
                "miktar": "",
                "birim": "Yeteri kadar",
                "malzeme_kategorisi": get_ingredient_category(std_name),
            })
    return cleaned_list


if __name__ == "__main__":
    import pandas as pd

    # 1. Ham veriyi oku
    df = pd.read_json("data/recipes_groq_cleaned.json")

    # 2. Gereksiz '_source' sütununu kaldır
    if "_source" in df.columns:
        df = df.drop(columns=["_source"])

    # 3. Eksik (NaN) değerleri doldur
    df["porsiyon"] = df["porsiyon"].fillna("4 Kişilik").astype(str)
    df["hazirlik_suresi_dk"] = df["hazirlik_suresi_dk"].fillna(15).astype(int)
    df["pisirme_suresi_dk"] = df["pisirme_suresi_dk"].fillna(25).astype(int)

    # 4. Pişirme yöntemi liste olarak geliyorsa düz metne çevir
    df["pisirme_yontemi"] = df["pisirme_yontemi"].apply(
        lambda x: ", ".join(x) if isinstance(x, list) else str(x)
    )

    # 5. Malzeme yazımlarını standartlaştır ve kategorilendir
    df["malzemeler"] = df["malzemeler"].apply(standardize_ingredients)

    # 6. Temizlenmiş veriyi yeni bir JSON olarak kaydet
    df.to_json(
        "data/recipes_cleaned_final.json", orient="records", force_ascii=False, indent=2
    )

    print("=== TEMİZLİK VE STANDARTLAŞTIRMA TAMAMLANDI ===")
    print("Kalan eksik veri sayısı:")
    print(df.isnull().sum())
    print(
        f"\nToplam {len(df)} adet temiz tarif 'data/recipes_cleaned_final.json' olarak kaydedildi!"
    )
