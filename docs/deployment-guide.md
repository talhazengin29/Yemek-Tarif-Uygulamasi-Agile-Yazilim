# Geliştirme ve Yayın Ortamı Rehberi

> Sahibi: DevOps Engineer · Hafta 6
> Uygulamanın ortamlarını ve kodun canlıya nasıl gittiğini tek sayfada özetler.

## Genel akış

```
 Geliştirici            GitHub                         Hosting
 ───────────            ──────                         ───────
 feature/* ──PR──▶ develop ──(CI yeşil)──auto──▶ TEST   (tarif-api-test, tarif-web-test, recipe_app_test)
                       │
                 sürüm PR'ı (onay + CI)
                       ▼
                     main ──────────────auto──▶ CANLI  (tarif-api, tarif-web, recipe_app_prod)
                       │
                   etiket vX.Y.Z + GitHub Release
```

## Ortamlar

Ayrıntılı tablo: [devops/environment-guide.md](../devops/environment-guide.md)

| Ortam | Frontend | API | Veritabanı |
|---|---|---|---|
| Lokal | http://localhost:8080 | http://localhost:3000/api | Docker `recipe_app_db` |
| Test | _[DOLDUR]_ | _[DOLDUR]_ | `recipe_app_test` |
| Canlı | _[DOLDUR]_ | _[DOLDUR]_ | `recipe_app_prod` |

## Test ortamına yayın (otomatik)

1. Feature PR'ı `develop`'a birleşir.
2. Render `develop`'u algılar: backend (Node: `npm ci && npm start` · Python: `pip install -r requirements.txt` + `uvicorn`), frontend `js/config.js` yazılır.
3. Şema değiştiyse: Actions → **Veritabanı Şeması Uygula** → `test`.
4. Tester'a haber verilir.

## Canlıya yayın

1. [devops/release-checklist.md](../devops/release-checklist.md) uygulanır (ilk yayında ek olarak [pre-release-checklist.md](../devops/pre-release-checklist.md)).
2. Yayın öncesi canlı veritabanı yedeği alınır.
3. `develop → main` PR'ı birleşir; Render canlı servisleri günceller.
4. Gerekiyorsa şema `production` ortamına uygulanır.
5. Duman testi yapılır, etiket atılır.

## Geri dönüş

[devops/rollback-plan.md](../devops/rollback-plan.md): Render'da önceki deploy'a dönüş, `git revert`, veritabanını yedekten geri yükleme.

## Araçlar

| Araç | Kullanım |
|---|---|
| GitHub Actions | CI (`project-check.yml`), yedek (`db-backup.yml`), şema (`db-migrate.yml`) |
| Docker / Compose | Lokal MySQL, backend imajı |
| Render | Backend + frontend barındırma |
| Bulut MySQL (Aiven) | Test ve canlı veritabanı |
| UptimeRobot | Erişilebilirlik izleme |
| Postman | API testleri (Lokal / Test / Canlı ortam dosyaları) |
