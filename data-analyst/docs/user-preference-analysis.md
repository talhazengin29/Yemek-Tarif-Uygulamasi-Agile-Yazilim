# Kullanıcı Tercihleri ve Segment Analizi (1. Hafta — Data Analyst 2)

Uygulamanın hedef kullanıcı kitlelerinin beslenme, zaman, bütçe/malzeme ve kalori tercihleri 3.320 tariflik veri setimizle eşleştirilerek analiz edilmiştir.

## 1. Hedef Kullanıcı Profilleri ve Veri Seti Karşılığı
| Kullanıcı Profili | Temel Tercih / Kısıt | Veri Setindeki Uygun Tarif Sayısı (3.320 İçinden) |
| :--- | :--- | :---: |
| **Öğrenci / Hızlı Yemek Arayan** | `zorluk = kolay`, `toplam_sure <= 30 dk` | Yeterli kapsama (`difficulty-levels.csv`) |
| **Vejetaryen Kullanıcı** | Et ve balık içermez (`vejetaryen_uygun = True`) | **2.525 tarif** (`1.935` vejetaryen + `590` vegan) |
| **Vegan Kullanıcı** | Hiçbir hayvansal ürün içermez (`vegan_uygun = True`) | **590 tarif** (`%17.8`) |
| **Glutensiz Beslenen** | Gluten içermez (`glutensiz = True`) | **1.353 tarif** (`%40.8`) |
| **Süt / Laktoz Hassasiyeti** | Süt ürünü içermez (`sut = False`) | **1.074 tarif** (`%32.3`) |
| **Diyet / Düşük Kalorili** | `< 300 kcal/porsiyon` (`kalori_araligi = dusuk`) | Salata (`240 kcal`) ve Çorba (`268 kcal`) ağırlıklı geniş havuz |

## 2. Önceliklendirme Kuralı
* **Alerji ve istenmeyen malzeme** sağlık riski taşıdığı için her zaman **1. öncelikli sert filtre** olarak uygulanır.
* **Kalori hedefi** ve **beslenme türü** kullanıcı hedefini koruyan sert filtrelerdir.
* **Malzeme eşleşmesi ve süre/zorluk** sıralama puanını belirler.
