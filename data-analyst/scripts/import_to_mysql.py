import csv
import json
import os
import sys
import mysql.connector


# .env dosyasi varsa harici kutuphane gerektirmeden yukle
def load_dotenv(path: str = ".env") -> None:
    if not os.path.exists(path):
        return
    with open(path, "r", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith("#") or "=" not in line:
                continue
            key, val = line.split("=", 1)
            os.environ.setdefault(key.strip(), val.strip().strip('"').strip("'"))


# MySQL utf8mb4_unicode_ci aksan-duyarsiz (s/ş, g/ğ) cakismalarini ve Turkce karakter eksiklerini onleyen esleme
TURKISH_FIXES = {
    "toz seker": "toz şeker",
    "eriste": "erişte",
    "eriste makarna": "erişte makarna",
    "rendelenmis sarımsak": "rendelenmiş sarımsak",
    "zeytinyagi": "zeytinyağı",
    "sizma zeytinyağı": "sızma zeytinyağı",
    "tereyagi": "tereyağı",
    "margarın": "margarin",
    "sarimsak tozu": "sarımsak tozu",
    "ıri kaya tuzu": "iri kaya tuzu",
    "kereviz yapragi": "kereviz yaprağı",
}


def get_db_config() -> dict:
    load_dotenv()
    db_user = os.getenv("DB_USER")
    db_password = os.getenv("DB_PASSWORD")

    if not db_user or db_password is None:
        print(
            "HATA: Veritabani bilgileri ortam degiskenlerinden okunamadi.\n"
            "Lutfen .env.example dosyasini .env olarak kopyalayip DB_USER ve DB_PASSWORD alanlarini doldurun "
            "(guvenlik nedeniyle kod icine sabit root/sifre yazilmaz)."
        )
        sys.exit(1)

    return {
        "host": os.getenv("DB_HOST", "localhost"),
        "port": int(os.getenv("DB_PORT", "3306")),
        "user": db_user,
        "password": db_password,
        "database": os.getenv("DB_NAME", "recipe_app_db"),
    }


def main():
    db_config = get_db_config()

    data_file = (
        "data/recipes_with_calories.json"
        if os.path.exists("data/recipes_with_calories.json")
        else "data/recipes_cleaned_final.json"
    )
    nutrition_csv = "data/nutrition_reference.csv"

    with open(data_file, "r", encoding="utf-8") as f:
        recipes_data = json.load(f)

    conn = mysql.connector.connect(**db_config)
    cursor = conn.cursor()

    print(f"Kaynak dosya: {data_file}")
    print(f"Toplam {len(recipes_data)} tarif MySQL'e aktariliyor, lutfen bekleyin...")

    ingredient_cache = {}

    for item in recipes_data:
        adimlar = item.get("yapilis_adimlari", [])
        if isinstance(adimlar, list):
            instructions_text = "\n".join([f"{i+1}. {adim}" for i, adim in enumerate(adimlar)])
        else:
            instructions_text = str(adimlar)

        # A) Tarif ana bilgilerini 'recipes' tablosuna ekle
        cursor.execute("""
            INSERT INTO recipes
            (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method,
             total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
            VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
        """, (
            item.get("tarif_adi"),
            item.get("kategori"),
            int(item.get("hazirlik_suresi_dk", 15)),
            int(item.get("pisirme_suresi_dk", 25)),
            str(item.get("porsiyon", "4 Kişilik")),
            item.get("zorluk", "orta"),
            item.get("pisirme_yontemi", "Genel"),
            int(item.get("toplam_kalori_kcal", 0)),
            int(item.get("porsiyon_basi_kalori_kcal", 0)),
            float(item.get("porsiyon_basi_protein_g", 0.0)),
            float(item.get("porsiyon_basi_karbonhidrat_g", 0.0)),
            float(item.get("porsiyon_basi_yag_g", 0.0)),
            instructions_text,
        ))

        recipe_id = cursor.lastrowid

        # B) Malzemeleri 'ingredients' ve 'recipe_ingredients' tablolarina ekle
        malzemeler = item.get("malzemeler", [])
        if isinstance(malzemeler, list):
            for malz in malzemeler:
                if isinstance(malz, dict):
                    raw_name = str(malz.get("isim", "")).strip().lower()
                    ing_name = TURKISH_FIXES.get(raw_name, raw_name)
                    ing_cat = str(malz.get("malzeme_kategorisi", "Temel Gıda")).strip()
                    miktar = str(malz.get("miktar", "")).strip()
                    birim = str(malz.get("birim", "")).strip()
                    unit_amount = f"{miktar} {birim}".strip()
                    est_grams = malz.get("tahmini_gram")
                    kcal = malz.get("kalori_kcal")
                else:
                    raw_name = str(malz).strip().lower()
                    ing_name = TURKISH_FIXES.get(raw_name, raw_name)
                    ing_cat = "Temel Gıda"
                    unit_amount = "Yeteri kadar"
                    est_grams = None
                    kcal = None

                if not ing_name:
                    continue

                if ing_name not in ingredient_cache:
                    cursor.execute("""
                        INSERT IGNORE INTO ingredients (ingredient_name, category)
                        VALUES (%s, %s)
                    """, (ing_name, ing_cat))

                    cursor.execute(
                        "SELECT ingredient_id FROM ingredients WHERE ingredient_name = %s",
                        (ing_name,),
                    )
                    row = cursor.fetchone()
                    if row:
                        ingredient_cache[ing_name] = row[0]

                ing_id = ingredient_cache.get(ing_name)
                if ing_id:
                    cursor.execute("""
                        INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
                        VALUES (%s, %s, %s, %s, %s)
                    """, (recipe_id, ing_id, unit_amount, est_grams, kcal))

    # C) Referans kalori tablosunu (ingredient_nutrition) doldur
    nutrition_count = 0
    if os.path.exists(nutrition_csv):
        with open(nutrition_csv, "r", encoding="utf-8") as f:
            for row in csv.DictReader(f):
                ing_name = row["ingredient_name"].strip().lower()
                ing_id = ingredient_cache.get(ing_name)
                if ing_id:
                    cursor.execute("""
                        INSERT INTO ingredient_nutrition (ingredient_id, kcal_per_100g, protein_g, carb_g, fat_g)
                        VALUES (%s, %s, %s, %s, %s)
                        ON DUPLICATE KEY UPDATE
                            kcal_per_100g = VALUES(kcal_per_100g),
                            protein_g = VALUES(protein_g),
                            carb_g = VALUES(carb_g),
                            fat_g = VALUES(fat_g)
                    """, (
                        ing_id,
                        float(row["kcal_per_100g"]),
                        float(row["protein_g"]),
                        float(row["carb_g"]),
                        float(row["fat_g"]),
                    ))
                    nutrition_count += 1

    conn.commit()

    # Gercek veritabani kayit sayilarini sorgula (collation farki nedeniyle cache yerine gercek DB sayisi)
    cursor.execute("SELECT COUNT(*) FROM recipes")
    db_recipe_count = cursor.fetchone()[0]
    cursor.execute("SELECT COUNT(*) FROM ingredients")
    db_ingredient_count = cursor.fetchone()[0]

    cursor.close()
    conn.close()

    print("=== AKTARIM TAMAMLANDI! ===")
    print(f"- Veritabanindaki Toplam Tarif         : {db_recipe_count}")
    print(f"- Veritabanindaki Tekil Malzeme Sayisi : {db_ingredient_count}")
    print(f"- Eklenen Besin Referans Kaydi         : {nutrition_count}")


if __name__ == "__main__":
    main()
