# Kalori Veri Kaynağı ve Güvenilirlik Dokümanı (5. Hafta)

Bu doküman, uygulamada kullanılan kalori ve besin değeri (protein, karbonhidrat, yağ) verilerinin kaynaklarını, ölçü birimlerini, hesaplama güvenilirliğini ve bilinen sınırlamalarını açıklar.

---

## 1. Kullanılan Veri Kaynakları
1. **USDA FoodData Central (ABD Tarım Bakanlığı Ulusal Besin Veri Tabanı):**
   * Temel gıda maddelerinin (un, şeker, yağlar, sebzeler, et, süt ürünleri, bakliyat, kuruyemiş) 100 gram başına standart enerji (`kcal`) ve makro (`protein_g`, `carb_g`, `fat_g`) değerleri için ana referans olarak kullanılmıştır.
2. **TürKomp (Ulusal Gıda Kompozisyon Veri Tabanı):**
   * Türk mutfağına özgü malzemeler (yufka, bulgur, pekmez, tahin, beyaz peynir, kaşar peyniri, sucuk, tarhana, domates/biber salçası) için yerel besin değerleri referans alınmıştır.
3. **Proje Referans Tablosu (`data/nutrition_reference.csv` & `ingredient_nutrition` tablosu):**
   * Yukarıdaki iki açık kaynaktan derlenen **178 temel Türk mutfağı malzemesi** tek bir standart CSV ve MySQL referans tablosunda birleştirilmiştir.

---

## 2. Veri Ölçü Birimleri ve Dönüşüm Standartları
* **Enerji Birimi:** Kilokalori (`kcal`), en yakın tam sayıya yuvarlanır.
* **Makro Besin Birimleri:** Gram (`g`), 1 ondalık basamağa yuvarlanır (`protein_g`, `carbs_g`, `fat_g`).
* **Ağırlık Dönüşümleri:** `1 kg / kilo = 1000 g`, `1 gr / gram = 1 g`.
* **Hacim → Gram Dönüşümleri (Malzeme Yoğunluğu Çarpanlı):**
  * `1 su bardağı = 200 ml`, `1 çay bardağı = 100 ml`, `1 yemek kaşığı = 15 ml`, `1 tatlı kaşığı = 10 ml`, `1 çay kaşığı = 5 ml`, `1 litre = 1000 ml`.
  * Hacim değerleri malzemenin yoğunluğu (`density_g_per_ml`) ile çarpılarak grama çevrilir (ör. `1 su bardağı un = 110 g`, `1 su bardağı süt = 206 g`, `1 yemek kaşığı zeytinyağı ≈ 13.7 g`).
* **Adet / Paket / Sabit Birimler:**
  * Ortalama ağırlıklar (`1 yumurta = 50 g`, `1 soğan = 110 g`, `1 domates = 120 g`, `1 patates = 150 g`, `1 diş sarımsak = 5 g`, `1 tutam = 3 g`, `1 paket krema = 200 g`) kullanılır.

---

## 3. Veri Güvenilirliği ve Sınırlamalar

### Güvenilirlik Metrikleri
* 3.320 tarifteki **29.816 malzeme satırının %94.0'ı (`28.032` satır)** doğrudan 178 malzemelik referans tablosundan hesaplanmıştır.
* Kategori bazlı ortalamalar (Salata `240 kcal`, Çorba `268 kcal`, Kahvaltı `431 kcal`, Ana Yemek `541 kcal`, Tatlı `760 kcal`, genel medyan `359 kcal`) gerçek Türk mutfağı değerleriyle tutarlıdır.

### Bilinen Sınırlamalar (Kullanıcıya Açıkça Belirtilmelidir)
1. **Yaklaşık Değer İlkesi:** Hesaplanan kaloriler laboratuvar ölçümü değil, standart ev ölçüleri üzerinden yapılan **tahmini değerlerdir**; tıbbi/klinik diyet reçetesi yerine geçmez.
2. **Pişirme Sırasındaki Yağ Emilimi ve Su Kaybı:** Kızartma veya şerbetli tatlılarda tencerede kalan yağ/şerbet miktarı malzeme listesinin tamamı tüketilmiş varsayılarak hesaplandığından üst sınır verebilir.
3. **Varsayılan Porsiyon Varsayımı:** Ham veride porsiyon bilgisi bulunmayan tariflerde varsayılan `4 Kişilik` kabul edilmiştir; büyük tepsi tatlılarında bu durum uç değer (`>1500 kcal`, `76` tarif `is_outlier = True`) oluşturabilir.
4. **Nadir Malzemeler (%6.0):** Referans tablosunda yer almayan nadir malzemeler ait oldukları kategorinin ortalama kcal/100g değeriyle tahmin edilir.
