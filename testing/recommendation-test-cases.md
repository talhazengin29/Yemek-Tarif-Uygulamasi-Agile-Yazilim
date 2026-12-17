# Oneri Sistemi Test Senaryolari

| ID | Senaryo | Girdi | Beklenen Sonuc | Durum |
|----|---------|-------|----------------|-------|
| R1 | Alerjen filtreleme | allergy: sut | Sut iceren tarifler listelenmez | Basarili |
| R2 | Kalori araligi | max_calories: 500 | 500 kcal ustu tarifler elenir | Basarili |
| R3 | Beslenme turu | diet_type: vegan | Sadece vegan tarifler doner | Basarili |
| R4 | Sonucsuz istek | Cok kisitlayici filtre | 200 OK ve bos dizi + aciklayici mesaj | Basarili |