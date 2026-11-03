# PROJE VE GELİŞTİRİCİ HAFIZA DOSYASI (CONTEXT.md)

Bu dosya, yapay zeka asistanının (Antigravity / AI Agent) projeyi, mevcut ilerlemeyi, veritabanı mimarisini ve geliştiricinin çalışma stilini sıfır kayıpla anlaması için oluşturulmuş merkezi hafıza belgesidir.

---

## 1. Geliştirici Profili ve İletişim Tercihleri
* **Geliştirici:** Miraç Remzi Baykara (Yazılım Geliştirme öğrencisi).
* **Projedeki Rolü:** Veri Analisti (Data Analyst) & Veritabanı/ETL Geliştiricisi (Oktay ile birlikte).
* **Çalışma ve Öğrenme Stili:** 
  * Pratik ve kod odaklıdır. Uzun teorik anlatımlar yerine doğrudan uygulanabilir, adım adım (1, 2, 3 şeklinde), net ve somut çözümler ister.
  * Samimi, doğal, ekip arkadaşı/kanka havasında ama teknik olarak eksiksiz bir iletişim dilini tercih eder.
* **Kullandığı Araçlar:** VS Code, DBeaver, MySQL, Python (Pandas, JSON, mysql-connector), Git/GitHub, Trello.

---

## 2. Proje Özeti: AI Destekli Akıllı Yemek Uygulaması
* **Proje Vizyonu:** Kullanıcının elindeki malzemeleri girerek hazırlayabileceği yemekleri bulmasını, 6 ana kritere göre tarif filtrelemesini ve seçtiği tarif hakkında yapay zeka (AI) sohbet asistanına soru sorabilmesini sağlayan web/mobil tabanlı uygulama.
* **Yönetim Metodolojisi:** Agile / Scrum (Trello üzerinden Sprint bazlı takip).
* **GitHub Repo:** `https://github.com/talhazengin29/Yemek-Tarif-Uygulamasi-Agile-Yazilim`
* **Ekip Yapısı:**
  * **Veri Analisti (Data Analyst):** Miraç Remzi Baykara & Oktay
  * **Product Owner / Analiz:** Sude Bal
  * **Backend Developers:** Faruk Efe Uzun, Kemal Can Bozkurt
  * **Business Analyst & UI/UX:** Ayşegül Akman

---

## 3. Klasör ve Dosya Mimarisi (`yemek-tarifi-projesi`)
```text
yemek-tarifi-projesi/
├── data/
│   ├── recipes_groq_cleaned.json      # Ham veri seti (3.320 Türkçe tarif - NaN değerler içerir)
│   └── recipes_cleaned_final.json     # Temizlenmiş ve standartlaştırılmış nihai veri seti (0 NaN, 1.223 tekil malzeme, 8 malzeme kategorisi)
├── scripts/
│   ├── check_data.py                  # Veri keşfi (EDA), kategori dağılımı ve NaN analizi scripti
│   ├── clean_data.py                  # Eksik verileri doldurma (Imputation), malzeme standartlaştırma ve kategorilendirme scripti
│   └── import_to_mysql.py             # JSON verisini MySQL ilişkisel tablolarına aktaran ETL scripti
├── schema.sql                         # 3NF ilişkisel MySQL veritabanı ve 5 tablo oluşturma sorguları (recipes, ingredients, recipe_ingredients, users, user_favorites)
├── standardize_db.sql                 # Canlı MySQL veritabanında malzeme standartlaştırma, kategorilendirme ve eşleştirme testi sorguları
├── DATA_QUALITY_AND_TEST_REPORT.md    # 1-4. Hafta Veri Kalitesi Değerlendirme, Eşleştirme Doğrulaması ve Test Senaryoları Raporu
├── README.md                          # Ekip ve Backend için adım adım veritabanı kurulum kılavuzu
└── CONTEXT.md                         # AI asistan için proje hafıza dosyası
```
