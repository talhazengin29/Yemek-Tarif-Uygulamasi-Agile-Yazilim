# Veritabanı Aktarım Kontrol Listesi (5. Hafta — Data Analyst 1)

Bu kontrol listesi, temizlenmiş ve kalori/makro değerleriyle zenginleştirilmiş nihai veri setinin (`data/final/*.csv` ve `data/recipes_with_calories.json`) MySQL 8.0 (`recipe_app_db`) veritabanına güvenli aktarımı için izlenecek ön kontrol, yedekleme ve aktarım sonrası doğrulama adımlarını içerir.

---

## 1. Aktarım Öncesi Hazırlık ve Yedekleme
- [x] **Nihai Dosyalar Hazır:**
  - `data/final/recipes-final.csv` (`3.320` satır)
  - `data/final/ingredients-final.csv` (`1.223` tekil malzeme)
  - `data/final/calories-final.csv` (`3.320` satır, uç değer bayraklı)
  - `data/recipes_with_calories.json` (ETL scripti kaynağı)
- [x] **Şema ve İlişkiler Doğrulandı:** `database/create_tables.sql` (6 temel tablo) + 5. hafta tabloları (`database/user_preferences.sql`, `database/meal_records.sql`) hazır ve `utf8mb4_unicode_ci` karakter setinde.
- [x] **Ham ve Temiz Yedek:** Orijinal ham veri (`data/raw/recipes-raw.csv`) ve standartlaştırılmış ara veri (`data/processed/recipes-cleaned.csv`) ayrı klasörlerde saklandı.
- [ ] **Canlı DB Yedeği (Aktarım öncesi çalıştır):**
  ```bash
  mysqldump -u root -p recipe_app_db > backup_recipe_app_db_before_import.sql
  ```

---

## 2. Veri Alanı — MySQL Sütun Eşleştirme Kontrolü
| Nihai CSV / JSON Alanı | Hedef Tablo ve Sütun | Tip | Eksik / NaN |
| :--- | :--- | :--- | :---: |
| `tarif_adi` / `recipe_name` | `recipes.recipe_name` | `VARCHAR(255)` | 0 |
| `kategori` / `category` | `recipes.category` | `VARCHAR(100)` | 0 |
| `hazirlik_suresi_dk` | `recipes.prep_time_minutes` | `INT` | 0 |
| `pisirme_suresi_dk` | `recipes.cook_time_minutes` | `INT` | 0 |
| `porsiyon` / `servings` | `recipes.servings` | `VARCHAR(100)` | 0 |
| `zorluk` / `difficulty` | `recipes.difficulty` | `VARCHAR(50)` | 0 |
| `pisirme_yontemi` | `recipes.cooking_method` | `VARCHAR(100)` | 0 |
| `toplam_kalori_kcal` | `recipes.total_calories` | `INT` | 0 |
| `porsiyon_basi_kalori_kcal` | `recipes.calories_per_serving` | `INT` | 0 |
| `porsiyon_basi_protein_g` / `karb` / `yag` | `recipes.protein_g`, `carbs_g`, `fat_g` | `DECIMAL(6,1)` | 0 |
| `ingredient_name`, `category` | `ingredients.ingredient_name`, `category` | `VARCHAR` | 0 |
| `kcal_per_100g`, `protein_g`, `carb_g`, `fat_g` | `ingredient_nutrition.*` | `DECIMAL` | 0 (178 referans) |

---

## 3. Aktarım Sonrası Doğrulama Sorguları (DBeaver / MySQL)
Aktarım (`python scripts/import_to_mysql.py`) tamamlandıktan sonra aşağıdaki sorgularla beklenen sayılar doğrulanmalıdır:

```sql
USE recipe_app_db;

-- 1. Beklenen satır sayıları: recipes=3320, ingredients=1223, ingredient_nutrition=178
SELECT 'recipes' AS tablo, COUNT(*) AS kayit FROM recipes
UNION ALL SELECT 'ingredients', COUNT(*) FROM ingredients
UNION ALL SELECT 'recipe_ingredients', COUNT(*) FROM recipe_ingredients
UNION ALL SELECT 'ingredient_nutrition', COUNT(*) FROM ingredient_nutrition;

-- 2. Boş/eksik temel alan kontrolü (0 dönmeli)
SELECT COUNT(*) AS eksik_kayit
FROM recipes
WHERE recipe_name IS NULL OR category IS NULL OR instructions IS NULL OR calories_per_serving <= 0;

-- 3. Yetim (orphan) köprü kaydı kontrolü (0 dönmeli)
SELECT COUNT(*) AS yetim_kayit
FROM recipe_ingredients ri
LEFT JOIN recipes r ON ri.recipe_id = r.recipe_id
LEFT JOIN ingredients i ON ri.ingredient_id = i.ingredient_id
WHERE r.recipe_id IS NULL OR i.ingredient_id IS NULL;
```

## 4. Backend Ekibine Bildirilen Bilinen Notlar
* 76 tarifte porsiyon başı kalori `<20` veya `>1500 kcal` aralığında olup `data/final/calories-final.csv` dosyasında `is_outlier = True` olarak işaretlenmiştir.
* 178 temel malzeme doğrudan `ingredient_nutrition` tablosunda yer alır; geri kalan nadir malzemeler kategori ortalamasıyla hesaplanmıştır.
