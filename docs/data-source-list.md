# Veri Kaynakları Listesi (1. Hafta — Data Analyst 1)

Bu doküman, AI Destekli Akıllı Yemek Uygulaması için incelenen ve seçilen açık tarif ve kalori/besin değeri veri kaynaklarını listeler. Kaynak kayıt defteri ayrıca `data/raw-data-source-log.xlsx` dosyasında tutulmaktadır.

## 1. İncelenen ve Seçilen Kaynaklar

| Kaynak ID | Kaynak Adı | Tür | Format | Kayıt Sayısı | Dil | Durum | Kullanım Koşulu & Notlar |
| :--- | :--- | :--- | :--- | :---: | :---: | :--- | :--- |
| **DS-01** | Groq Yapılandırılmış Türkçe Tarif Seti (`data/recipes_groq_cleaned.json`) | Tarif | JSON | 3.320 | TR | **Seçildi (Ana Kaynak)** | Eğitim/akademik kullanım; 6 filtre kriteri ve yapılandırılmış malzeme/adım dizileri içerir. |
| **DS-02** | USDA FoodData Central & TürKomp Besin Referansı (`data/nutrition_reference.csv`) | Kalori & Makro | CSV | 178 malzeme | TR | **Seçildi (Kalori Kaynağı)** | Kamuya açık besin değerleri; 29.816 malzeme satırının **%94.0'ını** doğrudan kapsar. |
| **DS-03** | Kaggle Turkish Recipes | Tarif | CSV | ~1.500 | TR | İkincil Referans | Serbest metin malzeme miktarları nedeniyle ana kaynak olarak seçilmedi. |
| **DS-04** | Open Food Facts API | Paketli Ürün | JSON / API | Geniş | Çoklu | Gelecek Sprint | Paketli ürün barkod ve besin etiketi desteği için aday. |

## 2. Veri Formatı Karşılaştırması ve Seçimi
* **JSON (`recipes_groq_cleaned.json`, `recipes_with_calories.json`):** İç içe `malzemeler` listesi ve `yapilis_adimlari` dizisi için kayıpsız yapı sunar.
* **CSV (`data/raw/recipes-raw.csv`, `data/processed/recipes-cleaned.csv`, `data/processed/calorie-data.csv`):** Pandas, Excel ve tablosal analiz araçlarıyla hızlı doğrulama ve paylaşım için üretilmiştir.
* **MySQL (`database/create_tables.sql`):** Uygulama canlı ortamında 6 tablolu 3NF ilişkisel depolama için kullanılır.
