# Uctaki Durum (Edge Case) Test Sonuclari

| ID | Senaryo | Girdi | Beklenen Sonuc | Durum |
|----|---------|-------|----------------|-------|
| E1 | Olmayan tarif ID ile ogun ekleme | recipe_id: 99999 | 404 Not Found | Basarili |
| E2 | Bos tarih parametresi ile gecmis sorgulama | date parametresi yok | Tum gecmis kayitlari doner | Basarili |
| E3 | Porsiyonun ondalikli girilmesi | servings: 1.5 | Kalori dogru carpilarak 2 ondaliga yuvarlanir | Basarili |
| E4 | Ayni tarifi tekrar favorileme | Mevcut recipe_id | Hata vermez, mukerrer kayit olusturmaz | Basarili |