import json
import mysql.connector

# 1. MySQL Bağlantı Ayarları
db_config = {
    "host": "localhost",
    "user": "root",
    "password": "BURAYA_MYSQL_SIFRENIZI_YAZIN",  # <-- Kendi MySQL şifreni buraya yaz (yoksa "" bırak)
    "database": "recipe_app_db",
}

# 2. Temizlenmiş JSON verisini oku
with open("data/recipes_cleaned_final.json", "r", encoding="utf-8") as f:
    recipes_data = json.load(f)

conn = mysql.connector.connect(**db_config)
cursor = conn.cursor()

print(f"Toplam {len(recipes_data)} tarif MySQL'e aktarılıyor, lütfen bekleyin...")

# Malzeme ID'lerini hafızada tutmak için sözlük (tekrar tekrar sorgu atmamak için)
ingredient_cache = {}

for item in recipes_data:
    # Yapılış adımlarını maddeler halinde tek metne birleştir
    adimlar = item.get("yapilis_adimlari", [])
    if isinstance(adimlar, list):
        instructions_text = "\n".join([f"{i+1}. {adim}" for i, adim in enumerate(adimlar)])
    else:
        instructions_text = str(adimlar)

    # A) Tarif ana bilgilerini 'recipes' tablosuna ekle
    cursor.execute("""
        INSERT INTO recipes 
        (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, instructions)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
    """, (
        item.get("tarif_adi"),
        item.get("kategori"),
        int(item.get("hazirlik_suresi_dk", 15)),
        int(item.get("pisirme_suresi_dk", 25)),
        str(item.get("porsiyon", "4 Kişilik")),
        item.get("zorluk", "orta"),
        item.get("pisirme_yontemi", "Genel"),
        instructions_text
    ))
    
    recipe_id = cursor.lastrowid

    # B) Malzemeleri 'ingredients' ve 'recipe_ingredients' tablolarına ekle
    malzemeler = item.get("malzemeler", [])
    if isinstance(malzemeler, list):
        for malz in malzemeler:
            if isinstance(malz, dict):
                ing_name = str(malz.get("isim", "")).strip().lower()
                ing_cat = str(malz.get("malzeme_kategorisi", "Temel Gıda")).strip()
                miktar = str(malz.get("miktar", "")).strip()
                birim = str(malz.get("birim", "")).strip()
                unit_amount = f"{miktar} {birim}".strip()
            else:
                ing_name = str(malz).strip().lower()
                ing_cat = "Temel Gıda"
                unit_amount = "Yeteri kadar"

            if not ing_name:
                continue

            # Malzeme daha önce eklendiyse ID'sini al, eklenmediyse tabloya ekle
            if ing_name not in ingredient_cache:
                cursor.execute("""
                    INSERT IGNORE INTO ingredients (ingredient_name, category)
                    VALUES (%s, %s)
                """, (ing_name, ing_cat))
                
                cursor.execute("SELECT ingredient_id FROM ingredients WHERE ingredient_name = %s", (ing_name,))
                row = cursor.fetchone()
                if row:
                    ingredient_cache[ing_name] = row[0]

            ing_id = ingredient_cache.get(ing_name)
            if ing_id:
                cursor.execute("""
                    INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount)
                    VALUES (%s, %s, %s)
                """, (recipe_id, ing_id, unit_amount))

# Değişiklikleri kaydet ve kapat
conn.commit()
cursor.close()
conn.close()

print("=== AKTARIM TAMAMLANDI! ===")
print(f"- Eklenen Toplam Tarif: {len(recipes_data)}")
print(f"- Eklenen Tekil Malzeme Sayısı: {len(ingredient_cache)}")
