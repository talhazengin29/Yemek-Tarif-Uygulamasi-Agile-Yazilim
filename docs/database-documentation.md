# Veritabanı Dokümantasyonu (8. Hafta — Proje Geneli)

Bu doküman, **AI Destekli Akıllı Yemek Uygulaması** projesinin MySQL 8.0 (`recipe_app_db`, `utf8mb4_unicode_ci`) 3NF ilişkisel veritabanı mimarisini, 8 tablosunu, görünüm (VIEW) yapısını ve kurulum adımlarını özetler.

---

## 1. Tablo Mimarisi ve İlişkiler (`database/er_diagram.png`)

| # | Tablo Adı | SQL Dosyası | Amaç | İlişkiler (FK) |
| :---: | :--- | :--- | :--- | :--- |
| 1 | `recipes` | `database/create_tables.sql` | 3.320 tarif, 6 ana filtre, kalori & makro değerleri, adımlar | — |
| 2 | `ingredients` | `database/create_tables.sql` | 1.223 standart tekil malzeme ve 8 ana kategori | `UNIQUE(ingredient_name)` |
| 3 | `ingredient_nutrition` | `database/create_tables.sql` | 178 temel malzeme için 100g bazlı kalori/makro referansı | `ingredient_id → ingredients` |
| 4 | `recipe_ingredients` | `database/create_tables.sql` | Tarif ↔ Malzeme N-M köprü tablosu (`29.816` satır, tahmini gram ve kalori) | `recipe_id → recipes`, `ingredient_id → ingredients` |
| 5 | `users` | `database/create_tables.sql` | Kullanıcı hesap ve kimlik bilgileri | `UNIQUE(username, email)` |
| 6 | `user_favorites` | `database/create_tables.sql` | Kullanıcının favori tarifleri (mükerrer korumalı) | `UNIQUE(user_id, recipe_id)`, FK → `users`, `recipes` |
| 7 | `user_preferences` | `database/user_preferences.sql` | Yaş, boy, kilo, günlük kalori hedefi, diyet türü, alerjiler, istenmeyen malzemeler | `UNIQUE(user_id)`, FK → `users` |
| 8 | `meal_records` | `database/meal_records.sql` | Günlük öğün (`kahvalti`, `ogle`, `aksam`, `ara_ogun`), porsiyon ve kalori kayıtları | FK → `users`, `recipes` |

* **Görünüm (VIEW):** `v_daily_calorie_summary` (`database/meal_records.sql`) — Kullanıcının günlük toplam kalori/makrosunu ve kalan hedef kalorisini hesaplar.

---

## 2. Kurulum Sırası
1. `database/create_tables.sql` → Temel 6 tabloyu oluşturur.
2. `database/user_preferences.sql` ve `database/meal_records.sql` → 5. hafta profil & öğün takibi tablolarını ekler.
3. `python scripts/import_to_mysql.py` → `data/recipes_with_calories.json` ve `data/nutrition_reference.csv` verilerini MySQL'e aktarır.
4. `docs/database-import-checklist.md` içindeki 3 doğrulama SQL sorgusuyla kayıt sayıları (`recipes=3320`, `ingredients=1223`, `ingredient_nutrition=178`) onaylanır.
