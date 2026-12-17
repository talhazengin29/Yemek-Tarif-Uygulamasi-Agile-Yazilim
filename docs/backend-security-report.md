# Backend Guvenlik Raporu

## 1. Yetkilendirme Kontrolleri
- Kullanici profil, tercih, favori ve ogun gecmisi endpoint'leri yalnizca giris yapmis kullaniciya aciktir.
- Her servis katmaninda `requestUserId === targetUserId` kontrolu yapilir; uyusmazlikta HTTP 403 Forbidden dondurulur.

## 2. Girdi Dogrulama ve Veri Koruma
- Tum SQL sorgulari parametreli (`?` placeholder) olarak yazilmistir; SQL Injection riski engellenmistir.
- Yas, boy, kilo, kalori hedefi ve porsiyon sayisi icin sinir deger kontrolleri uygulanmaktadir.
- Hassas bilgiler (.env, veritabani sifresi) kaynak kodda tutulmamaktadir.