# 📚 Açık Veri Kaynakları, Format Seçimi ve Ön İşleme Planı

Bu doküman, **AI Destekli Akıllı Yemek Uygulaması** için araştırılan açık tarif ve besin/kalori veri kaynaklarını, seçilen veri formatlarını ve çoklu format birleştirme (JSON + CSV) sürecini belgeler.

---

## 1. İncelenen Açık Veri Kaynakları Listesi

### A) Tarif Veri Kaynakları
| Kaynak | Dil | Format | Değerlendirme ve Seçim Durumu |
| :--- | :--- | :--- | :--- |
| **Groq ile Yapılandırılmış Türkçe Tarif Veri Seti (`recipes_groq_cleaned.json`)** | Türkçe | JSON | **✅ Seçildi (Ana Kaynak):** 3.320 adet düzenli, 6 ana filtre kriterini (kategori, porsiyon, hazırlık/pişirme süresi, zorluk, pişirme yöntemi) ve yapılandırılmış malzeme/adım listelerini barındırdığı için tek temiz ana kaynak olarak seçildi. |
| Kaggle – Turkish Recipes Datasets | Türkçe | CSV / JSON | İncelendi; eksik malzeme miktarı ve düzensiz metin formatı nedeniyle ikincil referans olarak tutuldu. |
| RecipeNLG / Food.com (Kaggle) | İngilizce | CSV | İncelendi; Türkçe çeviri ve yerel Türk mutfağı uyumu maliyeti nedeniyle ilk sürümde tercih edilmedi. |

### B) Kalori ve Besin Değeri (Makro) Veri Kaynakları
| Kaynak | Kapsam | Format | Değerlendirme ve Seçim Durumu |
| :--- | :--- | :--- | :--- |
| **USDA FoodData Central & TürKomp (Ulusal Gıda Kompozisyon Veri Tabanı) Referansı (`data/nutrition_reference.csv`)** | 178 temel Türk mutfağı malzemesi (100g bazlı kcal, protein, karbonhidrat, yağ, yoğunluk, adet/paket gramajı) | CSV | **✅ Seçildi (Kalori Kaynağı):** Tariflerdeki 29.816 malzeme satırının **%94.0'ını** doğrudan kapsar; kalan %6'lık nadir malzemeler için 8 kategorili ortalama kalori (fallback) uygulanır. |
| Open Food Facts API | Paketli ürünler | JSON / API | Gelecek sürümlerde barkod/paketli ürün desteği için aday kaynak. |

---

## 2. Veri Formatı Seçimi ve Farklı Formatların Birleştirilmesi

Proje genelinde iki farklı formattaki kaynak veri birleştirilerek tek bir standart çıktı üretilmiştir:

1. **Tarif Verisi (`JSON`):** İç içe (nested) yapılar olan `malzemeler` listesi ve `yapilis_adimlari` dizisi için en uygun format olarak **JSON** seçilmiştir.
2. **Besin/Kalori Referans Verisi (`CSV`):** Tablosal (100g başına kalori, protein, karbonhidrat, yağ, yoğunluk) verilerin kolay düzenlenebilmesi için **CSV** (`data/nutrition_reference.csv`) formatı seçilmiştir.
3. **Birleştirme (JSON + CSV → Zenginleştirilmiş JSON & MySQL):**
   * `scripts/clean_data.py` ham JSON'daki eksik (NaN) verileri doldurur ve 53 kurallı sözlükle 2.666 malzeme yazımını standartlaştırır.
   * `scripts/add_calories.py` (`scripts/nutrition.py` motorunu kullanarak) temizlenmiş **JSON** tarif dosyasını **CSV** kalori tablosuyla birleştirir; her malzemenin miktar + birimini grama çevirip porsiyon başı kalori ve makro değerlerini hesaplar (`data/recipes_with_calories.json`).
   * `scripts/import_to_mysql.py` birleştirilmiş nihai veriyi 6 tablolu ilişkisel **MySQL** veritabanına aktarır.

---

## 3. Örnek Veri Dosyası ve Çıktılar

* **Örnek Veri Dosyası:** `data/sample_recipes.json` (Backend ve Frontend geliştiricilerinin hızlı prototipleme yapabilmesi için tüm kategorilerden seçilmiş 20 adet kalorili örnek tarif).
* **Nihai Veri Seti:** `data/recipes_with_calories.json` (3.320 tarif, 0 NaN, standartlaştırılmış malzemeler + kalori ve makro değerleri).
* **Uç Değer Kontrol Listesi:** `data/calorie_outliers.csv` (Porsiyon başı `<20 kcal` veya `>1500 kcal` çıkan 76 tarifin denetim raporu).
