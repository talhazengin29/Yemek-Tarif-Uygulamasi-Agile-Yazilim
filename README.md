# 🍲 Yapay Zeka Destekli Yemek Uygulaması - Veri Hattı (Data Pipeline) ve Veritabanı

Bu depo (repository), uygulamanın tarif ve malzeme veritabanı şemasını, temizlenmiş veri setini, MySQL aktarım (ETL) scriptlerini ve veri kalitesi / test raporlarını içerir.

## 📊 Veri Seti Özeti
* **Toplam Tarif Sayısı:** 3.320 adet (Eksik/NaN verilerden arındırılmış ve standartlaştırılmış Türkçe tarifler)
* **Tekil Malzeme Sayısı:** 1.223 adet (2.666 farklı/hatalı malzeme yazımı standartlaştırıldı ve 8 ana malzeme kategorisine ayrıldı)
* **Tarif Kategorileri:** Ana Yemek, Tatlı, Salata, Çorba, Kahvaltı, Atıştırmalık, İçecek, Turşu
* **Malzeme Kategorileri:** Sebze & Meyve, Süt Ürünleri, Et & Şarküteri, Baharat & Katkı, Bakliyat & Tahıl, Yağ & Sos, Tatlı & Kuruyemiş, Temel Gıda
* **Zorluk Seviyeleri:** Kolay, Orta, Zor

---

## 📁 Klasör Yapısı

```text
yemek-tarifi-projesi/
│
├── schema.sql                         # MySQL veritabanı ve 5 tablo kurulum sorguları (recipes, ingredients, recipe_ingredients, users, user_favorites)
├── standardize_db.sql                 # Canlı MySQL veritabanında malzeme standartlaştırma, kategorilendirme ve eşleştirme testi sorguları
├── DATA_QUALITY_AND_TEST_REPORT.md    # 1-4. Hafta Veri Kalitesi Değerlendirme ve Test Senaryoları Raporu
├── README.md                          # Proje kurulum ve kullanım kılavuzu
├── CONTEXT.md                         # AI asistan için proje hafıza dosyası
├── data/
│   ├── recipes_groq_cleaned.json      # Ham veri seti
│   └── recipes_cleaned_final.json     # Temizlenmiş, standartlaştırılmış ve MySQL'e hazır nihai veri seti
└── scripts/
    ├── check_data.py                  # Veri keşif ve eksik değer analizi scripti
    ├── clean_data.py                  # Eksik verileri (NaN) doldurma, malzeme standartlaştırma ve kategorilendirme scripti
    └── import_to_mysql.py             # Verileri MySQL tablolarına aktaran Python ETL scripti
```
