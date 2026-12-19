# Gelecek Veri ve Öneri İyileştirmeleri — Product Backlog (8. Hafta — Data Analyst 2)

İlk sürüm teslimi sonrası Product Backlog'a aktarılması önerilen veri ve yapay zeka geliştirme maddeleridir:

1. **Tepsi Tatlıları Porsiyon Normalizasyonu:** `is_outlier=True` işaretli 54 yüksek kalorili tatlıda (`>1500 kcal`) porsiyon bilgisinin `8–12 Kişilik` olarak güncellenmesi.
2. **Kalori Referansının Genişletilmesi (%94 → %99):** `data/nutrition_reference.csv` dosyasına en sık rastlanan eksik nadir malzemelerin (bamya, barbunya, zencefil, kaymak vb.) eklenmesi.
3. **Kademeli Yedek (Fallback) Öneri Akışı:** `docs/no-result-scenarios.md` içinde tanımlanan 3 kademeli güvenli yedek öneri mantığının `recommender.py` içine `fallback=True` olarak eklenmesi.
4. **Bulanık Arama (Fuzzy Matching / RapidFuzz):** Serbest metin malzeme girişlerindeki yazım hatalarının (örn. `"domtes"`, `"sogan"`) otomatik düzeltilmesi.
5. **Kişiselleştirilmiş Öneri (Collaborative Filtering & Embeddings):** `user_favorites` ve `meal_records` geçmişi biriktikçe kullanıcı davranışına göre kişiselleştirilmiş sıralama ve anlamsal arama (Sentence-Transformers).
6. **Barkod & Paketli Ürün Entegrasyonu:** Open Food Facts API ile paketli ürün kalorisi ve alerjen bilgisinin otomatik çekilmesi.
