# Malzeme İsimlendirme ve Standartlaştırma Kuralları (2. Hafta — Data Analyst 1)

Tarif eşleştirmesinde yazım farklarından kaynaklanan kayıpları önlemek için belirlenen standart kurallar aşağıdadır (kod karşılığı: `scripts/clean_data.py` ve `standardize_db.sql`).

## 1. Temel Yazım Kuralları
1. **Küçük harf ve boşluk temizliği:** Tüm malzeme isimleri `.strip().lower()` ile normalize edilir.
2. **Boyut ve hazırlık sıfatlarının atılması:** `"orta boy soğan"`, `"küçük boy kuru soğan"` → **`soğan`**; `"rendelenmiş kaşar peyniri"` → **`kaşar peyniri`**; `"haşlanmış nohut"` → **`nohut`**.
3. **Sıcaklık/durum sıfatlarının birleştirilmesi:** `"ılık su"`, `"sıcak su"`, `"soğuk su"` → **`su`**; `"ılık süt"`, `"soğuk süt"` → **`süt`**.
4. **Yazım hatalarının düzeltilmesi:** `"tere yağı"`, `"tereayağı"`, `"tereyağ"`, `"tereğağı"` → **`tereyağı`**; `"sarimsak"`, `"sarıkmsak"` → **`sarımsak`**; `"sıvıyağ"` → **`sıvı yağ`**.
5. **Türkçe – Yabancı/Alternatif İsim Eşleştirmesi:** `"nescafe"` (hazır kahve), `"nutella"` (kakaolu fındık kreması), `"petibör / pötibör bisküvi"` → **`petibör bisküvi`**, `"instant kuru maya / kuru maya"` → **`instant kuru maya`**.

## 2. Uygulanan Standartlaştırma Özeti (53 Kural)
| Ham / Farklı Yazım Örnekleri | Standart Malzeme Adı | Etkilenen Satır |
| :--- | :--- | :---: |
| `tere yağı`, `tereayağı`, `tereyağ`, `tereğağı` | `tereyağı` | 480+ |
| `kuru soğan`, `orta boy soğan`, `küçük boy soğan` | `soğan` | 171 |
| `sıcak su`, `ılık su`, `soğuk su`, `içme suyu` | `su` | 399 |
| `sıvıyağ` | `sıvı yağ` | 279 |
| `rendelenmiş kaşar peynir`, `kaşar peynir` | `kaşar peyniri` | 279 |
| `sarimsak`, `sarıkmsak` | `sarımsak` | 86 |
| `pul biber`, `pulbiber`, `kırmızı pulbiber` | `kırmızı pul biber` | 71 |
| **Toplam (53 Kural)** | **1.276 → 1.223 Tekil Malzeme** | **2.666 satır** |

## 3. 8 Ana Malzeme Kategorisi
Her standart malzeme `get_ingredient_category()` fonksiyonuyla şu 8 kategoriden birine atanır:
`Sebze & Meyve`, `Süt Ürünleri`, `Et & Şarküteri`, `Baharat & Katkı`, `Bakliyat & Tahıl`, `Yağ & Sos`, `Tatlı & Kuruyemiş`, `Temel Gıda`.
