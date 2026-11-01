import pandas as pd

# JSON dosyasını oku
df = pd.read_json("data/recipes_groq_cleaned.json")

print("=== 1. FİLTRE SÜTUNLARINDAKİ EKSİK (NaN) VERİ SAYISI ===")
filtre_sutunlari = [
    "kategori",
    "porsiyon",
    "hazirlik_suresi_dk",
    "pisirme_suresi_dk",
    "zorluk",
    "pisirme_yontemi",
]
print(df[filtre_sutunlari].isnull().sum())

print("\n=== 2. KATEGORİ DAĞILIMI (İlk 10) ===")
print(df["kategori"].value_counts().head(10))

print("\n=== 3. ZORLUK SEVİYELERİ ===")
print(df["zorluk"].value_counts(dropna=False))