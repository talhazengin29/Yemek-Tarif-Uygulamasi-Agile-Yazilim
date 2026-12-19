# Nihai Öneri Sistemi Kuralları (7. Hafta — Data Analyst 2)

Yayın adayı sürüm (Release Candidate) için kesinleştirilen öneri ve sıralama kurallarıdır (`scripts/recommender.py` v2):

## 1. Kesin (Sert) Filtre Sırası
1. **Alerjen Eleme (`excluded_allergens`):** Belirtilen alerjenlerden herhangi birini içeren tarif kesinlikle elenir.
2. **İstenmeyen Malzeme (`disliked_ingredients`):** Kullanıcının sevmediği malzeme standartlaştırılarak elenir.
3. **Beslenme Türü (`diet_type`):** `vegan` → sadece vegan; `vejetaryen` → vegan + vejetaryen; `pesketaryen` / `etli` → ilgili sınıf.
4. **Kalori ve 6 Ana Kriter:** `min_calories`, `max_calories`, `category`, `meal_type`, `difficulty`, `max_prep_time`, `max_cook_time`, `cooking_method`.

## 2. Puanlama ve Tekrar Engelleme
* **Sıralama Anahtarı:** `(eslesen_malzeme_sayisi DESC, eslesme_yuzdesi DESC, idf_skoru DESC)`.
* **Tekrar Engelleme:** Sonuçlarda aynı `tarif_adi` iki kez yer almaz; `exclude_recipe_names` parametresiyle kullanıcının yakın zamanda gördüğü tarifler hariç tutulabilir.
* **AI Sohbet Bağlamı:** Seçilen tarif için `build_ai_context()` fonksiyonu beslenme türü, alerjenler, porsiyon kalorisi, makrolar, malzemeler ve adımları tek metinde LLM'e aktarır.
