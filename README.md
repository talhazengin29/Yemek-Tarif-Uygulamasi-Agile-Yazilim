# 🍲 Yapay Zeka Destekli Yemek Uygulaması - Veri Hattı (Data Pipeline) ve Veritabanı

Bu depo (repository), uygulamanın tarif ve malzeme veritabanı şemasını, temizlenmiş veri setini ve MySQL aktarım (ETL) scriptlerini içerir.

## 📊 Veri Seti Özeti
* **Toplam Tarif Sayısı:** 3.320 adet (Eksik/NaN verilerden arındırılmış ve standartlaştırılmış Türkçe tarifler)
* **Tekil Malzeme Sayısı:** 1.283 adet
* **Kategoriler:** Ana Yemek, Tatlı, Salata, Çorba, Kahvaltı, Atıştırmalık, İçecek, Turşu
* **Zorluk Seviyeleri:** Kolay, Orta, Zor

---

## 📁 Klasör Yapısı

```text
yemek-tarifi-projesi/
│
├── schema.sql                       # MySQL veritabanı ve tablo kurulum sorguları
├── README.md                        # Proje kurulum ve kullanım kılavuzu
├── data/
│   ├── recipes_groq_cleaned.json    # Ham veri seti
│   └── recipes_cleaned_final.json   # Temizlenmiş ve MySQL'e hazır nihai veri seti
└── scripts/
    ├── check_data.py                # Veri keşif ve eksik değer analizi scripti
    ├── clean_data.py                # Eksik verileri (NaN) doldurma ve standartlaştırma scripti
    └── import_to_mysql.py           # Verileri MySQL tablolarına aktaran Python scripti