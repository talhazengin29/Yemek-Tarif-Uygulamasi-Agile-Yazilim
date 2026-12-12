# Veri Sözlüğü — Data Dictionary (2. Hafta — Data Analyst 1)

Bu sözlük, proje kapsamındaki CSV/JSON veri setleri ile MySQL tablolarındaki tüm sütunların tanımını, tipini ve geçerli değer aralıklarını belgeler.

## 1. `data/processed/recipes-cleaned.csv` & `recipes` Tablosu
| Sütun (CSV) | Sütun (MySQL) | Tip | Örnek Değer | Açıklama |
| :--- | :--- | :--- | :--- | :--- |
| `recipe_id` | `recipe_id` | INT (PK) | `2799` | Tarifin benzersiz kimliği |
| `tarif_adi` | `recipe_name` | VARCHAR(255) | `Soğanlı Domatesli Yumurta` | Tarif başlığı |
| `kategori` | `category` | VARCHAR(100) | `kahvaltı` | 8 ana kategoriden biri |
| `porsiyon` | `servings` | VARCHAR(100) | `4 Kişilik` | Porsiyon metni |
| `hazirlik_suresi_dk` | `prep_time_minutes` | INT | `15` | Hazırlık süresi (dk) |
| `pisirme_suresi_dk` | `cook_time_minutes` | INT | `25` | Pişirme süresi (dk) |
| `zorluk` | `difficulty` | VARCHAR(50) | `kolay` | `kolay`, `orta`, `zor` |
| `pisirme_yontemi` | `cooking_method` | VARCHAR(100) | `ocak` | Pişirme tekniği |
| `porsiyon_basi_kalori_kcal` | `calories_per_serving` | INT | `359` | Porsiyon başı tahmini kcal |
| `beslenme_turu` | — (`recipe-tags.csv`) | VARCHAR(30) | `vejetaryen` | `vegan`, `vejetaryen`, `pesketaryen`, `etli` |
| `ogun_turu` | — (`recipe-tags.csv`) | VARCHAR(30) | `kahvalti` | `kahvalti`, `ogle_aksam`, `ara_ogun` |
| `alerjenler` | — (`allergen-tags.csv`) | VARCHAR(150) | `sut, yumurta` | Tespit edilen alerjen kodları |

## 2. `data/processed/calorie-data.csv` & `ingredient_nutrition` Tablosu
| Sütun | Tip | Birim | Açıklama |
| :--- | :--- | :--- | :--- |
| `toplam_kalori_kcal` | INT | kcal | Tarifin toplam kalorisi |
| `porsiyon_sayisi` | FLOAT | kişi | Hesaplamada kullanılan sayısal porsiyon |
| `porsiyon_basi_kalori_kcal` | INT | kcal | 1 porsiyon enerji değeri |
| `porsiyon_basi_protein_g` | DECIMAL(6,1) | g | 1 porsiyon protein |
| `porsiyon_basi_karbonhidrat_g` | DECIMAL(6,1) | g | 1 porsiyon karbonhidrat |
| `porsiyon_basi_yag_g` | DECIMAL(6,1) | g | 1 porsiyon yağ |
| `kalori_araligi` | VARCHAR(20) | — | `dusuk` (<300), `orta` (300–600), `yuksek` (>600) |
| `kalori_kapsama_orani` | DECIMAL(5,1) | % | Referans CSV'den birebir eşleşen malzeme oranı |
