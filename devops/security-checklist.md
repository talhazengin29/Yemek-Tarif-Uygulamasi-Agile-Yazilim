# Güvenlik Kontrol Listesi (Ortam ve Altyapı)

> Sahibi: DevOps Engineer · Hafta 6
> Uygulama kodunun güvenliği için Backend'in `docs/security-checklist.md` dosyasına bakın. Bu liste ortam, repo ve altyapıyı kapsar.

**Kontrol tarihi:** ____ · **Kontrol eden:** ____ · **Software Tester ile gözden geçirildi:** ☐

## 1. Repo ve gizli bilgiler

- [ ] `.env` repoda yok (`git ls-files | grep .env` sadece `.env.example` döner)
- [ ] CI gitleaks taraması **tüm geçmişte** temiz
- [ ] Kodda sabit şifre/token/bağlantı adresi yok (`grep -rn "password\s*=" backend/` kontrolü)
- [ ] `.env.example`'da gerçek değer yok
- [ ] GitHub Secrets sadece gerekli workflow'larda kullanılıyor
- [ ] Repo erişimi: sadece ekip üyeleri; ayrılan üye çıkarıldı
- [ ] `main` ve `develop` dal koruması açık (PR + onay + CI zorunlu, force push kapalı)
- [ ] GitHub → Settings → Code security: **Dependabot alerts** ve **Secret scanning** açık

## 2. Veritabanı erişimi

- [ ] Uygulama **root/admin ile bağlanmıyor**; her ortamın kendi kullanıcısı var
- [ ] Uygulama kullanıcısının yetkisi yalnızca kendi veritabanında (`SHOW GRANTS` ile kontrol)
- [ ] Canlı kullanıcısında `DROP` yetkisi yok (şema değişikliği ayrı admin hesabıyla, workflow üzerinden)
- [ ] Test ve canlı veritabanı şifreleri farklı
- [ ] Bulut veritabanına bağlantı **SSL zorunlu**
- [ ] Mümkünse IP kısıtlaması (sadece hosting ve DevOps IP'si) ⚠️ ücretsiz planda desteklenmeyebilir
- [ ] Bireysel geliştirici erişimleri salt okunur ve kişiye özel

| Ortam | Kullanıcı | Yetkiler | Kontrol |
|---|---|---|---|
| Lokal | `tarif_app` | ALL on `recipe_app_db.*` | ☐ |
| Test | `tarif_test_app` | SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, INDEX, REFERENCES, DROP on `recipe_app_test.*` | ☐ |
| Canlı | `tarif_prod_app` | SELECT, INSERT, UPDATE, DELETE on `recipe_app_prod.*` | ☐ |
| Canlı şema | `tarif_prod_migrator` | + CREATE, ALTER, INDEX, REFERENCES (sadece workflow kullanır) | ☐ |

## 3. Ortam ayrımı

- [ ] Lokal, test ve canlı farklı veritabanı + farklı kullanıcı + farklı şifre
- [ ] `JWT_SECRET` her ortamda farklı (test token'ı canlıda geçmez)
- [ ] Canlıda `NODE_ENV=production`, `LOG_LEVEL=info`
- [ ] Canlıda `CORS_ORIGIN` yalnızca canlı frontend adresi (`*` değil)
- [ ] Canlı veritabanında test/örnek veri yok

## 4. Uygulama yayını

- [ ] Tüm adresler HTTPS (hosting sağlıyor)
- [ ] Hata cevaplarında stack trace / SQL hatası kullanıcıya dönmüyor (production)
- [ ] Loglarda şifre, token, tam kart/sağlık verisi yok ([logging-guide.md](logging-guide.md))
- [ ] `npm audit` → kritik/yüksek açık yok (ya da kayıt altında)
- [ ] Docker imajı root olmayan kullanıcıyla çalışıyor (`USER node`)

## 5. Yedekler

- [ ] Yedekler şifreli (`.gpg`), `BACKUP_PASSPHRASE` sadece 2 kişide
- [ ] Son 7 günde başarılı yedek var (Actions → Veritabanı Yedeği)
- [ ] Geri yükleme provası bu sprintte yapıldı ([restore-test-report.md](restore-test-report.md))

## Bulunan sorunlar

| # | Sorun | Önem | Trello | Sorumlu | Durum |
|---|---|---|---|---|---|
| | | | | | |
