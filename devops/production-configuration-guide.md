# Canlı Ortam Yapılandırma Rehberi

> Sahibi: DevOps Engineer · Hafta 7

## Bileşenler

| Bileşen | Servis | Ad | Kaynak |
|---|---|---|---|
| Backend | Render Web Service | `tarif-api` | `main` / `backend/` |
| Frontend | Render Static Site | `tarif-web` | `main` / `frontend/` |
| Veritabanı | Bulut MySQL 8 | `recipe_app_prod` | — |

## 1. Veritabanı

Admin hesabıyla (SSL) bağlan:

```sql
CREATE DATABASE IF NOT EXISTS recipe_app_prod CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Uygulamanın kullandığı hesap: sadece veri okuma/yazma
CREATE USER IF NOT EXISTS 'tarif_prod_app'@'%' IDENTIFIED BY '<güçlü-şifre-1>';
GRANT SELECT, INSERT, UPDATE, DELETE ON recipe_app_prod.* TO 'tarif_prod_app'@'%';

-- Şema kurulumu ve yedek için (sadece GitHub Actions kullanır)
CREATE USER IF NOT EXISTS 'tarif_prod_migrator'@'%' IDENTIFIED BY '<güçlü-şifre-2>';
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, INDEX, REFERENCES, LOCK TABLES, SHOW VIEW, TRIGGER
  ON recipe_app_prod.* TO 'tarif_prod_migrator'@'%';

FLUSH PRIVILEGES;
```

Şifre üretmek için: `node -e "console.log(require('crypto').randomBytes(24).toString('base64url'))"`

## 2. GitHub

**Settings → Environments → New environment → `production`**
- Required reviewers: DevOps + Backend Dev 1 (canlı şema/yedek workflow'u onaysız çalışmaz)
- Deployment branches: sadece `main`

**Secrets (Actions):**

| Secret | Değer |
|---|---|
| `PROD_DB_HOST` / `PROD_DB_PORT` | Bulut MySQL adresi / portu |
| `PROD_DB_USER` | `tarif_prod_migrator` |
| `PROD_DB_PASSWORD` | migrator şifresi |
| `PROD_DB_NAME` | `recipe_app_prod` |

## 3. Backend (Render → New → Web Service)

| Ayar | Değer |
|---|---|
| Name | `tarif-api` |
| Branch | `main` |
| Root Directory | `backend` |
| Runtime | Node **veya** Python 3 (backend diline göre) |
| Build Command | Node: `npm ci --omit=dev` · Python: `pip install -r requirements.txt` |
| Start Command | Node: `npm start` · Python: `uvicorn app.main:app --host 0.0.0.0 --port $PORT` |
| Health Check Path | `/api/health` |
| Auto-Deploy | Yes (`main` yalnızca onaylı sürüm PR'ıyla değişir) |

**Environment:**

| Değişken | Değer |
|---|---|
| `NODE_ENV` | `production` |
| `LOG_LEVEL` | `info` |
| `DB_HOST`, `DB_PORT` | Bulut MySQL |
| `DB_NAME` | `recipe_app_prod` |
| `DB_USER` | `tarif_prod_app` |
| `DB_PASSWORD` | app şifresi |
| `DB_SSL` | `true` |
| `JWT_SECRET` | yeni üretilmiş, testten **farklı** |
| `JWT_EXPIRES_IN` | `1d` |
| `CORS_ORIGIN` | `https://<tarif-web adresi>` (sonunda `/` yok) |

## 4. Frontend (Render → New → Static Site)

| Ayar | Değer |
|---|---|
| Name | `tarif-web` |
| Branch | `main` |
| Root Directory | `frontend` |
| Build Command | `echo "window.APP_CONFIG = { API_BASE_URL: '$API_BASE_URL' };" > js/config.js` |
| Publish Directory | `.` |
| Env | `API_BASE_URL=https://<tarif-api adresi>/api` |

## 5. Şema ve başlangıç verisi

1. Actions → **Veritabanı Şeması Uygula** → `production` → onay → çalıştır.
2. Tarif/malzeme verisi: Data Analyst'in `ai-data/final/*.csv` dosyaları, Backend'in import scriptiyle **sadece bir kez** yüklenir. Sayılar `devops/initial-production-backup-report.md`'ye yazılır.
3. `seed-*.sql` (test verisi) canlıda **çalıştırılmaz**; `schema-order.txt`'de yer almaz.

## 6. Doğrulama

- [ ] `https://<tarif-api>/api/health` → `{"status":"ok","db":"ok"}`
- [ ] Frontend açılıyor, istekler canlı API'ye gidiyor (DevTools → Network)
- [ ] CORS hatası yok
- [ ] Render loglarında `error` yok
