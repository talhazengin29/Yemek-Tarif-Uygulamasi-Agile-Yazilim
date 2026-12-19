# Öneri Sistemi Örnek Kullanıcı Senaryoları (1. Hafta — Data Analyst 2)

Aşağıdaki kullanıcı senaryoları, hem öneri motorunun (`scripts/recommender.py`) hem de Backend/Tester testlerinin (`data/recommendation-test-cases.csv`) temelini oluşturur.

| Senaryo | Kullanıcı Profili | Girdi (Malzeme + Tercihler) | Beklenen Sistem Davranışı |
| :--- | :--- | :--- | :--- |
| **US-01** | Sabah elindekiyle kahvaltı yapmak isteyen | `['yumurta', 'domates', 'soğan', 'tereyağı', 'tuz']` | *Soğanlı Domatesli Yumurta* (5/5) ve *Menemen* en üstte önerilir. |
| **US-02** | Hatalı/farklı yazımla malzeme giren | `['kuru soğan', 'tere yağı', 'yumurta', 'domates', 'tuz']` | Girdi otomatik standartlaştırılır (`soğan`, `tereyağı`); US-01 ile birebir aynı sonuç döner. |
| **US-03** | Akşam hızlı ve kolay yemek arayan | `['domates', 'soğan', 'zeytinyağı', 'sarımsak']`, `ana yemek`, `kolay`, `<=30 dk` | Yalnızca 30 dk ve altında pişen kolay ana yemekler listelenir. |
| **US-04** | Diyet yapan (kalori kısıtlı) | `['domates', 'salatalık', 'limon suyu', 'zeytinyağı']`, `max_calories = 350` | Porsiyonu `<= 350 kcal` olan salata/hafif tarifler döner. |
| **US-05** | Süt ve gluten alerjisi olan | `['domates', 'patates', 'soğan', 'zeytinyağı']`, `excluded_allergens = ['sut', 'gluten']` | Süt veya gluten içeren tek bir tarif bile sonuçta yer almaz. |
| **US-06** | Vegan kullanıcı | `['domates', 'biber', 'soğan', 'zeytinyağı', 'sarımsak']`, `diet_type = 'vegan'` | Yalnızca `beslenme_turu = vegan` tarifler döndürülür. |
| **US-07** | Egzotik/eşleşmeyen malzeme giren | `['ejder meyvesi', 'trüf mantarı']` | Sistem hata vermez (`[]`), `docs/no-result-scenarios.md` yedek akışı devreye girer. |
