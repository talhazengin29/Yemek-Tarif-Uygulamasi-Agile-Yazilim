# Final Kalori Analizi Raporu (8. Hafta — Data Analyst 2)

3.320 tarif için `scripts/nutrition.py` ve `scripts/add_calories.py` ile üretilen kalori/makro sonuçlarının nihai kapanış analizidir (`notebooks/calorie-analysis.ipynb` ile doğrulanmıştır).

## 1. Nihai İstatistikler
* **Hesaplanan Tarif Sayısı:** `3.320` (`29.816` malzeme satırı)
* **Referans Kapsama Oranı:** **`%94.0`** (`178` temel malzeme — USDA & TürKomp)
* **Porsiyon Başı Medyan Kalori:** **`359 kcal`**
* **Kategori Ortalamaları:** Ana Yemek `541`, Tatlı `760`, Kahvaltı `431`, Atıştırmalık `435`, Çorba `268`, Turşu `244`, Salata `240`, İçecek `213 kcal`
* **Porsiyon Ölçekleme Testi:** `0.5x`, `1x`, `2x` doğrusal ölçekleme 10 referans tarifte **10/10 geçti**.
* **Uç Değerler:** `76` tarif (`22` adet `<20 kcal`, `54` adet `>1500 kcal`) `is_outlier=True` olarak işaretlendi.
