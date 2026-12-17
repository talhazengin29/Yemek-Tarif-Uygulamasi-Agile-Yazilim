# Ortamlar Rehberi

> Sahibi: DevOps Engineer · Hafta 6

## Üç ortam

| | Lokal (development) | Test | Canlı (production) |
|---|---|---|---|
| Amaç | Geliştirme | Entegrasyon, Tester, Stakeholder demosu | Gerçek kullanıcılar |
| Kaynak dal | Herhangi | `develop` | `main` |
| Deploy | Elle (`npm run dev`) | `develop`'a birleşince otomatik | Sürüm PR'ı `main`'e birleşince otomatik |
| Backend | `localhost:3000` | Render `tarif-api-test` | Render `tarif-api` |
| Frontend | `localhost:8080` / Live Server | Render `tarif-web-test` | Render `tarif-web` |
| Veritabanı | Docker MySQL `recipe_app_db` | Bulut MySQL `recipe_app_test` | Bulut MySQL `recipe_app_prod` |
| Veri | Örnek / sahte | Test verisi (sahte kullanıcılar) | Gerçek kullanıcı verisi |
| `NODE_ENV` | `development` | `test` | `production` |
| `LOG_LEVEL` | `debug` | `debug` | `info` |
| Değerlerin yeri | `.env` | Render + GitHub Secrets | Render + GitHub Secrets |
| Yedek | Gerekirse elle | Günlük (otomatik) | Günlük + her yayın öncesi |
| İzleme | — | UptimeRobot | UptimeRobot + günlük log kontrolü |
| Kimler erişir? | Geliştirici | Tüm ekip | Herkes (kullanıcı); panel: sadece DevOps (+1 yedek kişi) |

## Kurallar

1. Kod yalnızca **lokal → develop (test) → main (canlı)** yönünde ilerler. Canlıya doğrudan değişiklik yapılmaz.
2. Canlı veritabanında elle SQL çalıştırılmaz. Şema değişikliği `db-migrate.yml` ile, öncesinde yedek alınarak yapılır.
3. Test verisi canlıya, canlı verisi test/lokal ortama **kopyalanmaz** (kişisel veri).
4. Her ortamın şifreleri ve `JWT_SECRET` değeri farklıdır.
5. Ortam değişkeni eklemek: `.env.example` + [environment-variables.md](../docs/environment-variables.md) + Render (test ve canlı) + gerekiyorsa GitHub Secrets.

## Bağlantılı dokümanlar

- Lokal: [docs/development-setup.md](../docs/development-setup.md)
- Test: [docs/test-environment-guide.md](../docs/test-environment-guide.md)
- Canlı: [production-configuration-guide.md](production-configuration-guide.md)
- Yayın: [docs/deployment-guide.md](../docs/deployment-guide.md)
