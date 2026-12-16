# Veri Kalitesi ve Doğruluk Raporu (6. Hafta — Data Analyst 1)

Bu rapor, 5. haftada aktarıma hazırlanan `data/final/` veri setlerinin (`recipes-final.csv`, `ingredients-final.csv`, `calories-final.csv`) ve canlı MySQL tablolarının 6. hafta kapsamındaki kalite denetim sonuçlarını özetler.

---

## 1. Denetim Sonuçları Özeti (3.320 Tarif)
| Kontrol Başlığı | Sonuç | Durum |
| :--- | :--- | :---: |
| **Toplam Tarif Sayısı** | `3.320` kayıt (eksik satır yok) | ✅ Geçti |
| **Tekrarlı Tarif Adı Kontrolü** | **`0` tekrarlı kayıt** (tüm tarif adları benzersiz) | ✅ Geçti |
| **Eksik (NaN) Temel Alan Kontrolü** | `0` eksik ad, kategori, zorluk, süre, malzeme veya yapılış adımı | ✅ Geçti |
| **Tekil Malzeme Tutarlılığı** | `1.223` standart malzeme (`2.666` farklı/hatalı yazım birleştirildi) | ✅ Geçti |
| **Kalori Referans Kapsamı** | **%94.0** (`28.032 / 29.816` malzeme satırı birebir referanstan) | ✅ Geçti |
| **Porsiyon Format Tutarlılığı** | `3.252` tarif `"4 Kişilik"`, `68` tarif sayısal (`1.0`–`15.0`) | 🟡 İzlemede |
| **Kalori Uç Değerleri (`<20` veya `>1500 kcal`)** | `76` tarif (`22` adet `<20 kcal`, `54` adet `>1500 kcal`) | 🟡 İşaretlendi (`is_outlier=True`) |

---

## 2. Tespit Edilen Hatalar ve Düzeltmeler
Tüm düzeltme kayıtları `data/data-correction-log.xlsx` dosyasında izlenmektedir:
1. **Malzeme Yazım Tutarsızlıkları (Çözüldü):** `kuru soğan`, `tere yağı`, `tereayağı`, `sarimsak`, `sıvıyağ` gibi 53 kural kapsamında 2.666 satır düzeltildi.
2. **Et/Vejetaryen Etiket İstisnaları (Çözüldü):** `kuzu kulağı` ve `köftelik bulgur` içeren tariflerin yanlışlıkla `etli` etiketlenmesi `scripts/labeling.py` içindeki `MEAT_EXCEPTIONS` ile giderildi.
3. **CSV BOM Uyumluluğu (Çözüldü):** Notebook analiz scriptlerinde `utf-8-sig` kullanılarak ilk sütun okuma hatası giderildi.
4. **Kullanıcıya Gösterim İşaretlemesi:** `calories-final.csv` içindeki `76` uç değer tarifi `is_outlier=True` ile işaretlendi; özellikle tepsi tatlıları için porsiyon düzeltmesi 7. hafta iyileştirmesine alındı.
