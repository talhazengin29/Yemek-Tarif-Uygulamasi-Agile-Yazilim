# Entegrasyon Test Sonuclari

| ID | Akis | Test Edilen Servisler | Beklenen Sonuc | Durum |
|----|------|----------------------|----------------|-------|
| I1 | Tercih -> Oneri | preferenceService + recommendationService | Kullanicinin alerjileri ve diyetine uygun tarifler doner | Basarili |
| I2 | Tarif -> Ogun Kaydi | recipes + mealHistoryService | Porsiyona gore kalori otomatik hesaplanir ve kaydedilir | Basarili |
| I3 | Favori Ekleme/Silme | recipes + favoriteService | Favori eklenir, listelenir ve sorunsuz silinir | Basarili |
| I4 | Yetkisiz Erisim | auth + profile/mealHistory | Baska kullanicinin verisi 403 ile engellenir | Basarili |