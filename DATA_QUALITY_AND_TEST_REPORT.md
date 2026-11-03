# 📊 Veri Kalitesi Değerlendirme, Malzeme Standartlaştırma ve Test Senaryoları Raporu

**Hazırlayanlar:** Miraç Remzi Baykara & Oktay (Data Analyst Ekibi)  
**Kapsam:** 1. – 4. Hafta Sprint Çıktıları, Veri Kalitesi Analizi, Eşleştirme Doğrulaması ve Test Senaryoları

---

## 1. Veri Seti Genel Özeti ve Kalite Kontrolü (1. - 4. Hafta)

* **Toplam Tarif Sayısı:** `3.320` adet Türkçe tarif (`data/recipes_cleaned_final.json`).
* **Eksik (NaN) Kayıt Durumu:**
  * `yapilis_adimlari` boş olan tarif sayısı: **0**
  * `malzemeler` listesi boş olan tarif sayısı: **0**
  * 6 Ana Filtre Kriterinde (`kategori`, `porsiyon`, `hazirlik_suresi_dk`, `pisirme_suresi_dk`, `zorluk`, `pisirme_yontemi`) eksik (NaN) değer sayısı: **0** (Imputation ile varsayılan standart değerler atandı).
* **Tekil Malzeme Sayısı:**
  * Standartlaştırma Öncesi: `1.276` tekil malzeme
  * Standartlaştırma Sonrası: `1.223` tekil malzeme (Toplam **2.666** malzeme satırında yazım farkı/hatası düzeltildi).

---

## 2. Tespit Edilen Veri Kalitesi Sorunları ve Çözümleri (3. & 4. Hafta)

### A) Aynı Malzemenin Farklı Yazımlarından Kaynaklanan Eşleşme Kaybı (Vaka Analizi)
* **Tespit Edilen Sorun:** Kullanıcı elindeki malzemelere `['yumurta', 'domates', 'soğan', 'tereyağı', 'tuz']` (5 malzeme) girdiğinde, veritabanındaki **"Soğanlı Domatesli Yumurta"** (`recipe_id: 2799`) tarifi 5 malzeme yerine **4 malzeme** ile eşleşmekteydi.
* **Kök Neden:** Tarifteki soğan malzemesi `"soğan"` yerine `"kuru soğan"` olarak kaydedilmişti. Benzer şekilde veri setinde:
  * `"tereyağı"` (657 tarif) yanında `"tere yağı"` (386 tarif), `"tereayağı"` (54 tarif), `"tereyağ"` (15 tarif), `"tereğağı"` (12 tarif) bulunmaktaydı.
  * `"sarımsak"` (649 tarif) yanında `"sarimsak"` (49 tarif) ve `"sarıkmsak"` (37 tarif) yazım hataları mevcuttu.
  * `"soğan"` (698 tarif) yanında `"kuru soğan"` (146 tarif), `"orta boy soğan"` (15 tarif), `"küçük boy kuru soğan"` (3 tarif) gibi sıfatlı yazımlar bulunmaktaydı.
* **Uygulanan Çözüm:** `scripts/clean_data.py` ve `standardize_db.sql` içerisine **53 kurallı Eş Anlamlı ve Hatalı Yazım Sözlüğü (`INGREDIENT_SYNONYMS`)** eklendi. Standartlaştırma sonrası **"Soğanlı Domatesli Yumurta"** tarifi **5/5 malzeme** ile tam eşleşme sağladı.

### B) Malzeme Kategorilerinin Çıkarılması (1. & 3. Hafta)
Tüm tekil malzemeler `"Genel"` yerine 8 ana kategori altında sınıflandırıldı:
1. `Sebze & Meyve` (domates, soğan, sarımsak, biber, patates, havuç vb.)
2. `Süt Ürünleri` (süt, yoğurt, kaşar peyniri, beyaz peynir, tereyağı, krema vb.)
3. `Et & Şarküteri` (kıyma, kuşbaşı et, tavuk göğsü, sucuk, balık vb.)
4. `Baharat & Katkı` (tuz, karabiber, kırmızı pul biber, kekik, kimyon, kabartma tozu, vanilya vb.)
5. `Bakliyat & Tahıl` (un, pirinç, bulgur, mercimek, nohut, makarna, nişasta vb.)
6. `Yağ & Sos` (zeytinyağı, sıvı yağ, domates salçası, biber salçası, sirke, nar ekşisi vb.)
7. `Tatlı & Kuruyemiş` (toz şeker, kakao, çikolata, ceviz, fındık, fıstık vb.)
8. `Temel Gıda` (su, yumurta vb.)

