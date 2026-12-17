# Test Ortamı Sorunları

> Sahibi: DevOps Engineer · Hafta 4'ten itibaren sürekli güncellenir.
> Her ortam sorunu Trello'da **Blocked** etiketli kart olarak açılır ve buraya da yazılır.

| # | Tarih | Bildiren | Sorun | Etki | Trello | Çözüm | Kapanış |
|---|---|---|---|---|---|---|---|
| 1 | | | | | | | |

## Sık görülen sorunlar ve çözümleri

| Belirti | Olası sebep | Çözüm |
|---|---|---|
| İlk istek çok yavaş / zaman aşımı | Ücretsiz backend uyku modundan uyanıyor | 1 dk bekle; demo öncesi health adresini aç |
| `CORS` hatası | `CORS_ORIGIN` yanlış veya sonunda `/` var | Render'da değeri frontend adresiyle birebir aynı yap |
| `ER_ACCESS_DENIED_ERROR` | Yanlış DB şifresi / kullanıcı | Render ortam değişkenlerini kontrol et |
| `ER_NO_SUCH_TABLE` | Şema test DB'ye uygulanmadı | "Veritabanı Şeması Uygula" workflow'unu çalıştır |
| SSL / `HANDSHAKE` hatası | Bulut MySQL SSL istiyor | `DB_SSL=true`, backend bağlantısında `ssl` açık |
| Frontend eski API'ye gidiyor | `js/config.js` build'de yazılmadı | Static Site build komutu ve `API_BASE_URL` kontrol |
| Deploy başarısız | `npm ci` lock dosyası bulamadı | `package-lock.json` commit'lenmeli ya da `npm install` |
| Deploy başarısız (Python) | `ModuleNotFoundError` / uvicorn uygulamayı bulamıyor | Paket `requirements.txt`'e eklenmeli; Start Command'daki `app.main:app` yolu dosya yapısıyla eşleşmeli |
