# Geri Dönüş (Rollback) Planı

> Sahibi: DevOps Engineer · Hafta 7 (Hafta 8'de doğrulanıp ekiple paylaşılır)

## Ne zaman geri dönülür?

Yayından sonra aşağıdakilerden biri olursa ve **15 dakika içinde** düzeltilemiyorsa:

| Durum | Örnek |
|---|---|
| Uygulama açılmıyor | `/api/health` 5xx, frontend boş sayfa |
| Ana akış kırık | Kayıt/giriş, tarif listeleme, öğün ekleme çalışmıyor |
| Veri bozuluyor | Yanlış kullanıcıya veri gösterme, kayıt kaybı |
| Güvenlik açığı | Yetkisiz erişim, gizli bilgi sızıntısı |

**Kararı veren:** DevOps (yoksa Backend Dev 1). Stakeholder'a bilgi verilir.

## Seviye 1: Uygulamayı önceki sürüme döndür (veritabanına dokunmadan) · ~5 dk

Şema değişikliği olmayan yayınlarda yeterlidir.

1. Render → `tarif-api` → **Events** → son çalışan deploy → **Rollback**.
2. Gerekirse `tarif-web` için de aynısı.
3. `/api/health` → `version` alanı önceki sürüm mü?
4. Duman testi.
5. Kodu da geri al (bir sonraki auto-deploy hatalı sürümü tekrar getirmesin):

```bash
git checkout main && git pull
git revert -m 1 <hatalı-merge-commit>     # sürüm PR'ının merge commit'i
git push origin main                       # (PR ile; acil durumda DevOps ruleset bypass)
```

## Seviye 2: Veritabanını yayın öncesi yedeğe döndür · ~30 dk

Yayın şemayı bozduysa ya da veri bozulduysa. **Dikkat:** yedekten sonra girilen veriler kaybolur.

1. Bakım: Render'da `tarif-api`'yi **Suspend** et (yeni yazma olmasın).
2. **Şimdiki** hâlin yedeğini al (inceleme için): Actions → Veritabanı Yedeği → `production`.
3. Yayın öncesi alınan yedeği indir (release checklist'teki çalıştırma #).
4. Önce lokal geçici DB'de kontrol et:
   ```bash
   BACKUP_PASSPHRASE=*** bash devops/scripts/db-restore.sh local <yedek>.sql.gz.gpg tarif_kontrol
   ```
5. Canlıya yükle (migrator hesabıyla):
   ```bash
   BACKUP_PASSPHRASE=*** DB_HOST=... DB_PORT=... DB_USER=tarif_prod_migrator DB_PASSWORD=*** \
   DB_NAME=recipe_app_prod DB_SSL=true bash devops/scripts/db-restore.sh remote <yedek>.sql.gz.gpg
   ```
   > Yedek yeni tabloyu içermez; yayında **eklenen** tablolar kalır. Gerekirse admin hesabıyla elle `DROP TABLE` yapılır.
6. Seviye 1'i uygula (uygulamayı önceki sürüme döndür).
7. `tarif-api`'yi **Resume** et, duman testi.

## Sonrası

- [ ] Stakeholder ve ekibe bilgi verildi (ne oldu, ne yapıldı, veri kaybı var mı)
- [ ] Trello'da kritik hata kartı açıldı
- [ ] Olay `docs/post-release-observation-report.md`'ye yazıldı
- [ ] Düzeltme `hotfix/*` dalında yapılıp normal süreçle tekrar yayınlanacak

## Prova kaydı

| Tarih | Ortam | Seviye | Süre | Sonuç | Not |
|---|---|---|---|---|---|
| 2026-12-17 | Lokal Docker | 2 (yedekten geri yükleme) | <1 dk | ✅ | Silinen tablo şifreli yedekten geri getirildi ([restore-test-report.md](restore-test-report.md)) |
| _[Hafta 7]_ | Test | 1 (Render Rollback) | | | |
| _[Hafta 7]_ | Test | 2 | | | |
