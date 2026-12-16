# Öneri Sistemi Veri Hazırlık Kuralları (7. Hafta — Data Analyst 1)

Bu doküman, `data/recommendation-tags.csv`, `data/allergen-list.csv` ve `data/final-recommendation-dataset.csv` dosyalarının Backend ve Data Analyst 2 ekiplerine teslim edilmeden önce uygulanan veri hazırlık kurallarını tanımlar.

## 1. Etiket ve Kategori Standartları
* **Beslenme Türleri (`diet_type`):** Yalnızca 4 standart değer kullanılır: `vegan` (`590`), `vejetaryen` (`1.935`), `pesketaryen` (`33`), `etli` (`762`).
* **Alerjen Kodları (`data/allergen-list.csv`):** 8 standart ASCII kod kullanılır: `sut` (`2.246`), `gluten` (`1.967`), `yumurta` (`1.385`), `kuruyemis` (`555`), `susam` (`215`), `deniz_urunu` (`33`), `soya` (`16`), `hardal` (`11`). Alerjen içermeyen tariflerde `"yok"` değeri yer alır.
* **Kalori Aralıkları (`calorie_range`):** `dusuk` (`<300 kcal`), `orta` (`300–600 kcal`), `yuksek` (`>600 kcal`).
* **Süre ve Zorluk (`time_class`, `difficulty`):** `hizli` (`<=30 dk`), `orta` (`31–60 dk`), `uzun` (`>60 dk`) ve `kolay` / `orta` / `zor`.

## 2. Teslim Edilen Nihai Dosyalar
1. `data/recommendation-tags.csv` — 3.320 tarif için tüm öneri etiketleri.
2. `data/allergen-list.csv` — 8 alerjen grubu, Türkçe karşılıkları ve etkilenen tarif sayıları.
3. `data/final-recommendation-dataset.csv` — Öneri motorunun ve Backend API'nin tek tablodan okuyabileceği nihai birleştirilmiş veri seti (`is_outlier` bayrağı dahil).
