# Kalori Hesaplama Doğrulama Raporu (4. Hafta — Data Analyst 1 & 2)

Bu rapor, 3.320 tarif için üretilen kalori sonuçlarının (`data/processed/calorie-data.csv`) istatistiksel doğrulamasını, kategori dağılımını, uç değer analizini ve örnek porsiyon testlerini içerir.

## 1. Genel Doğrulama Metrikleri
* **Toplam Hesaplanan Tarif:** `3.320`
* **Referans Tablosu Malzeme Sayısı:** `178`
* **Doğrudan Referans Kapsama Oranı:** **`%94.0`** (`28.032 / 29.816` malzeme satırı)
* **Porsiyon Başı Medyan Kalori:** **`359 kcal`**
* **Uç Değer Sayısı (`<20` veya `>1500 kcal/porsiyon`):** `76` tarif (`%2.3` — detay: `data/calorie_outliers.csv`)

## 2. Kategori Bazında Ortalama Porsiyon Kalorisi
| Kategori | Tarif Sayısı | Ortalama Porsiyon Kalorisi | Değerlendirme |
| :--- | :---: | :---: | :--- |
| **Ana Yemek** | 1.256 | **541 kcal** | Türk mutfağı ana yemek ortalamasıyla uyumlu |
| **Tatlı** | 832 | **760 kcal** | Şerbetli/hamurlu tatlıların ağırlığıyla tutarlı |
| **Salata** | 337 | **240 kcal** | Düşük kalorili aralıkta |
| **Çorba** | 293 | **268 kcal** | Beklenen çorba aralığında (`200–320 kcal`) |
| **Kahvaltı** | 285 | **431 kcal** | Yumurtalı/peynirli kahvaltılıklarla tutarlı |
| **Atıştırmalık** | 264 | **435 kcal** | Börek/poğaça ağırlıklı ortalama |
| **İçecek** | 36 | **213 kcal** | Meyveli/sütlü içecek ortalaması |
| **Turşu** | 17 | **244 kcal** | Kavanoz bazlı porsiyonlamadan kaynaklı üst sınır |

## 3. Örnek Porsiyon Ölçekleme Doğrulaması
`data/calorie-validation-cases.csv` ve `data/calorie-test-cases.xlsx` içinde 10 referans tarif için `0.5x`, `1x` ve `2x` porsiyon çarpanları test edilmiş; tüm senaryoların doğrusal porsiyon ölçeklemesini hatasız sağladığı `notebooks/calorie-analysis.ipynb` içinde doğrulanmıştır.

## 4. Uç Değer (Outlier) Kök Nedenleri
`data/calorie_outliers.csv` içindeki 76 tarifin ana nedenleri:
1. **Varsayılan `4 Kişilik` Porsiyon Varsayımı:** Aslında 12–16 dilimlik tepsi tatlılarının (`baklava`, `pasta`, `kurabiye`) ham veride porsiyonu boş olduğu için 4'e bölünmesi.
2. **İçecek / Turşu Tarifleri:** Sadece su/baharat içeren tariflerin `<20 kcal` çıkması.
*Öneri:* Gelecek sprintte tatlı kategorisinde porsiyonu boş olan tepsi tarifleri için varsayılan porsiyon `8–10 Kişilik` olarak güncellenebilir.
