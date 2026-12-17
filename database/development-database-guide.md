# Geliştirme Veritabanı Rehberi

> Sahibi: DevOps Engineer · Hafta 2

## Özet

| Bilgi | Değer |
|---|---|
| Motor | MySQL 8.4 |
| Karakter seti | `utf8mb4` / `utf8mb4_unicode_ci` (Türkçe karakter ve emoji desteği) |
| Lokal veritabanı | `recipe_app_db` |
| Uygulama kullanıcısı | `tarif_app` (sadece `recipe_app_db` üzerinde yetkili) |
| Şema dosyaları | `database/create_tables.sql` → `user_preferences.sql` → `meal_records.sql` |
| Şema kurulum sırası | `database/schema-order.txt` |

## Docker ile (önerilen)

```bash
docker compose up -d db
```

Konteyner ilk açılışta şunları yapar:
1. `DB_NAME` veritabanını oluşturur.
2. `DB_USER` kullanıcısını oluşturur ve bu veritabanında tam yetki verir.
3. `schema-order.txt` içindeki SQL dosyalarını sırayla çalıştırır.

Komut satırından bağlanma:

```bash
docker exec -it tarif-mysql mysql -u tarif_app -p recipe_app_db
```

### Tarif verisini yükleme (Data Analyst scripti)

Şema boş tablolarla kurulur. Tarif ve besin verisini `scripts/import_to_mysql.py` yükler (repo kökünden çalıştırılır, `pip install mysql-connector-python` gerekir). Scriptteki `db_config` bölümüne Docker MySQL bilgilerini yaz: `host` `127.0.0.1`, `user` `tarif_app`, `password` `.env`'deki `DB_PASSWORD`. Şifreyi **commit'leme**. Öneri: script bu değerleri `os.getenv("DB_PASSWORD")` ile okusun (bkz. [environment-security-report.md](../devops/environment-security-report.md)).

## Docker olmadan kurulum

1. MySQL Installer ile **MySQL Server 8.4** ve **Workbench** kur.
2. Workbench'te root ile bağlan ve çalıştır (şifreyi kendin belirle, `.env` ile aynı olsun):

```sql
CREATE DATABASE IF NOT EXISTS recipe_app_db
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'tarif_app'@'localhost' IDENTIFIED BY 'degistir_beni';
GRANT ALL PRIVILEGES ON recipe_app_db.* TO 'tarif_app'@'localhost';
FLUSH PRIVILEGES;
```

3. `schema-order.txt`'deki dosyaları **aynı sırayla** Workbench'te aç ve çalıştır (`File → Open SQL Script` → ⚡). Git Bash'te tek komutla da kurulabilir:

```bash
MYSQL_PWD=degistir_beni bash devops/scripts/db-init.sh database -h 127.0.0.1 -u tarif_app recipe_app_db
```

## SQL dosyası yazma kuralları

- Dosya adı snake_case (repodaki düzen): `create_tables.sql`, `meal_records.sql`.
- Dosyadaki `USE recipe_app_db;` ve `CREATE DATABASE ...` satırları sorun değildir: `db-init.sh` bunları **atlar** ve dosyayı hedef ortamın veritabanına (`recipe_app_test`, `recipe_app_prod` ...) kurar. Workbench'te elle çalıştırırken ise bu satırlar dosyayı `recipe_app_db`'ye kurar.
- `CREATE TABLE IF NOT EXISTS` kullan (script tekrar çalışabilsin).
- Her tabloya `ENGINE=InnoDB DEFAULT CHARSET=utf8mb4` ekle.
- Yabancı anahtar içeren tablo, bağlandığı tablodan **sonra** çalışmalı → `schema-order.txt` sırası.
- Örnek/test verisi (seed) şema dosyasından **ayrı** dosyada tutulur: `seed-*.sql`. Canlıya yüklenmez.
- Yeni dosya ekleyen kişi aynı PR'da `schema-order.txt`'i günceller. CI şemayı boş MySQL'e kurarak kontrol eder.

Tablo değişikliği örneği: `create_tables.sql` test/canlıya gittikten sonra **değiştirilmez**. Yeni kolon için yeni dosya açılır (`alter_recipes_add_image_url.sql`) ve `schema-order.txt`'in en altına yazılır:

```sql
ALTER TABLE recipes ADD COLUMN image_url VARCHAR(500) NULL;
```

## Sıfırlama

```bash
docker compose down -v      # lokal veritabanı tamamen silinir
docker compose up -d db     # şema baştan kurulur
```

## Yedek alma / geri yükleme (lokal)

```bash
bash devops/scripts/db-backup.sh local       # backups/ klasörüne yedek
bash devops/scripts/db-restore.sh local backups/<dosya>.sql.gz
```

Ayrıntılar: [devops/backup-plan.md](../devops/backup-plan.md)
