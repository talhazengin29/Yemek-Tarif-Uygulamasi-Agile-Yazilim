# 🍲 Yapay Zeka Destekli Yemek Uygulaması - Veri Hattı (Data Pipeline), Kalori Motoru ve AI Öneri Sistemi

Bu depo (repository), uygulamanın 6 tablolu ilişkisel veritabanı şemasını, temizlenmiş ve kalori/makro değerleriyle zenginleştirilmiş veri setini, MySQL aktarım (ETL) scriptlerini, ilk sürüm AI tarif öneri motorunu ve teknik dokümantasyonları içerir.

## 📊 Veri Seti ve Kalori Özeti
* **Toplam Tarif Sayısı:** 3.320 adet (0 NaN, standartlaştırılmış Türkçe tarifler)
* **Tekil Malzeme Sayısı:** 1.223 adet (2.666 farklı/hatalı yazım düzeltildi, 8 ana malzeme kategorisine ayrıldı)
* **Kalori & Makro Kapsamı:** 178 temel malzeme besin referansıyla (`nutrition_reference.csv`) 29.816 malzeme satırının **%94.0'ı** birebir hesaplandı (porsiyon başı medyan: **359 kcal**)
* **Tarif Kategorileri:** Ana Yemek, Tatlı, Salata, Çorba, Kahvaltı, Atıştırmalık, İçecek, Turşu
* **Zorluk Seviyeleri:** Kolay, Orta, Zor

---

## 📁 Klasör Yapısı

```text
yemek-tarifi-projesi/
│
├── schema.sql                         # 6 tablolu 3NF MySQL şeması (recipes, ingredients, ingredient_nutrition, recipe_ingredients, users, user_favorites)
├── standardize_db.sql                 # Canlı MySQL veritabanında malzeme standartlaştırma, kategorilendirme ve eşleştirme testi sorguları
├── add_calories_db.sql                # Mevcut MySQL tablolarına kalori/makro sütunları ve ingredient_nutrition tablosu ekleme sorguları
├── TECH_STACK_AND_ARCHITECTURE.md     # Teknoloji yığını, AI kütüphane seçenekleri ve sistem mimarisi diyagramı
├── DATA_SOURCES.md                    # Açık veri kaynakları listesi (tarif + kalori), format seçimi ve JSON+CSV birleştirme planı
├── AI_RECOMMENDER.md                  # AI tarif öneri algoritması ve Backend FastAPI entegrasyon dokümantasyonu
├── DATA_QUALITY_AND_TEST_REPORT.md    # 1-4. Hafta Veri Kalitesi Değerlendirme ve Test Senaryoları Raporu
├── README.md                          # Proje kurulum ve kullanım kılavuzu
├── CONTEXT.md                         # AI asistan için proje hafıza dosyası
├── data/
│   ├── recipes_groq_cleaned.json      # Ham veri seti
│   ├── recipes_cleaned_final.json     # Temizlenmiş ve standartlaştırılmış veri seti
│   ├── nutrition_reference.csv        # 178 temel malzeme için 100g bazlı kalori/makro referans tablosu
│   ├── recipes_with_calories.json     # Kalori ve makro besin değerleri eklenmiş nihai veri seti (3.320 tarif)
│   ├── calorie_outliers.csv           # Kalori uç değer (<20 veya >1500 kcal) kontrol raporu
│   ├── sample_recipes.json            # 8 kategorinin tamamından 20 adet örnek tarif dosyası
│   └── recommender_test_cases.json    # Öneri algoritması otomatik test verileri (TS-01 - TS-06)
└── scripts/
    ├── check_data.py                  # Veri keşif ve eksik değer analizi scripti
    ├── clean_data.py                  # Eksik verileri (NaN) doldurma, malzeme standartlaştırma ve kategorilendirme scripti
    ├── nutrition.py                   # Birim -> gram dönüşümü ve kalori/makro hesaplama modülü
    ├── add_calories.py                # JSON tarif verisiyle CSV kalori referansını birleştiren script
    ├── import_to_mysql.py             # Nihai veriyi (kalori dahil) 6 tablolu MySQL veritabanına aktaran ETL scripti
    ├── recommender.py                 # IDF ağırlıklı tarif öneri algoritması ve AI sohbet bağlamı (RAG context) üreticisi
    └── test_recommender.py            # Öneri algoritması otomatik test çalıştırıcısı (7/7 PASS)
```

---

## 🚀 Hızlı Çalıştırma
```bash
# 1. Kalori ve besin değerlerini hesapla
python scripts/add_calories.py

# 2. Öneri algoritmasını ve test senaryolarını çalıştır (7/7 PASS)
python scripts/test_recommender.py
```
