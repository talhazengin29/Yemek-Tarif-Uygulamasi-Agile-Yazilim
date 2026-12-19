# Öneri Puanlama ve Sıralama Kuralları (3. Hafta — Data Analyst 2)

Bu doküman, `scripts/recommender.py` içindeki öneri motorunun bir tarifi neden diğerinin üstünde önerdiğini açıklanabilir (explainable) şekilde tanımlar.

## 1. İki Aşamalı İşlem Akışı

### Aşama 1 — Sert Filtreleme (Kesin Eleme)
Aşağıdaki kurallardan herhangi birini ihlal eden tarifler puanlamaya girmeden elenir:
1. **Alerjen Güvenliği:** `excluded_allergens` listesinde bulunan herhangi bir alerjeni içeren tarif elenir.
2. **İstenmeyen Malzeme:** `disliked_ingredients` listesindeki herhangi bir malzemeyi içeren tarif elenir.
3. **Beslenme Türü (`diet_type`):** `vegan` seçilirse yalnızca vegan; `vejetaryen` seçilirse vegan + vejetaryen tarifler geçer.
4. **Kalori ve 6 Ana Kriter:** `min_calories`, `max_calories`, `category`, `meal_type`, `difficulty`, `max_prep_time`, `max_cook_time`, `cooking_method`.

### Aşama 2 — Puanlama ve Sıralama (Scoring)
Sert filtrelerden geçen tarifler için 3 ölçüt hesaplanır:
1. **`eslesen_malzeme_sayisi` (1. Öncelik):** Kullanıcının girdiği (standartlaştırılmış) malzemelerden kaçının tarifte geçtiği.
2. **`eslesme_yuzdesi` (2. Öncelik):** $\frac{\text{Eşleşen Malzeme}}{\text{Tarifteki Toplam Malzeme}} \times 100$. Eksik malzemesi en az olan tarifi öne çıkarır.
3. **`idf_skoru` (3. Öncelik):** $\sum_{m \in \text{Eşleşen}} \left(\ln\frac{N + 1}{\text{df}(m) + 1} + 1\right)$. Tuz/su gibi yaygın malzemeler yerine patlıcan, tavuk göğsü gibi ayırt edici malzemeleri ödüllendirir.

## 2. Tekrar Öneriyi Engelleme (Deduplication)
Sonuç listesi `tarif_adi` bazında tekilleştirilir ve isteğe bağlı `exclude_recipe_names` (kullanıcının daha önce gördüğü/beğenmediği tarifler) parametresiyle aynı tarifin tekrar tekrar önerilmesi engellenir.
