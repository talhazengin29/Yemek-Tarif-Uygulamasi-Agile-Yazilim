# 📊 AI Destekli Akıllı Yemek Uygulaması — Data Analyst Kapsamlı Final Raporu (1–8. Hafta)

**Hazırlayanlar:** Miraç Remzi Baykara (Data Analyst 1) & Oktay (Data Analyst 2)  
**Kapsam:** Veri Toplama, Temizleme & Standartlaştırma (ETL), Kalori ve Makro Motoru, 3NF MySQL Veritabanı Mimarisi, Alerjen/Beslenme Etiketleme ve AI Tarif Öneri Sistemi  
**Depo:** `Yemek-Tarif-Uygulamasi-Agile-Yazilim`

---

## 1. Yönetici Özeti
8 haftalık Agile/Scrum geliştirme sürecinde Data Analyst ekibi olarak uygulamanın tüm veri, veritabanı, kalori hesaplama, etiketleme ve öneri mantığı katmanları uçtan uca tasarlanmış ve doğrulanmıştır:

* **Toplam Temiz Tarif:** `3.320` benzersiz Türkçe tarif (`0` NaN, `0` boş malzeme/adım, `0` tekrarlı ad)
* **Standart Tekil Malzeme:** `1.223` malzeme (`53` kuralla `2.666` farklı/hatalı yazım düzeltildi, `8` ana kategori)
* **Kalori & Makro Motoru:** USDA & TürKomp kaynaklı `178` temel malzemeyle **%94.0** doğrudan kapsama, porsiyon başı medyan **359 kcal**
* **Veritabanı Mimarisi:** **8 tablo + 1 VIEW** (`MySQL 8.0`, 3NF, DBeaver ER diyagramı, `.env` güvenli ETL)
* **Etiketleme & AI Öneri:** `8` alerjen grubu, `4` beslenme türü (`1.935` vejetaryen, `762` etli, `590` vegan, `33` pesketaryen), `scripts/recommender.py` v2 (**9/9 otomatik test PASS**) ve 2 çalıştırılmış Jupyter Notebook

---

## 2. Veri Kaynakları, Temizleme ve Standartlaştırma
* **Ana Kaynaklar:** Yapılandırılmış 3.320 Türkçe tarif JSON verisi (`data/recipes_groq_cleaned.json`) + USDA FoodData Central ve TürKomp'tan derlenen 178 malzemelik besin referansı (`data/nutrition_reference.csv`).
* **Eksik Veri Yönetimi:** `scripts/clean_data.py` ile boş porsiyonlara `4 Kişilik`, hazırlık süresine `15 dk`, pişirme süresine `25 dk` atanmıştır.
* **Vaka Analizi (Farklı Yazım Sorunu):** İlk eşleştirme testlerinde `kuru soğan` ve `tere yağı` gibi farklı yazımlar nedeniyle *Soğanlı Domatesli Yumurta* 5 yerine 4 eşleşme veriyordu. 53 kurallı `INGREDIENT_SYNONYMS` sözlüğüyle **2.666 malzeme satırı** birleştirilerek tekil malzeme sayısı `1.276 → 1.223` oldu ve tarif 5/5 tam eşleşme sağladı.

![Veri Kalitesi ve Standartlaştırma Özeti](../presentation/charts/02_veri_kalitesi_standartlastirma.png)

---

## 3. Kalori ve Makro Hesaplama Motoru
`scripts/nutrition.py` ve `scripts/add_calories.py` ile tariflerdeki ev ölçüleri (su bardağı, yemek kaşığı, adet, paket) her malzemenin yoğunluğu (`density_g_per_ml`) üzerinden grama çevrilmiş ve 29.816 malzeme satırının **%94.0'ı (`28.032` satır)** birebir 178 temel malzeme referansından hesaplanmıştır. Kalan %6'lık nadir malzemelerde kategori ortalaması kullanılmış; 76 uç değer (`22` adet `<20 kcal`, `54` adet `>1500 kcal`) `is_outlier=True` ile işaretlenmiştir.

