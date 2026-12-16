# Nihai Veri Kaynakları Listesi (8. Hafta — Data Analyst 1)

Projenin 8 haftalık sürecinde aktif olarak kullanılan ve nihai veri arşivine (`data/final-dataset/`) temel oluşturan kesinleşmiş kaynak listesi:

| Kaynak ID | Kaynak Adı | Kullanım Amacı | Format | Kayıt / Kapsam | Lisans / Not |
| :---: | :--- | :--- | :---: | :---: | :--- |
| **DS-01** | Groq ile Yapılandırılmış Türkçe Tarif Seti (`data/recipes_groq_cleaned.json`) | Ana tarif, malzeme, adım ve 6 filtre kaynağı | JSON | 3.320 tarif | Eğitim/akademik proje kullanımı |
| **DS-02** | USDA FoodData Central | Temel gıda 100g kalori ve makro besin değerleri | CSV | 178 malzeme (`nutrition_reference.csv`) | Kamuya açık (Public Domain) |
| **DS-03** | TürKomp (Ulusal Gıda Kompozisyon Veri Tabanı) | Yerel Türk mutfağı malzemeleri besin referansı | CSV | DS-02 içinde birleştirildi | Kamuya açık ulusal kaynak |

> **Not:** `Kaggle Turkish Recipes` ikincil referans olarak incelenmiş ancak düzensiz miktar metinleri nedeniyle üretim verisine dahil edilmemiştir. `Open Food Facts API` ise gelecek sürümler için Product Backlog'a aktarılmıştır.
