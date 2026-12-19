# Eksik Veri Analizi ve Çözüm Raporu (3. Hafta — Data Analyst 1)

`scripts/check_data.py` ile yapılan keşifsel veri analizi (EDA) sonucunda ham veri setindeki eksik alanlar ve uygulanan çözüm stratejileri aşağıda belgelenmiştir.

## 1. Tarif Ana Alanları Eksik Veri Durumu
| Sütun | Ham Verideki Durum | Uygulanan Çözüm | Nihai Eksik Sayısı |
| :--- | :--- | :--- | :---: |
| `tarif_adi` | Eksik yok | Doğrudan korundu | **0** |
| `kategori` | Eksik yok | 8 standart kategoride doğrulandı | **0** |
| `zorluk` | Eksik yok | `kolay`, `orta`, `zor` | **0** |
| `porsiyon` | Büyük bölümünde boş | Varsayılan `"4 Kişilik"` atandı | **0** |
| `hazirlik_suresi_dk` | Kısmen boş (NaN) | Medyan/standart `15` dk atandı | **0** |
| `pisirme_suresi_dk` | Kısmen boş (NaN) | Medyan/standart `25` dk atandı | **0** |
| `malzemeler` | 0 boş liste | Tüm 3.320 tarifte dolu | **0** |
| `yapilis_adimlari` | 0 boş liste | Tüm 3.320 tarifte dolu | **0** |

## 2. Malzeme Miktarı ve Kalori Referansı Eksiklerinin Yönetimi
* **Birim / Miktar Boş Olan Satırlar:** 29.816 malzeme satırının 5.288'inde (çoğunlukla `tuz`, `karabiber`, `pul biber`, `kekik`, `kimyon` gibi "yeteri kadar" kullanılan baharatlarda) miktar boş bırakılmıştır. Kalori motoru (`scripts/nutrition.py`) bu satırlarda malzemenin `default_g` (ör. tuz `1 g`, karabiber `0.5 g`) varsayılan gramajını kullanır.
* **Kalori Referansında Olmayan Nadir Malzemeler (%6.0):** 29.816 satırın **28.032'si (%94.0)** `data/nutrition_reference.csv` içindeki 178 temel malzemeden birebir hesaplanmıştır. Kalan **1.784 satır (%6.0)** için malzemenin ait olduğu 8 kategoriden birinin ortalama kcal/100g değeri (`CATEGORY_FALLBACK_KCAL`) kullanılmış ve her tarif için `kalori_kapsama_orani` kaydedilmiştir.
