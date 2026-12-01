# PROJE VE GELİŞTİRİCİ HAFIZA DOSYASI (CONTEXT.md)

Bu dosya, yapay zeka asistanının (Antigravity / AI Agent) projeyi, mevcut ilerlemeyi, veritabanı mimarisini ve geliştiricinin çalışma stilini sıfır kayıpla anlaması için oluşturulmuş merkezi hafıza belgesidir.

---

## 1. Geliştirici Profili ve İletişim Tercihleri
* **Geliştirici:** Miraç Remzi Baykara (Yazılım Geliştirme öğrencisi).
* **Projedeki Rolü:** Veri Analisti (Data Analyst) & Veritabanı/ETL Geliştiricisi (Oktay ile birlikte).
* **Çalışma ve Öğrenme Stili:** 
  * Pratik ve kod odaklıdır. Uzun teorik anlatımlar yerine doğrudan uygulanabilir, adım adım (1, 2, 3 şeklinde), net ve somut çözümler ister.
  * Samimi, doğal, ekip arkadaşı/kanka havasında ama teknik olarak eksiksiz bir iletişim dilini tercih eder.
* **Kullandığı Araçlar:** VS Code, DBeaver, MySQL, Python (Pandas, JSON, CSV, mysql-connector), Git/GitHub, Trello.

---

## 2. Proje Özeti: AI Destekli Akıllı Yemek Uygulaması
* **Proje Vizyonu:** Kullanıcının elindeki malzemeleri girerek hazırlayabileceği yemekleri bulmasını, 6 ana kritere ve kaloriye göre tarif filtrelemesini ve seçtiği tarif hakkında yapay zeka (AI) sohbet asistanına soru sorabilmesini sağlayan web/mobil tabanlı uygulama.
* **Yönetim Metodolojisi:** Agile / Scrum (Trello üzerinden Sprint bazlı takip).
* **GitHub Repo:** `https://github.com/talhazengin29/Yemek-Tarif-Uygulamasi-Agile-Yazilim`
* **Ekip Yapısı:**
  * **Veri Analisti (Data Analyst):** Miraç Remzi Baykara & Oktay
  * **Product Owner / Analiz:** Sude Bal
  * **Scrum Master / Frontend:** Meryem Somuncu
  * **Backend Developers:** Faruk Efe Uzun, Kemal Can Bozkurt
  * **Business Analyst & UI/UX:** Ayşegül Akman

---

## 3. Klasör ve Dosya Mimarisi (`yemek-tarifi-projesi`)
```text
yemek-tarifi-projesi/
├── data/
│   ├── recipes_groq_cleaned.json      # Ham veri seti (3.320 Türkçe tarif - tek düzenli kaynak)
│   ├── recipes_cleaned_final.json     # Temizlenmiş ve standartlaştırılmış veri seti (0 NaN, 1.223 tekil malzeme)
│   ├── nutrition_reference.csv        # 178 temel malzeme için 100g bazlı kalori & makro referans tablosu
│   ├── recipes_with_calories.json     # Kalori ve makro değerleri eklenmiş nihai veri seti (%94 referans kapsamı)
│   ├── calorie_outliers.csv           # Kalori uç değer kontrol raporu (76 tarif)
│   ├── sample_recipes.json            # 8 kategorinin tamamından 20 adet örnek tarif
│   └── recommender_test_cases.json    # Öneri algoritması otomatik test verileri (TS-01 - TS-06)
├── scripts/
│   ├── check_data.py                  # Veri keşfi (EDA), kategori dağılımı ve NaN analizi
│   ├── clean_data.py                  # Eksik veri doldurma, 53 kurallı malzeme standartlaştırma ve 8 kategori atama
│   ├── nutrition.py                   # Birim -> gram dönüşümü ve kalori/makro hesaplama motoru
│   ├── add_calories.py                # JSON + CSV birleştirip recipes_with_calories.json üreten script
│   ├── import_to_mysql.py             # Kalorili nihai veriyi 6 tablolu MySQL veritabanına aktaran ETL scripti
│   ├── recommender.py                 # IDF ağırlıklı tarif öneri motoru (v1) + AI sohbet bağlamı üreticisi
│   └── test_recommender.py            # 7/7 geçen otomatik öneri test suite'i
├── schema.sql                         # 6 tablolu 3NF MySQL şeması (recipes, ingredients, ingredient_nutrition, recipe_ingredients, users, user_favorites)
├── standardize_db.sql                 # Canlı MySQL malzeme standartlaştırma, kategorilendirme ve eşleştirme testi
├── add_calories_db.sql                # Mevcut MySQL'e kalori sütunları ve ingredient_nutrition tablosu ekleme SQL'i
├── TECH_STACK_AND_ARCHITECTURE.md     # Teknoloji yığını, AI kütüphane seçenekleri ve Mermaid sistem mimarisi
├── DATA_SOURCES.md                    # Açık veri kaynakları listesi (tarif + kalori) ve JSON+CSV birleştirme dokümanı
├── AI_RECOMMENDER.md                  # AI öneri algoritması ve Backend FastAPI entegrasyon kılavuzu
├── DATA_QUALITY_AND_TEST_REPORT.md    # 1-4. Hafta Veri Kalitesi Değerlendirme ve Test Senaryoları Raporu
├── README.md                          # Kurulum ve kullanım kılavuzu
└── CONTEXT.md                         # AI asistan için proje hafıza dosyası
```