---

## 3. Tarif Önerisi Eşleştirme Algoritması Değerlendirmesi (2., 3. & 4. Hafta)

* **Gözlem 1 (Sıralama Ölçütü):** Sadece `eslesme_yuzdesi DESC` (Eşleşme Yüzdesi) ile sıralama yapıldığında, toplam 3 malzemeli tarifler (`Sade Omlet`: 3/3 = %100) kullanıcının girdiği 5 malzemenin tamamını kullanan tariflerin (`Soğanlı Domatesli Yumurta`: 5/7 = %71.4) önüne geçmektedir.
* **Backend İçin Önerilen Sıralama Kuralı:**
  * Önce **`eslesen_malzeme_sayisi DESC`** (kullanıcının elindeki malzemelerden en çok sayıda kullanan tarif),
  * Eşitlik durumunda **`eslesme_yuzdesi DESC`** (eksik malzemesi en az olan tarif) sıralaması kullanılmalıdır.

---

## 4. Software Tester ve Backend İçin Örnek Veri Senaryoları (3. & 4. Hafta)

| Senaryo Kodu | Test Senaryosu | Girilen Malzemeler / Filtreler | Beklenen Sonuç |
| :--- | :--- | :--- | :--- |
| **TS-01** | **Tam ve Yüksek Eşleşme (Kahvaltı)** | `['yumurta', 'domates', 'soğan', 'tereyağı', 'tuz']` | *Soğanlı Domatesli Yumurta*, *Kaşar Peynirli Menemen*, *Sade Omlet* tarifleri en üstte listelenmeli (`eslesen_malzeme_sayisi >= 3`). |
| **TS-02** | **Farklı Yazım Toleransı Testi** | Kullanıcı `'kuru soğan'` veya `'tere yağı'` yerine standart `'soğan'` ve `'tereyağı'` seçtiğinde | Eskiden `'kuru soğan'` veya `'tere yağı'` içeren tarifler de eksiksiz eşleşmeli (2.666 satır standartlaştırıldı). |
| **TS-03** | **6 Kriterli Çoklu Filtreleme Testi** | `category = 'ana yemek'`, `difficulty = 'kolay'`, `cook_time_minutes <= 30` | 30 dakikadan kısa sürede pişen kolay ana yemekler listelenmeli, `NULL` (boş) alan dönmemeli. |
| **TS-04** | **Sonuç Bulunamama (Sıfır Eşleşme) Testi** | `['ejder meyvesi', 'trüf mantarı']` veya boş liste `[]` | Backend `200 OK` ile boş dizi `[]` veya uygun uyarı mesajı dönmeli, sistem çökmemeli (`500` hatası vermemeli). |
| **TS-05** | **Kullanıcı Favorileri Tekillik Testi** | Aynı `user_id` ve `recipe_id` ikilisinin `user_favorites` tablosuna 2. kez eklenmesi | `unique_user_recipe` kısıtlaması (`UNIQUE KEY`) devreye girmeli ve mükerrer kayıt engellenmeli. |

---

## 5. Gelecek Sprint İçin Veri İyileştirme Önerileri (4. Hafta)

1. **Temel Ev Malzemelerini (Tuz, Su, Sıvı Yağ) Varsayılan Kabul Etme:** Kullanıcının her seferinde `tuz`, `su`, `sıvı yağ` girmesine gerek kalmadan bu 3 malzemenin evde var kabul edildiği opsiyonel bir filtre modu eklenebilir.
2. **Besin Değerleri ve Kalori Alanı:** İlerleyen sürümlerde tariflere `calories_kcal` ve alerjen etiketleri (`gluten`, `laktoz`) eklenebilir.
3. **Bulanık Arama (Fuzzy Matching):** Kullanıcı serbest metin olarak malzeme yazarsa Backend veya Frontend otomatik tamamlama (Autocomplete) ile `ingredients` tablosundaki standart `1.223` malzemeden seçim yaptırmalıdır.
