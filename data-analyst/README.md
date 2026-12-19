# 🍲 Yapay Zeka Destekli Akıllı Yemek Uygulaması — Veri Hattı, Veritabanı, Kalori & AI Öneri Sistemi (1–8. Hafta Nihai Teslim)

Bu depo (repository), projenin 8 haftalık Agile/Scrum süreci boyunca **Data Analyst 1 & Data Analyst 2** kapsamında üretilen tüm veritabanı şemalarını, temizlenmiş ve kalori/etiket eklenmiş nihai veri arşivlerini, Jupyter analiz notebook'larını, AI öneri motorunu ve teknik dokümantasyonları içerir.

---

## 📊 Nihai Proje Metrikleri
* **Toplam Temiz Tarif:** `3.320` adet (`0` NaN, `0` tekrarlı tarif adı)
* **Standart Tekil Malzeme:** `1.223` adet (`2.666` farklı/hatalı yazım 53 kuralla düzeltildi, 8 ana kategori)
* **Kalori & Makro Motoru:** `178` temel malzeme (USDA & TürKomp) ile **%94.0** doğrudan kapsama, medyan **359 kcal/porsiyon**
* **Beslenme & Alerjen Etiketleri:** `1.935` vejetaryen, `762` etli, `590` vegan, `33` pesketaryen · `8` alerjen grubu (`1.353` glutensiz tarif)
* **Veritabanı Mimarisi:** **8 tablo + 1 VIEW** (`recipes`, `ingredients`, `ingredient_nutrition`, `recipe_ingredients`, `users`, `user_favorites`, `user_preferences`, `meal_records`, `v_daily_calorie_summary`)
* **Otomatik Doğrulama:** `scripts/test_recommender.py` (**9/9 PASS**) + 2 çalıştırılmış Jupyter Notebook

---

## 📁 Nihai Klasör Yapısı (8 Hafta Tamamlandı)

```text
yemek-tarifi-projesi/
├── database/                   # create_tables.sql, user_preferences.sql, meal_records.sql, er_diagram.png
├── ai-data/                    # processed_recipes.csv, data_preprocessing.py
├── data/
│   ├── raw/                    # recipes-raw.csv
│   ├── processed/              # recipes-cleaned.csv, calorie-data.csv
│   ├── final/                  # recipes-final.csv, ingredients-final.csv, calories-final.csv
│   ├── final-dataset/          # DA1 8. hafta nihai veri arşivi (6 dosya)
│   ├── final-data-archive/     # DA2 8. hafta nihai analiz & test arşivi (5 dosya)
│   └── *.csv / *.xlsx / *.json # nutrition_reference.csv, recipe-tags.csv, allergen-tags.csv, allergen-list.csv,
│                               # difficulty-levels.csv, recommendation-tags.csv, final-recommendation-dataset.csv,
│                               # sample-recipes.csv, sample-ingredients.csv, calorie-validation-cases.csv,
│                               # recommendation-test-cases.csv, recommendation-errors.csv, *.xlsx, recipes_with_calories.json
├── notebooks/                  # initial-recommendation-analysis.ipynb, calorie-analysis.ipynb (çıktılarıyla doğrulandı)
├── scripts/                    # check_data.py, clean_data.py, labeling.py, nutrition.py, add_calories.py,
│                               # recommender.py (v2), test_recommender.py (9/9 PASS), import_to_mysql.py
├── docs/                       # 1–8. hafta tüm Data Analyst 1 & 2, veritabanı, kalori ve AI dokümanları (36+ dosya)
├── schema.sql                  # Ana MySQL şeması
├── standardize_db.sql          # Canlı MySQL malzeme standartlaştırma sorgusu
├── add_calories_db.sql         # Canlı MySQL kalori sütunları ekleme sorgusu
├── er_diagram.png              # DBeaver ER diyagramı
├── CONTEXT.md                  # AI asistan proje hafıza dosyası
└── README.md                   # Proje ana kılavuzu
```

---

## 🚀 Hızlı Çalıştırma
```bash
# 1. Kalori ve besin değerlerini hesapla
python scripts/add_calories.py

# 2. Öneri motoru otomatik testlerini çalıştır (9/9 PASS)
python scripts/test_recommender.py
```
