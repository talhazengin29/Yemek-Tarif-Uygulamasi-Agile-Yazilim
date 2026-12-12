# Öneri Sistemi Veri Gereksinimleri (1. Hafta — Data Analyst 2)

Bu doküman, tarif öneri motorunun (`scripts/recommender.py`) kullanıcı profillerini, alerjilerini, mevcut malzemelerini ve kalori hedeflerini nasıl işleyeceğini tanımlar. Girdi alanlarının tam tablosu ayrıca `docs/recommendation-input-fields.xlsx` dosyasında yer alır.

## 1. Kullanılan Kullanıcı ve Tarif Girdi Alanları
| Girdi Grubu | Alanlar | Filtre Tipi |
| :--- | :--- | :--- |
| **Mevcut Malzemeler** | `user_ingredients`, `assume_pantry` | Birincil eşleştirme ve IDF skorlama |
| **Sağlık & Güvenlik (Sert Filtre)** | `excluded_allergens` (`gluten`, `sut`, `yumurta`, `kuruyemis`, `susam`, `deniz_urunu`, `soya`, `hardal`), `disliked_ingredients` | **Kesin Eleme** (içeren tarif asla önerilmez) |
| **Beslenme & Öğün Tercihi** | `diet_type` (`vegan`, `vejetaryen`, `pesketaryen`, `etli`), `meal_type` (`kahvalti`, `ogle_aksam`, `ara_ogun`) | Sert filtre (`data/recipe-tags.csv`) |
| **Kalori Hedefi** | `min_calories`, `max_calories` (kcal/porsiyon) | Aralık filtresi (`recipes.calories_per_serving`) |
| **Süre & Zorluk** | `difficulty` (`kolay`, `orta`, `zor`), `max_prep_time`, `max_cook_time`, `cooking_method` | 6 ana kriter filtreleri |

## 2. Backend Ekibine İletilen Veri Sözleşmesi
Backend API (`/api/recipes/recommend`) öneri motoruna JSON gövdesiyle yukarıdaki alanları iletir; motor her tarif için eşleşen malzeme listesini, eksik malzemeleri, eşleşme yüzdesini, porsiyon kalorisini, beslenme türünü ve alerjen listesini döndürür.
