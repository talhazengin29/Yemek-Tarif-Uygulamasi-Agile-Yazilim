# 🎤 Data Analyst 1 & 2 Sunum Konuşma Metni ve Soru-Cevap Kılavuzu

Bu dosya, **Miraç (Data Analyst 1)** ve **Oktay (Data Analyst 2)** için proje sunumunda doğrudan kullanabilecekleri 2'şer dakikalık akıcı konuşma metinlerini, canlı demo sırasını ve hocanın sorabileceği kritik soruların hazır cevaplarını içerir.

---

## 1. Data Analyst 1 Konuşma Metni (Veri Hattı, Kalori Motoru & MySQL Veritabanı)

> **Süre:** ~2 dakika · **Ekranda Açık Olacak:** `database/er_diagram.png` (veya DBeaver)

"Merhaba hocam, ben Miraç. Projede **Data Analyst 1** olarak veri toplama, temizleme, kalori hesaplama ve MySQL veritabanı mimarisinden sorumluydum.

1. **Veri Toplama ve Temizleme:**
   Başlangıçta **3.320 Türkçe tariften** oluşan yapılandırılmış veri setimizi aldık. Yaptığımız keşifsel analizde (`check_data.py`) 6 ana filtre kriterindeki (`kategori`, `porsiyon`, `hazırlık/pişirme süresi`, `zorluk`, `pişirme yöntemi`) eksik değerleri standart varsayılanlarla doldurduk. Yapılış adımı veya malzemesi boş olan **0 kayıt** bıraktık ve 3.320 tarifin tamamının benzersiz olduğunu doğruladık.

2. **Malzeme Standartlaştırma (Gerçek Vaka Analizi):**
   Veri setini test ederken çok kritik bir sorun yakaladık: Aynı malzeme farklı şekillerde yazıldığı için (örneğin `soğan` yerine `kuru soğan`, `tereyağı` yerine `tere yağı` veya `sarimsak`) kullanıcı elindeki malzemeyle arama yaptığında *Soğanlı Domatesli Yumurta* gibi tarifler 5/5 yerine 4/5 eşleşiyordu. Bunun için **53 kurallı bir eş anlamlılar sözlüğü** (`clean_data.py` ve `standardize_db.sql`) yazıp **2.666 malzeme satırını** standartlaştırdık; tekil malzeme sayısını 1.276'dan **1.223'e** indirdik ve tüm malzemeleri **8 ana kategoriye** ayırdık.

3. **Kalori ve Makro Motoru:**
   Ham veride kalori alanı yoktu. USDA FoodData Central ve TürKomp referanslarından **178 temel Türk mutfağı malzemesi** için 100 gramlık kalori ve makro tablosu (`nutrition_reference.csv`) oluşturduk. Ev ölçü birimlerini (su bardağı, yemek kaşığı, adet, paket) malzeme yoğunluklarıyla grama çeviren Python motorumuzla (`nutrition.py`, `add_calories.py`) 29.816 malzeme satırının **%94'ünü birebir referanstan** hesapladık. Porsiyon başı medyan kalorimiz **359 kcal** çıktı.

4. **İlişkisel MySQL Mimarisi (ER Diyagramı):**
   Son olarak tüm bu yapıyı **3NF ilişkisel tasarımla MySQL 8.0**'a aktardık. Ekranda gördüğünüz gibi **8 tablo ve 1 günlük kalori özeti görünümü (`VIEW`)** oluşturduk: `recipes`, `ingredients`, `ingredient_nutrition`, `recipe_ingredients`, `users`, `user_favorites`, `user_preferences` ve `meal_records`. Şimdi öneri algoritması ve alerjen/beslenme analizleri için sözü Oktay'a bırakıyorum."

---

## 2. Data Analyst 2 Konuşma Metni (Etiketleme, AI Öneri Motoru & Doğrulama)

> **Süre:** ~2 dakika · **Ekranda Açık Olacak:** `notebooks/initial-recommendation-analysis.ipynb` veya terminalde `python scripts/test_recommender.py`

"Merhaba hocam, ben Oktay. Projede **Data Analyst 2** olarak tarif etiketleme, AI öneri sisteminin veri mantığı, doğrulama testleri ve kalite analizlerinden sorumluydum.

1. **Alerjen ve Beslenme Türü Etiketleme:**
   3.320 tarifin tamamını `labeling.py` modülümüzle **8 alerjen grubuna** (`süt`, `gluten`, `yumurta`, `kuruyemiş`, `susam`, `deniz ürünü`, `soya`, `hardal`) ve **4 beslenme türüne** ayırdık. Veri setimizde **1.935 vejetaryen**, **762 etli**, **590 vegan**, **33 pesketaryen** ve **1.353 glutensiz** tarif bulunuyor. Ayrıca `kuzu kulağı` ve `köftelik bulgur` gibi yanlış eşleşebilecek istisnaları özel kurallarla düzelttik.

