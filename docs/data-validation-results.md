# Veri Doğrulama Sonuçları (6. Hafta — Data Analyst 1)

Bu doküman, örnekleme (sampling), ilişkisel bütünlük ve Tester ekibiyle ortak yürütülen veri doğrulama kontrollerinin sonuçlarını içerir.

---

## 1. Örnekleme ve İlişki Doğrulaması
* **Tarif ↔ Malzeme İlişkisi:** `recipe_ingredients` köprü tablosunda `29.816` ilişki satırı doğrulanmış, yetim (`orphan`) kayıt sayısı **`0`** olarak tespit edilmiştir.
* **Malzeme ↔ Besin Referansı İlişkisi:** `ingredients` tablosundaki en sık kullanılan `178` temel malzemenin tamamı `ingredient_nutrition` tablosuyla birebir eşleşmiştir.
* **Porsiyon Kalori Ölçekleme Testi:** 10 referans tarifte (`data/calorie-validation-cases.csv`) `0.5x`, `1x` ve `2x` porsiyon hesaplamaları `notebooks/calorie-analysis.ipynb` içinde otomatik `assert` kontrolleriyle **%100 geçmiştir**.

## 2. Otomatik Öneri ve Filtre Doğrulama Sonuçları (`scripts/test_recommender.py`)
| Test ID | Doğrulanan Özellik | Sonuç |
| :---: | :--- | :---: |
| **TS-01** | Temel kahvaltı malzemeleriyle tam eşleşme (`Soğanlı Domatesli Yumurta` 5/5) | ✅ PASS |
| **TS-02** | Eş anlamlı / yazım hatası toleransı (`kuru soğan`, `tere yağı`) | ✅ PASS |
| **TS-03** | Çoklu filtre (`ana yemek` + `kolay` + `<= 30 dk`) | ✅ PASS |
| **TS-04** | Maksimum kalori filtresi (`<= 350 kcal/porsiyon`) | ✅ PASS |
| **TS-05** | Eşleşmeyen egzotik malzeme (sıfır sonuç güvenliği) | ✅ PASS |
| **TS-06** | Boş malzeme listesi (`[]`) güvenliği | ✅ PASS |
| **TS-07** | Alerjen eleme (`sut` ve `gluten` hariç) | ✅ PASS |
| **TS-08** | Vegan beslenme tercihi filtresi | ✅ PASS |
| **TS-09** | AI sohbet asistanı bağlam (`build_ai_context`) üretimi | ✅ PASS |

**Genel Sonuç:** `9/9` otomatik test başarıyla geçti.
