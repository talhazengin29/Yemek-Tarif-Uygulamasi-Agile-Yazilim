# Kalori Hesaplama Yöntemi Dokümanı (4. Hafta — Data Analyst 1)

Bu doküman, `scripts/nutrition.py` ve `scripts/add_calories.py` ile 3.320 tarifin toplam ve porsiyon başı kalori/makro değerlerinin nasıl hesaplandığını açıklar.

## 1. Hesaplama Formülü
Her tarifteki her malzeme satırı için:
$$\text{Malzeme Kalorisi (kcal)} = \frac{\text{Tahmini Gram (g)} \times \text{kcal\_per\_100g}}{100}$$
$$\text{Porsiyon Başı Kalori} = \text{round}\!\left(\frac{\sum \text{Malzeme Kalorisi}}{\text{Porsiyon Sayısı}}\right)$$

Aynı formül protein, karbonhidrat ve yağ (`g`) değerleri için de uygulanır ve 1 ondalık basamağa yuvarlanır.

## 2. Ölçü Birimlerinin Grama Dönüşüm Kuralları
1. **Ağırlık Birimleri:** `gr`, `g`, `gram` = `1 g`; `kg`, `kilo` = `1000 g`.
2. **Hacim Birimleri (Yoğunluk Çarpanlı):** `su bardağı = 200 ml`, `çay bardağı = 100 ml`, `yemek kaşığı = 15 ml`, `tatlı kaşığı = 10 ml`, `çay kaşığı = 5 ml`, `litre = 1000 ml`. Gram karşılığı `ml × density_g_per_ml` ile hesaplanır (örn. `1 su bardağı un = 200 × 0.55 = 110 g`, `1 su bardağı süt = 200 × 1.03 = 206 g`).
3. **Adet & Boyut Birimleri:** `piece_g` tablosu kullanılır (`1 yumurta = 50 g`, `1 soğan = 110 g`, `1 domates = 120 g`, `1 patates = 150 g`). `küçük boy × 0.7`, `orta boy × 1.0`, `büyük boy × 1.4` katsayısı uygulanır.
4. **Paket & Sabit Birimler:** `package_g` (örn. `1 paket krema = 200 g`, `1 paket kabartma tozu = 10 g`) veya sabit birimler (`diş = 5 g`, `tutam = 3 g`, `demet = 50 g`).
5. **Miktar Yazılmamış Satırlar ("Yeteri kadar"):** Malzemenin `default_g` varsayılan gramajı kullanılır (`az miktar` yazıyorsa yarısı alınır).

## 3. Referans Kapsamı ve Fallback Kuralı
* 178 temel malzeme için USDA FoodData Central ve TürKomp bazlı `data/nutrition_reference.csv` kullanılır (**%94.0** doğrudan eşleşme).
* Referansta bulunmayan nadir malzemelerde 8 kategori ortalaması (`Sebze & Meyve: 35`, `Et & Şarküteri: 220`, `Süt Ürünleri: 250`, `Bakliyat & Tahıl: 350`, `Yağ & Sos: 400`, `Tatlı & Kuruyemiş: 450 kcal/100g`) uygulanır.
