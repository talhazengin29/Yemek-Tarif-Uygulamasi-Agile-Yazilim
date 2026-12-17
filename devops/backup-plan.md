# Yedekleme Planı

> Sahibi: DevOps Engineer · Hafta 5 (Hafta 6 ve 7'de güncellenir)

## Ne yedekleniyor?

| Veri | Yöntem | Sıklık | Saklama | Yer |
|---|---|---|---|---|
| Test veritabanı (`recipe_app_test`) | `db-backup.yml` (mysqldump) | Her gün 03:00 | 30 gün | GitHub Actions artifact (şifreli) |
| Canlı veritabanı (`recipe_app_prod`) | `db-backup.yml` (mysqldump) | Her gün 03:00 + her yayından önce elle | 30 gün | GitHub Actions artifact (şifreli) + Google Drive'a aylık kopya |
| Bulut sağlayıcının kendi yedeği | Sağlayıcı (Aiven vb.) | Sağlayıcıya bağlı | Sağlayıcıya bağlı | Sağlayıcı paneli (ek güvence) ⚠️ ücretsiz planda kapsamı kontrol et |
| Kaynak kod | Git / GitHub | Her push | Kalıcı | GitHub |
| Veri setleri (`ai-data/final/`) | Git | Her push | Kalıcı | GitHub |
| Lokal geliştirme DB | Gerekirse `db-backup.sh local` | İhtiyaç halinde | — | Kişinin bilgisayarı |

## Yedek nasıl alınıyor?

`.github/workflows/db-backup.yml` her çalıştığında:

1. Kaynak veritabanındaki tablo ve satır sayılarını kaydeder.
2. `mysqldump --single-transaction` ile tutarlı yedek alır, gzip ile sıkıştırır. View'lardaki `DEFINER=kullanıcı@host` ifadesi silinir; böylece yedek başka bir kullanıcıyla (örn. canlı yedeği test DB'sine) hatasız yüklenir.
3. Dosyanın bozuk olmadığını ve sonuna kadar yazıldığını kontrol eder (`Dump completed`).
4. **Yedeği runner içindeki boş bir MySQL'e geri yükler** ve tablo/satır sayılarını karşılaştırır. Yani her yedek, geri yüklenebildiği kanıtlanarak saklanır.
5. Dosyayı `BACKUP_PASSPHRASE` ile şifreler (gpg, AES256). Şifresiz dosya yüklenmez. **Repo herkese açık olduğu için bu adım zorunludur:** public repolarda Actions artifact'lerini ve loglarını GitHub hesabı olan herkes indirebilir.
6. Artifact olarak 30 gün saklar. Özet tablo, Actions çalıştırma sayfasında görünür.

> Zamanlanmış workflow'lar ve *Run workflow* düğmesi yalnızca workflow dosyası varsayılan dalda (`main`) olduğunda çalışır. `db-backup.yml` main'e girdikten sonra her gün otomatik başlar ve *Actions → Veritabanı Yedeği → Run workflow* ile elle de çalıştırılabilir. O zamana kadar yedek lokalden alınır: `bash devops/scripts/db-backup.sh remote`.

## Elle yedek

```bash
# Lokal
bash devops/scripts/db-backup.sh local

# Uzak (test/canlı) — DB bilgileri ortam değişkeninde
DB_HOST=... DB_PORT=... DB_USER=... DB_PASSWORD=... DB_NAME=recipe_app_test DB_SSL=true \
  bash devops/scripts/db-backup.sh remote
```

Ya da GitHub → Actions → **Veritabanı Yedeği** → Run workflow → ortam seç.

## Geri yükleme

1. Actions → ilgili çalıştırma → **Artifacts** → `db-backup-<ortam>-<id>` indir, zip'i aç.
2. Hedefi seç. Önce mutlaka **geçici bir veritabanına** yükleyip kontrol et.

```bash
# Şifreli yedeği lokal Docker'a, geçici bir DB'ye yükle
BACKUP_PASSPHRASE='<parola>' bash devops/scripts/db-restore.sh local recipe_app_test-20261217-000012.sql.gz.gpg tarif_kontrol

# Doğruysa uzak hedefe (DİKKAT: tablolar değişir)
BACKUP_PASSPHRASE='<parola>' DB_HOST=... DB_USER=... DB_PASSWORD=... DB_NAME=recipe_app_test DB_SSL=true \
  bash devops/scripts/db-restore.sh remote <dosya>.sql.gz.gpg
```

3. Uygulamada `/api/health` ve temel akışları kontrol et.
4. Ne yapıldığını [restore-test-report.md](restore-test-report.md) ya da olay kaydına yaz.

## Geri yükleme testi (düzenli)

| Ne | Sıklık | Nasıl |
|---|---|---|
| Otomatik doğrulama | Her yedekte | `db-backup.yml` adım 4 |
| Lokal prova | Her sprint (Hafta 5, 6, 7) | `bash devops/scripts/db-restore-test.sh` |
| Gerçek geri yükleme provası | Hafta 7 (yayın öncesi) | Test yedeğini ayrı bir DB'ye yükle, uygulamayı ona bağlayıp dene |

## Güvenlik

- Yedekler kullanıcı e-postaları ve şifre hash'leri içerir: **şifresiz paylaşılmaz.**
- `BACKUP_PASSPHRASE` sadece DevOps ve 1 yedek kişide (Backend Dev 1) bulunur. Kaybolursa yedekler açılamaz.
- İndirilen yedekler iş bitince bilgisayardan silinir. `backups/` klasörü `.gitignore`'da.

## Hedefler

| Ölçüt | Hedef |
|---|---|
| RPO (en fazla kaybedilebilecek veri) | 24 saat (günlük yedek) |
| RTO (geri dönüş süresi) | 1 saat |

## Sorumlular

| Görev | Sorumlu | Yedek kişi |
|---|---|---|
| Yedeklerin çalıştığını haftalık kontrol | DevOps | Backend Dev 1 |
| Geri yükleme | DevOps | Backend Dev 1 |
| Parola saklama | DevOps | Backend Dev 1 |
