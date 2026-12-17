# Teknik Operasyon Teslim Dokümanı

> Sahibi: DevOps Engineer · Hafta 8
> Projeyi devralacak kişinin uygulamayı çalıştırması, yayınlaması, yedeklemesi ve sorun çıkınca geri dönmesi için gereken her şeyin özeti.

## 1. Sistem özeti

| Bileşen | Teknoloji | Nerede |
|---|---|---|
| Backend | Node.js 24 + Express **veya** Python 3.12 + FastAPI ([DOLDUR: ekip kararı]) | Render `tarif-api` (`main`) / `tarif-api-test` (`develop`) |
| Frontend | HTML/CSS/JS | Render `tarif-web` / `tarif-web-test` |
| Veritabanı | MySQL 8 | Bulut MySQL: `recipe_app_prod`, `recipe_app_test` |
| CI / otomasyon | GitHub Actions | `.github/workflows/` |
| İzleme | UptimeRobot + Render logları | — |

Adresler: [deployment-guide.md](deployment-guide.md)

## 2. Hesaplar ve erişim

| Hizmet | Sahip hesap | Yedek erişim | Not |
|---|---|---|---|
| GitHub repo | _[DOLDUR]_ | _[DOLDUR]_ | Admin yetkisi |
| Render | _[DOLDUR]_ | _[DOLDUR]_ | |
| Bulut MySQL | _[DOLDUR]_ | _[DOLDUR]_ | |
| UptimeRobot | _[DOLDUR]_ | _[DOLDUR]_ | |
| `BACKUP_PASSPHRASE` | DevOps | Backend Dev 1 | Kaybolursa yedekler açılamaz |

> Şifreler bu dokümanda **yoktur**. Devir sırasında yüz yüze veya şifre yöneticisi ile verilir; devirden sonra değiştirilir.

## 3. Nasıl yapılır?

| İş | Doküman |
|---|---|
| Lokal kurulum | [development-setup.md](development-setup.md) |
| Ortam değişkenleri | [environment-variables.md](environment-variables.md) |
| Git akışı, PR, review | [git-workflow.md](git-workflow.md), [code-review-process.md](code-review-process.md) |
| Sürüm çıkarma | [versioning-policy.md](versioning-policy.md), [../devops/release-checklist.md](../devops/release-checklist.md) |
| Canlı ortam ayarları | [../devops/production-configuration-guide.md](../devops/production-configuration-guide.md) |
| Şema değişikliği | `database/` + `schema-order.txt` → Actions "Veritabanı Şeması Uygula" |
| Yedek / geri yükleme | [../devops/backup-plan.md](../devops/backup-plan.md) |
| Geri dönüş | [../devops/rollback-plan.md](../devops/rollback-plan.md) |
| İzleme / alarm | [../devops/monitoring-guide.md](../devops/monitoring-guide.md) |
| Güvenlik | [../devops/security-checklist.md](../devops/security-checklist.md) |

## 4. Otomasyonlar

| Workflow | Tetik | Görev |
|---|---|---|
| Proje Kontrolü | push/PR (`main`, `develop`) | gitleaks, şema kurulumu, backend health, frontend ve Python kontrolü |
| Veritabanı Yedeği | Her gün 03:00 + elle | Yedek + geri yükleme doğrulaması + şifreleme, 30 gün saklama |
| Veritabanı Şeması Uygula | Elle | `schema-order.txt`'deki yeni dosyaları test/canlıya uygular |

## 5. Scriptler (`devops/scripts/`)

| Script | Görev |
|---|---|
| `db-init.sh` | Şemayı sırayla kurar, uygulananları `_schema_migrations`'a yazar |
| `db-backup.sh` | `local`/`remote` yedek (`.sql.gz`) |
| `db-restore.sh` | Yedeği geri yükler (`.gpg` destekli, onay ister) |
| `db-restore-test.sh` | Lokal yedek → geri yükleme → karşılaştırma provası |
| `check-frontend.mjs` | Kırık bağlantı ve JS söz dizimi kontrolü |

## 6. Bilinen kısıtlar

| Kısıt | Etkisi | Öneri |
|---|---|---|
| Ücretsiz hosting uyku modu | İlk istek yavaş | Ücretli plan veya izleme ile uyanık tutma |
| Yedekler GitHub'da 30 gün | Daha eski yedek yok | Aylık yedeği Drive'a kopyalama |
| _[DOLDUR]_ | | |

## 7. Devir kontrolü

- [ ] Devralan kişi lokal kurulumu bu dokümanla yaptı
- [ ] Bir test sürümünü test ortamına yayınladı
- [ ] Bir yedeği indirip lokal geri yükledi
- [ ] Panel erişimleri devredildi, şifreler değiştirildi
