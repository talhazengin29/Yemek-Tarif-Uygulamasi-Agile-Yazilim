# Veri Analizi Teknik Devir Teslim Kılavuzu — Handover (8. Hafta — Data Analyst 1 & 2)

Bu doküman, projeyi devralacak veya yeni sprintlerde geliştirecek geliştiriciler için veri hattını, script çalıştırma sırasını ve klasör yapısını tek sayfada özetler.

## 1. Uçtan Uca Yeniden Çalıştırma Sırası
```bash
# 1. Ham veriyi analiz et (EDA)
python scripts/check_data.py

# 2. Eksik verileri doldur ve 53 kuralla malzemeleri standartlaştır
python scripts/clean_data.py

# 3. 178 malzemelik CSV referansıyla kalori ve makroları hesapla
python scripts/add_calories.py

# 4. Öneri motoru otomatik testlerini çalıştır (9/9 PASS)
python scripts/test_recommender.py

# 5. MySQL'e aktar (önce database/create_tables.sql, user_preferences.sql, meal_records.sql çalıştırılır)
python scripts/import_to_mysql.py
```

## 2. Kritik Dosya Haritası
* **Veritabanı Şemaları:** `database/create_tables.sql`, `database/user_preferences.sql`, `database/meal_records.sql`, `database/er_diagram.png`.
* **Nihai Veri Arşivleri:** `data/final-dataset/` (DA1) ve `data/final-data-archive/` (DA2).
* **AI Öneri & Etiketleme Modülleri:** `scripts/recommender.py`, `scripts/labeling.py`, `scripts/nutrition.py`.
* **Analiz Notebook'ları:** `notebooks/initial-recommendation-analysis.ipynb`, `notebooks/calorie-analysis.ipynb`.
