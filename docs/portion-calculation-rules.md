# Porsiyon ve Yuvarlama Kuralları Dokümanı (4. Hafta — Data Analyst 2)

Frontend ve Backend kalori servislerinin Data Analyst çıktılarıyla (`data/processed/calorie-data.csv`) birebir aynı sonucu üretmesi için belirlenen standart porsiyon ve yuvarlama kurallarıdır.

## 1. Porsiyon Ayrıştırma (Parsing)
* Metin halindeki porsiyon alanından (`"4 Kişilik"`, `"6.0"`) ilk pozitif sayı regex (`\d+(\.\d+)?`) ile çekilir.
* Porsiyon değeri boş, `0` veya sayısal değilse varsayılan **`4`** kabul edilir.

## 2. Porsiyon Değişiminde Ölçekleme Formülü
Kullanıcı arayüzde porsiyon sayısını `P_secilen` olarak değiştirdiğinde (örn. `0.5`, `1`, `2`, `3` porsiyon):
$$\text{Gösterilecek Kalori} = \text{round}\!\left(\text{porsiyon\_basi\_kalori\_kcal} \times P_{\text{secilen}}\right)$$
$$\text{Gösterilecek Makro (g)} = \text{round}\!\left(\text{porsiyon\_basi\_makro\_g} \times P_{\text{secilen}},\ 1\right)$$

## 3. Yuvarlama ve Birim Standartları
* **Kalori (`kcal`):** Her zaman en yakın **tam sayıya** yuvarlanır (`int`, örn. `359 kcal`).
* **Makro Besinler (`protein_g`, `carbs_g`, `fat_g`) ve `tahmini_gram`:** **1 ondalık basamağa** yuvarlanır (örn. `14.2 g`).
* **Kapsama Oranı (`kalori_kapsama_orani`):** Yüzde cinsinden **1 ondalık** (örn. `%94.0`).
* **Sınır Kontrolleri:** `P_secilen <= 0` veya `P_secilen > 50` gibi geçersiz porsiyon girişleri Backend tarafından `400 Bad Request` ile reddedilir.
