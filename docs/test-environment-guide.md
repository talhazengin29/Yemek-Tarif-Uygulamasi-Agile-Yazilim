# Test Ortamı Rehberi

> Sahibi: DevOps Engineer · Hafta 4

## Amaç

Test ortamı, `develop` dalındaki kodun internette çalışan bir kopyasıdır. Tester, Stakeholder ve Data Analyst'ler lokal kurulum yapmadan uygulamayı buradan dener. Test veritabanı geliştirme ve canlı veritabanından **tamamen ayrıdır**.

## Mimari

```
GitHub (develop) ──otomatik deploy──▶ Test Backend (Node/Python)  ──▶ Test MySQL (recipe_app_test)
                 └─otomatik deploy──▶ Test Frontend (statik)  ──API isteği──▶ Test Backend
```

## Önerilen servisler

> ⚠️ Ücretsiz katman koşulları değişebilir; hesap açarken güncel limitleri kontrol et. Alternatifler: Railway, Clever Cloud, Netlify, Vercel.

| Bileşen | Servis | Plan |
|---|---|---|
| Backend | Render → Web Service | Free (15 dk kullanılmazsa uyur, ilk istek ~1 dk sürebilir) |
| Frontend | Render → Static Site | Free |
| MySQL | Aiven → MySQL | Free |

## Kurulum adımları (DevOps)

### 1. Veritabanı

1. Aiven'da MySQL servisi oluştur. Bölge: Avrupa'ya yakın bir bölge.
2. Servis bilgilerinden **host, port, admin kullanıcı, şifre** al; bağlantı **SSL zorunlu**dur.
3. Workbench ile admin olarak bağlan (SSL: *Require*) ve çalıştır:

```sql
CREATE DATABASE IF NOT EXISTS recipe_app_test CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'tarif_test_app'@'%' IDENTIFIED BY '<güçlü-şifre>';
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, INDEX, REFERENCES, DROP
  ON recipe_app_test.* TO 'tarif_test_app'@'%';
FLUSH PRIVILEGES;
```

4. GitHub → Settings → Secrets and variables → Actions → `TEST_DB_HOST`, `TEST_DB_PORT`, `TEST_DB_USER`, `TEST_DB_PASSWORD`, `TEST_DB_NAME` ekle.
5. Şemayı kur: Actions → **Veritabanı Şeması Uygula** → `test` → Run.

### 2. Backend

Render → New → Web Service → GitHub reposunu bağla:

| Ayar | Değer |
|---|---|
| Name | `tarif-api-test` |
| Branch | `develop` |
| Root Directory | `backend` |
| Runtime | Node **veya** Python 3 (backend diline göre) |
| Build Command | Node: `npm ci` (lock dosyası yoksa `npm install`) · Python: `pip install -r requirements.txt` |
| Start Command | Node: `npm start` · Python: `uvicorn app.main:app --host 0.0.0.0 --port $PORT` |
| Health Check Path | `/api/health` |
| Auto-Deploy | Yes |

Environment Variables: `NODE_ENV=test`, (Python ise ayrıca `PYTHON_VERSION=3.12`), `DB_HOST`, `DB_PORT`, `DB_NAME=recipe_app_test`, `DB_USER=tarif_test_app`, `DB_PASSWORD`, `DB_SSL=true`, `JWT_SECRET` (lokal ile **farklı**), `CORS_ORIGIN=<test frontend adresi>`, `LOG_LEVEL=debug`.

### 3. Frontend

Render → New → Static Site:

| Ayar | Değer |
|---|---|
| Name | `tarif-web-test` |
| Branch | `develop` |
| Root Directory | `frontend` |
| Build Command | `echo "window.APP_CONFIG = { API_BASE_URL: '$API_BASE_URL' };" > js/config.js` |
| Publish Directory | `.` |
| Environment Variable | `API_BASE_URL=https://tarif-api-test.onrender.com/api` |

### 4. Postman

`testing/postman/test.postman_environment.json` içindeki `baseUrl` değerini test backend adresiyle güncelle. Postman → Import → koleksiyon + ortam dosyası → sağ üstten **Test** ortamını seç.

## Ortam bilgileri

| Bilgi | Değer |
|---|---|
| Test frontend | _[DOLDUR]_ |
| Test API | _[DOLDUR]_ |
| Health check | _[DOLDUR]_`/api/health` |
| Veritabanı | `recipe_app_test` (bilgiler GitHub Secrets ve Render panelinde) |

## Erişim bilgilerinin paylaşımı

- Veritabanı şifreleri **WhatsApp, Trello, GitHub issue veya dokümana yazılmaz.**
- Backend geliştiricilerinin test veritabanına bağlanması gerekiyorsa: DevOps, kişiye özel **salt okunur** kullanıcı açar ve şifreyi yüz yüze veya şifre yöneticisi (Bitwarden Send vb., tek kullanımlık link) ile verir.
- Tester ve Stakeholder'ın şifreye ihtiyacı yoktur; frontend adresi yeterlidir.
- Proje bitince veya ekip üyesi ayrılınca şifreler değiştirilir.

## Test verisi

- Test kullanıcıları `test+<isim>@example.com` biçiminde açılır.
- Gerçek kişisel veri (gerçek ad, telefon, sağlık bilgisi) **girilmez**.
- Tarif verisi Data Analyst ekibinin `ai-data/final/` dosyalarından yüklenir.

## Sorun bildirimi

Ortamla ilgili her sorun → Trello kartı + **Blocked** etiketi + [test-environment-issues.md](test-environment-issues.md) tablosuna satır.
