import pandas as pd

# 1. Ham veriyi oku
df = pd.read_json("data/recipes_groq_cleaned.json")

# 2. Gereksiz '_source' sütununu kaldır
if "_source" in df.columns:
  df = df.drop(columns=["_source"])

# 3. Eksik (NaN) değerleri doldur
# Porsiyonu boş olanlara varsayılan '4 Kişilik' ata
df["porsiyon"] = df["porsiyon"].fillna("4 Kişilik").astype(str)

# Hazırlık süresi boş olanlara 15 dk, pişirme süresi boş olanlara 25 dk ata
df["hazirlik_suresi_dk"] = df["hazirlik_suresi_dk"].fillna(15).astype(int)
df["pisirme_suresi_dk"] = df["pisirme_suresi_dk"].fillna(25).astype(int)

# 4. Pişirme yöntemi liste olarak geliyorsa (örn: ['fırın']) düz metne çevir ('fırın')
df["pisirme_yontemi"] = df["pisirme_yontemi"].apply(
    lambda x: ", ".join(x) if isinstance(x, list) else str(x)
)

# 5. Temizlenmiş veriyi yeni bir JSON ve CSV olarak kaydet
df.to_json(
    "data/recipes_cleaned_final.json", orient="records", force_ascii=False, indent=2
)

print("=== TEMİZLİK TAMAMLANDI ===")
print("Kalan eksik veri sayısı:")
print(df.isnull().sum())
print(
    f"\nToplam {len(df)} adet temiz tarif 'data/recipes_cleaned_final.json' olarak kaydedildi!"
)