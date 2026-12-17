# Ortam Değişkenleri

> Sahibi: DevOps Engineer · Hafta 2

## Kurallar

1. Gizli bilgi (şifre, token, bağlantı bilgisi) **koda yazılmaz**, `process.env.X` ile okunur.
2. Gerçek değerler `.env` dosyasında durur. `.env` **commit edilmez**.
3. Repoda yalnızca `.env.example` vardır: tüm değişkenlerin adı ve örnek (sahte) değeri.
4. Yeni bir değişken ekleyen kişi aynı PR'da `.env.example`'ı ve bu dokümanı günceller.
5. Test ve canlı ortamın değerleri hosting panelinde ve GitHub Secrets'ta tutulur, kimseyle mesajla paylaşılmaz.
6. Test ve canlı ortam **farklı** şifre ve `JWT_SECRET` kullanır.

## Backend değişkenleri

| Değişken | Zorunlu | Örnek (lokal) | Açıklama |
|---|---|---|---|
| `BACKEND_RUNTIME` | Sadece lokal Docker | `node` | `node` veya `python`. `docker compose --profile full` hangi Dockerfile'ı kullanacağını buradan seçer |
| `APP_MODULE` | Sadece Python | `app.main:app` | uvicorn'a verilen `modül:nesne`. CI'da farklıysa GitHub **Variables** → `APP_MODULE` |
| `NODE_ENV` | Evet | `development` | `development` / `test` / `production`. Python backend de ortam adını bu değişkenden okur (ad korunmuştur) |
| `PORT` | Evet | `3000` | API'nin dinlediği port. Hosting genelde kendisi verir |
| `LOG_LEVEL` | Hayır | `debug` | `error` / `warn` / `info` / `debug`. Canlıda `info` |
| `CORS_ORIGIN` | Evet | `http://localhost:8080` | Frontend adresi. Canlıda `*` **kullanılmaz** |
| `DB_HOST` | Evet | `127.0.0.1` | MySQL sunucusu |
| `DB_PORT` | Evet | `3306` | MySQL portu |
| `DB_NAME` | Evet | `recipe_app_db` | Veritabanı adı (`recipe_app_db` / `recipe_app_test` / `recipe_app_prod`) |
| `DB_USER` | Evet | `tarif_app` | Uygulama kullanıcısı. **root kullanılmaz** |
| `DB_PASSWORD` | Evet | — | Uygulama kullanıcısının şifresi |
| `DB_SSL` | Hayır | `false` | Bulut MySQL SSL istiyorsa `true` |
| `JWT_SECRET` | Evet | — | Token imzalama anahtarı, en az 32 karakter rastgele |
| `JWT_EXPIRES_IN` | Hayır | `1d` | Token geçerlilik süresi |
| `MYSQL_ROOT_PASSWORD` | Sadece lokal | — | Docker MySQL root şifresi; backend kullanmaz |

Backend'de okuma örneği — **Node** (`backend/src/config/db.js`):

```js
require('dotenv').config({ path: require('path').resolve(__dirname, '../../../.env') });

const dbConfig = {
  host: process.env.DB_HOST,
  port: Number(process.env.DB_PORT || 3306),
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_NAME,
};
```

Başlangıçta eksik değişken kontrolü önerilir:

```js
const required = ['DB_HOST', 'DB_USER', 'DB_PASSWORD', 'DB_NAME', 'JWT_SECRET'];
const missing = required.filter((k) => !process.env[k]);
if (missing.length) {
  console.error(`Eksik ortam değişkeni: ${missing.join(', ')}`);
  process.exit(1);
}
```

Backend'de okuma örneği — **Python** (`backend/app/config.py`, `python-dotenv` ile):

```python
import os
from dotenv import load_dotenv

load_dotenv()  # lokalde .env'yi okur; test/canlıda değerler hosting panelinden gelir

DB_CONFIG = {
    "host": os.getenv("DB_HOST"),
    "port": int(os.getenv("DB_PORT", "3306")),
    "user": os.getenv("DB_USER"),
    "password": os.getenv("DB_PASSWORD"),
    "database": os.getenv("DB_NAME"),
}

missing = [k for k in ("DB_HOST", "DB_USER", "DB_PASSWORD", "DB_NAME", "JWT_SECRET") if not os.getenv(k)]
if missing:
    raise SystemExit(f"Eksik ortam değişkeni: {', '.join(missing)}")
```

## Ortamlara göre değerler

| Değişken | Lokal | Test | Canlı |
|---|---|---|---|
| `NODE_ENV` | `development` | `test` | `production` |
| `DB_NAME` | `recipe_app_db` | `recipe_app_test` | `recipe_app_prod` |
| `LOG_LEVEL` | `debug` | `debug` | `info` |
| `CORS_ORIGIN` | `http://localhost:8080` | test frontend adresi | canlı frontend adresi |
| Değerlerin yeri | `.env` | Hosting paneli + GitHub Secrets | Hosting paneli + GitHub Secrets |

## Frontend API adresi

Frontend'de gizli bilgi **yoktur**; sadece API adresi ortama göre değişir. Önerilen yöntem tek bir config dosyası:

`frontend/js/config.js` (repoda lokal değerle durur):

```js
window.APP_CONFIG = {
  API_BASE_URL: 'http://localhost:3000/api',
};
```

`api-service.js` adresi buradan okur: `const BASE = window.APP_CONFIG.API_BASE_URL;`

Test ve canlı ortamda hosting'in **build komutu** bu dosyayı ortamın adresiyle yeniden yazar (bkz. [test-environment-guide.md](test-environment-guide.md)):

```bash
echo "window.APP_CONFIG = { API_BASE_URL: '$API_BASE_URL' };" > js/config.js
```

## GitHub Secrets (Settings → Secrets and variables → Actions)

| Secret | Kullanan | Açıklama |
|---|---|---|
| `TEST_DB_HOST`, `TEST_DB_PORT`, `TEST_DB_USER`, `TEST_DB_PASSWORD`, `TEST_DB_NAME` | `db-backup.yml` | Test veritabanı yedeği |
| `PROD_DB_HOST`, `PROD_DB_PORT`, `PROD_DB_USER`, `PROD_DB_PASSWORD`, `PROD_DB_NAME` | `db-backup.yml` | Canlı veritabanı yedeği (Hafta 7'den itibaren) |
| `BACKUP_PASSPHRASE` | `db-backup.yml` | Yedek dosyalarını şifreleme parolası |
