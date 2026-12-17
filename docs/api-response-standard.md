# Standart API Yanit Formati

Tum backend endpoint'leri asagidaki JSON yapisini kullanacaktir.

## Basarili Yanit (200 / 201)
{
  "success": true,
  "message": "Islem basariyla tamamlandi.",
  "data": {}
}

## Hatali Yanit (400 / 401 / 403 / 404 / 500)
{
  "success": false,
  "message": "Kullanici dostu hata mesaji.",
  "error": "Detayli teknik hata kodu veya aciklamasi"
}

## HTTP Durum Kodlari
- 200 OK: Basarili getirme, guncelleme veya silme
- 201 Created: Yeni kayit olusturuldu
- 400 Bad Request: Eksik veya hatali veri girisi
- 401 Unauthorized: Giris yapilmamis / gecersiz oturum
- 403 Forbidden: Yetkisiz erisim
- 404 Not Found: Kayit bulunamadi
- 500 Internal Server Error: Sunucu hatasi