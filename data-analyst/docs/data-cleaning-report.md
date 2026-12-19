# Veri Temizleme Raporu (3. Hafta — Data Analyst 1)

Bu rapor, ham veri seti (`data/raw/recipes-raw.csv` & `data/recipes_groq_cleaned.json`) üzerinde `scripts/clean_data.py` (`ai-data/data_preprocessing.py`) ile yapılan temizleme işlemlerini özetler.

## 1. Uygulanan Temizleme Adımları
1. **Gereksiz Meta Sütun Kaldırma:** Ham verideki dahili `_source` sütunu kaldırıldı.
2. **Eksik Değer Doldurma (Imputation):**
   * Eksik `porsiyon` değerleri → **`4 Kişilik`**
   * Eksik `hazirlik_suresi_dk` değerleri → **`15`** dk
   * Eksik `pisirme_suresi_dk` değerleri → **`25`** dk
3. **Veri Tipi Standartlaştırma:** Liste formatında gelen `pisirme_yontemi` alanları (örn. `['fırın']`) düz metne (`'fırın'`) dönüştürüldü; süre sütunları `int` yapıldı.
4. **Malzeme Yazım Standartlaştırması:** 53 kurallı `INGREDIENT_SYNONYMS` sözlüğü ile **2.666** malzeme satırındaki yazım farkı/hatası düzeltildi; tekil malzeme sayısı **1.276 → 1.223** oldu.
5. **Kategorilendirme:** Tüm malzemeler `"Genel"` yerine 8 ana kategoriye ayrıldı.

## 2. Temizleme Öncesi vs. Sonrası Özeti
| Metrik | Temizleme Öncesi | Temizleme Sonrası |
| :--- | :---: | :---: |
| Toplam Tarif Sayısı | 3.320 | 3.320 |
| Eksik (NaN) Filtre Alanı | Var (`porsiyon`, süreler) | **0** |
| Boş Malzeme / Yapılış Adımı | 0 | **0** |
| Tekil Malzeme Sayısı | 1.276 | **1.223** |
| Standartlaştırılan Malzeme Satırı | — | **2.666** |
| Çıktı Dosyaları | `data/raw/recipes-raw.csv` | `data/processed/recipes-cleaned.csv`, `ai-data/processed_recipes.csv` |
