# Sonuç Bulunamama (Sıfır Sonuç) Senaryoları ve Yedek Kurallar (3. Hafta — Data Analyst 2)

Kullanıcının girdiği malzeme ve filtre kombinasyonu 3.320 tarif arasında 0 sonuç döndürdüğünde uygulamanın boş ekran veya hata vermemesi için uygulanacak kademeli yedek (fallback) kuralları aşağıdadır.

## 1. Sıfır Sonuç Oluşturan Başlıca Durumlar
1. **Boş Malzeme Girişi (`[]`):** Kullanıcı hiç malzeme seçmeden arama yapar.
2. **Veri Setinde Olmayan Nadir/Egzotik Malzemeler:** Örn. `['ejder meyvesi', 'trüf mantarı']`.
3. **Aşırı Dar Çoklu Filtreler:** Örn. `vegan` + `glutensiz` + `max_calories = 100` + `max_cook_time = 10` aynı anda seçildiğinde.

## 2. Kademeli Yedek (Fallback) Politikası
| Kademe | Gevşetilen Kural | Asla Gevşetilmeyen Kurallar | Kullanıcıya Gösterilecek Mesaj |
| :---: | :--- | :--- | :--- |
| **1. Kademe** | `min_match` değeri 1'e düşürülür | Alerjenler, istenmeyen malzemeler, beslenme türü | *"Tüm malzemelerinizle tam eşleşen tarif bulunamadı; elinizdeki malzemelerden bazılarını kullanan öneriler:"* |
| **2. Kademe** | `max_calories` ±100 kcal ve `max_cook_time` +15 dk esnetilir | **Alerjenler ve beslenme türü ASLA gevşetilmez!** | *"Belirttiğiniz süre/kalori aralığına en yakın güvenli alternatifler:"* |
| **3. Kademe** | Malzeme koşulu kaldırılıp sadece kullanıcının profiline (diyet + alerjen) uygun popüler/hızlı tarifler önerilir | **Alerjenler ve beslenme türü ASLA gevşetilmez!** | *"Bu malzemelerle eşleşen tarif bulamadık; profilinize uygun popüler tariflere göz atabilirsiniz."* |

> **Güvenlik İlkesi:** `excluded_allergens` ve `diet_type` (alerji ve beslenme kısıtı) hiçbir yedek kademesinde kapatılmaz.
