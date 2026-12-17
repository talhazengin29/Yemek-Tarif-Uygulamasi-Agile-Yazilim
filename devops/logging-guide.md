# Loglama Rehberi

> Sahibi: DevOps Engineer · Hafta 6

## Amaç

Bir hata olduğunda "ne oldu, ne zaman, hangi istekte" sorusuna loglardan cevap verebilmek. Bunu yaparken kullanıcı verisini sızdırmamak.

## Seviyeler

| Seviye | Ne zaman | Örnek |
|---|---|---|
| `error` | İstek başarısız, beklenmeyen hata | DB bağlantısı koptu, yakalanmamış exception |
| `warn` | Beklenmeyen ama uygulama çalışıyor | Öneri servisi boş sonuç döndü, yavaş sorgu (>1 sn) |
| `info` | Önemli olaylar | Sunucu başladı, kullanıcı kayıt oldu (id ile), deploy |
| `debug` | Geliştirme ayrıntısı | Gelen istek gövdesi (maskeli), SQL süresi |

`LOG_LEVEL` ortam değişkeniyle ayarlanır: lokal/test `debug`, canlı `info`.

## Ne loglanır, ne loglanmaz

| ✅ Loglanır | ❌ Asla loglanmaz |
|---|---|
| Zaman, seviye, mesaj | Şifre (düz ya da hash) |
| HTTP metodu, yol, durum kodu, süre (ms) | JWT / token / `Authorization` başlığı |
| Kullanıcı **id**'si | E-posta, ad, boy/kilo, alerji (kişisel/sağlık verisi) |
| Hata mesajı ve stack (sadece sunucu logunda) | `.env` değerleri, DB bağlantı bilgisi |
| İstek kimliği (request id) | İstek gövdesinin tamamı (canlıda) |

## Biçim

Tek satır JSON (hosting panelinde aranabilir):

```json
{"time":"2026-12-17T10:15:02.123Z","level":"error","reqId":"a1b2c3","method":"POST","path":"/api/meals","status":500,"ms":84,"userId":42,"msg":"ER_NO_REFERENCED_ROW_2"}
```

## Backend'e önerilen uygulama

Bağımlılık eklemeden basit bir logger (`backend/src/config/logger.js`):

```js
const LEVELS = { error: 0, warn: 1, info: 2, debug: 3 };
const current = LEVELS[process.env.LOG_LEVEL] ?? LEVELS.info;

function log(level, msg, extra = {}) {
  if (LEVELS[level] > current) return;
  const line = JSON.stringify({ time: new Date().toISOString(), level, msg, ...extra });
  (level === 'error' ? console.error : console.log)(line);
}

module.exports = {
  error: (msg, extra) => log('error', msg, extra),
  warn: (msg, extra) => log('warn', msg, extra),
  info: (msg, extra) => log('info', msg, extra),
  debug: (msg, extra) => log('debug', msg, extra),
};
```

İstek logu ve merkezi hata yakalayıcı (`app.js`):

```js
const crypto = require('crypto');
const logger = require('./src/config/logger');

app.use((req, res, next) => {
  req.id = crypto.randomUUID().slice(0, 8);
  const start = Date.now();
  res.on('finish', () => {
    logger.info('request', {
      reqId: req.id, method: req.method, path: req.path,
      status: res.statusCode, ms: Date.now() - start, userId: req.user?.id,
    });
  });
  next();
});

// Tüm route'lardan SONRA
app.use((err, req, res, next) => {
  logger.error(err.message, { reqId: req.id, path: req.path, stack: err.stack });
  res.status(err.status || 500).json({
    success: false,
    message: process.env.NODE_ENV === 'production' ? 'Beklenmeyen bir hata oluştu' : err.message,
    reqId: req.id, // kullanıcı hata bildirirken bu kodu verir, logda aranır
  });
});

process.on('unhandledRejection', (e) => logger.error('unhandledRejection', { stack: e?.stack }));
```

## Loglar nerede?

| Ortam | Yer | Saklama |
|---|---|---|
| Lokal | Terminal / `docker compose logs -f backend` | — |
| Test | Render → `tarif-api-test` → Logs | Sağlayıcıya bağlı ⚠️ (ücretsiz planda kısa) |
| Canlı | Render → `tarif-api` → Logs | Sağlayıcıya bağlı ⚠️ |
| CI | GitHub Actions çalıştırma sayfası | 90 gün |

## Frontend hataları

Frontend'in `js/error-handler.js` dosyası kullanıcıya anlaşılır mesaj gösterir ve hatayı konsola yazar. Backend'den gelen `reqId` mesajda gösterilir ("Hata kodu: a1b2c3"). Böylece Tester hatayı bildirdiğinde DevOps ilgili logu bulabilir.

## Hata bulunca

1. Kullanıcıdan/Tester'dan `reqId` veya zaman al.
2. Hosting panelinde `reqId` ile ara.
3. Trello'ya hata kartı aç, log satırını ekle (**kişisel veriyi sil**).
