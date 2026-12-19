# Final Veri Raporu (8. Hafta — Data Analyst 1)

8 haftalık Agile/Scrum geliştirme süreci boyunca **AI Destekli Akıllı Yemek Uygulaması** için yürütülen tüm veri toplama, temizleme, standartlaştırma, kalori hesaplama, etiketleme ve veritabanı hazırlık çalışmalarının kapanış raporudur.

---

## 1. Nihai Veri Seti Özeti (`data/final-dataset/`)
| Metrik | Nihai Değer |
| :--- | :---: |
| **Toplam Temiz Tarif** | **3.320** (`0` tekrarlı ad, `0` boş malzeme/adım) |
| **Standart Tekil Malzeme** | **1.223** (`2.666` farklı/hatalı yazım 53 kuralla düzeltildi) |
| **Malzeme Kategorisi** | **8** (`Sebze & Meyve`, `Süt Ürünleri`, `Et & Şarküteri`, `Baharat & Katkı`, `Bakliyat & Tahıl`, `Yağ & Sos`, `Tatlı & Kuruyemiş`, `Temel Gıda`) |
| **Kalori Referans Kapsamı** | **%94.0** (`178` temel malzeme — `28.032 / 29.816` satır) |
| **Medyan Porsiyon Kalorisi** | **359 kcal** |
| **Beslenme Türü Etiketleri** | `1.935` vejetaryen, `762` etli, `590` vegan, `33` pesketaryen |
| **Alerjen Grupları** | `8` grup (`sut`, `gluten`, `yumurta`, `kuruyemis`, `susam`, `deniz_urunu`, `soya`, `hardal`) |
| **MySQL Şema Yapısı** | **8 tablo + 1 VIEW** (`database/create_tables.sql`, `user_preferences.sql`, `meal_records.sql`) |

## 2. Arşivlenen Nihai Dosyalar (`data/final-dataset/`)
* `recipes-final.csv`, `ingredients-final.csv`, `calories-final.csv`, `recommendation-tags.csv`, `allergen-list.csv`, `nutrition_reference.csv`.

## 3. Genel Done Şartı Onayı
Tarif, malzeme, kalori, alerjen ve beslenme türü verileri temizlenmiş, standartlaştırılmış, kaynakları belgelenmiş (`docs/data-source-final-list.md`), sınırlılıkları yazılmış (`docs/data-limitations.md`) ve canlı uygulamada kullanılmaya hazır hâle getirilmiştir.