2. **AI Tarif Öneri Motoru (`recommender.py` v2):**
   Backend API'ye doğrudan bağlanabilen, sıfır harici bağımlılıklı ve milisaniyeler içinde çalışan öneri motorumuzu yazdık. Motor iki aşamalı çalışıyor:
   * **1. Aşama (Sert Güvenlik Filtresi):** Kullanıcının seçtiği alerjenleri, sevmediği malzemeleri ve diyet kısıtını puanlamaya bile almadan kesin olarak eler.
   * **2. Aşama (Açıklanabilir Sıralama):** Önce **eşleşen malzeme sayısı**, sonra **eşleşme yüzdesi**, eşitlik durumunda ise tuz/su yerine patlıcan veya tavuk gibi ayırt edici malzemeleri ödüllendiren **IDF skoru** ile sıralar.
   * Ayrıca seçilen tarifi kalori, alerjen ve adımlarıyla birlikte AI sohbet asistanına hazır bağlam olarak veren `build_ai_context()` fonksiyonunu hazırladık.

3. **Doğrulama Testleri ve Sınırlılıklar:**
   Hem `test_recommender.py` ile **9/9 otomatik senaryoyu** (alerjen eleme, vegan filtre, düşük kalori, yazım toleransı, sıfır sonuç) geçtik hem de iki Jupyter Notebook (`initial-recommendation-analysis.ipynb` ve `calorie-analysis.ipynb`) ile porsiyon ölçeklemelerini (`0.5x / 1x / 2x`) doğruladık. Son olarak sistemin tıbbi tavsiye olmadığı ve 76 uç kalori kaydının (`is_outlier=True`) işaretlendiği sınırlılık dokümanlarımızı (`docs/ai-limitations.md`, `docs/data-limitations.md`) şeffaf biçimde belgeledik."

---

## 3. Canlı Gösterim Akışı (1 Dakika)
1. **DBeaver / ER Diyagramı:** `database/er_diagram.png` açılır → 6/8 tablonun Foreign Key bağlantıları gösterilir.
2. **Jupyter Notebook (GitHub'dan):** `notebooks/initial-recommendation-analysis.ipynb` açılır → alerjen/vegan dağılımı ve öneri çıktıları gösterilir.
3. **Otomatik Test (VS Code Terminali):** `python scripts/test_recommender.py` çalıştırılır → **`9 geçti, 0 kaldı`** çıktısı ekranda gösterilir.

---

## 4. Hocanın Sorabileceği 6 Kritik Soru ve Hazır Cevaplar

| # | Muhtemel Soru | Nokta Atışı Hazır Cevap |
| :---: | :--- | :--- |
| **1** | **"Kalorileri nereden buldunuz, ne kadar doğru?"** | "USDA FoodData Central ve TürKomp'tan 178 temel malzeme için 100g besin referans tablosu (`nutrition_reference.csv`) oluşturduk. Ev ölçü birimlerini malzeme yoğunluklarıyla grama çevirdik; 29.816 malzeme satırının **%94'ü birebir referanstan**, kalan %6'sı kategori ortalamasından hesaplandı. Medyan 359 kcal çıktı; tahmin olduğunu `docs/kalori-veri-kaynagi.md` dosyasında açıkça belirttik." |
| **2** | **"Neden NoSQL (MongoDB) değil de MySQL seçtiniz?"** | "Tarif–Malzeme arasında çoka-çok (`N-M`) ilişki, kullanıcı favorileri, öğün takibi ve çoklu filtre sorguları (`JOIN`, `GROUP BY`, `UNIQUE KEY`) olduğu için veri tutarlılığı ve ilişkisel bütünlük (`FOREIGN KEY`) açısından 3NF MySQL 8.0 en doğru seçimdi." |
| **3** | **"Alerjisi olan kullanıcıya yanlışlıkla alerjenli tarif önerilirse ne olur?"** | "Alerjen (`excluded_allergens`) ve beslenme türü (`diet_type`) puanlama faktörü değil, **1. aşama sert güvenlik filtresidir**. Alerjen içeren tarif puanlamaya bile girmeden elenir ve sıfır sonuç yedek kurallarında bile asla gevşetilmez (`TS-07` ile doğrulandı)." |
| **4** | **"Neden sadece eşleşme yüzdesine göre sıralamadınız?"** | "Sadece yüzdeye göre sıralayınca 3 malzemeli *Sade Omlet* (%100), kullanıcının girdiği 5 malzemenin tamamını kullanan *Soğanlı Domatesli Yumurta*'nın (%71.4) önüne geçiyordu. Bu yüzden sıralamayı **önce eşleşen malzeme sayısı, sonra yüzde, sonra IDF skoru** yaptık." |
| **5** | **"Uç kalori değerleri (`>1500 kcal`) neden oluştu, nasıl yönettiniz?"** | "Ham veride porsiyonu boş olan büyük tepsi tatlıları varsayılan `4 Kişilik` bölündüğü için 54 tarif `>1500 kcal`, 22 içecek/turşu `<20 kcal` çıktı. Bu 76 kaydı gizlemek yerine `calories-final.csv` içinde `is_outlier=True` ile işaretledik ve 8–12 kişilik porsiyon düzeltmesini `docs/future-data-improvements.md` backlog'una aldık." |
| **6** | **"Backend ekibi sizin kodunuzu nasıl kullanacak?"** | "İki yol sunduk: İsterlerse doğrudan MySQL tablolarımızdan SQL ile çekebilirler, isterlerse `scripts/recommender.py` modülünü FastAPI/Python servisine import edip `recommend()` ve `build_ai_context()` fonksiyonlarını çağırabilirler. Örnek FastAPI kodu `docs/ai_api_documentation.md` içinde hazır." |