![Kategori Bazında Ortalama Porsiyon Kalorisi](../presentation/charts/01_kategori_kalori_dagilimi.png)

---

## 4. İlişkisel MySQL 8.0 Veritabanı Mimarisi ve Güvenlik
3NF ilişkisel tasarımla **8 tablo + 1 VIEW** kurulmuştur: `recipes`, `ingredients`, `ingredient_nutrition`, `recipe_ingredients`, `users`, `user_favorites`, `user_preferences`, `meal_records` ve `v_daily_calorie_summary`.

![DBeaver ER Diyagramı](../database/er_diagram.png)

* **Güvenlik Düzeltmesi:** `scripts/import_to_mysql.py` içinden sabit `root` ve şifre kaldırılıp `.env` ortam değişkenine geçilmiş, `.env.example` eklenmiştir.
* **Collation Düzeltmesi (`1223 → 1219`):** MySQL `utf8mb4_unicode_ci` aksan-duyarsız olduğu için birleşen 4 Türkçe karaktersiz çift (`toz seker`, `eriste`, `eriste makarna`, `rendelenmis sarımsak`) `TURKISH_FIXES` ile standartlaştırılıp doğrudan DB `COUNT(*)` raporlaması eklenmiştir.

---

## 5. Alerjen, Beslenme ve Öğün Türü Etiketleme
`scripts/labeling.py` ile 3.320 tarif 4 beslenme türüne (`1.935` vejetaryen, `762` etli, `590` vegan, `33` pesketaryen), 3 öğün türüne (`1.903` öğle/akşam, `1.132` ara öğün, `285` kahvaltı) ve 8 alerjen grubuna ayrılmıştır (`1.353` glutensiz tarif). `kuzu kulağı`, `köftelik bulgur` ve bitkisel süt istisnaları özel kurallarla çözülmüştür.

![Beslenme ve Öğün Dağılımı](../presentation/charts/03_beslenme_ve_ogun_dagilimi.png)

![8 Alerjen Grubu Dağılımı](../presentation/charts/04_alerjen_dagilimi.png)

---

## 6. AI Öneri Motoru (v2) ve Doğrulama Testleri
* **İki Aşamalı Mimari (`scripts/recommender.py`):** 1. aşamada alerjen, istenmeyen malzeme ve beslenme türü sert güvenlik filtresi uygulanır; 2. aşamada `eslesen_malzeme_sayisi DESC → eslesme_yuzdesi DESC → idf_skoru DESC` sıralaması yapılır. `build_ai_context()` seçilen tarifi AI chatbot için hazır RAG bağlamına çevirir.
* **Doğrulama Sonuçları:** İlk sürüm kural + IDF tabanlı olduğu için klasik %80/%20 eğitim-test ayrımı yerine **3.320 tarifin tamamı (%100) üzerinde** veri bütünlüğü denetimi, **9/9 PASS** otomatik öneri testi (`scripts/test_recommender.py`), **10/10** porsiyon ölçekleme doğrulaması (`notebooks/calorie-analysis.ipynb`) ve etiket analiz notebook'u (`notebooks/initial-recommendation-analysis.ipynb`) çalıştırılıp onaylanmıştır.

---

## 7. Bilinen Sınırlılıklar ve Gelecek Geliştirmeler
* **Sınırlılıklar:** Kaloriler yaklaşık tahmindir (tıbbi tavsiye değildir); alerjen tespiti çapraz bulaşmayı kapsamaz; 54 tepsi tatlısı varsayılan 4 kişilik bölündüğü için `is_outlier=True` işaretlidir.
* **Gelecek Sprint Backlog'u:** Tepsi tatlıları için `8–12 Kişilik` porsiyon normalizasyonu, `RapidFuzz` bulanık arama, 3 kademeli güvenli yedek (fallback) akışı ve canlı kullanıcı verisi biriktikçe %80/%20 ayrımlı Collaborative Filtering / Embedding tabanlı öneri modeli.
