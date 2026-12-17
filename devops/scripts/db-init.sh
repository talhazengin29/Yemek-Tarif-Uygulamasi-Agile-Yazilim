#!/usr/bin/env bash
# database/schema-order.txt içindeki SQL dosyalarını sırayla çalıştırır.
# Uygulanan dosyalar `_schema_migrations` tablosuna yazılır; tekrar çalıştırınca
# daha önce uygulananlar ATLANIR. Bu sayede test/canlı veritabanında güvenle yeniden çalıştırılabilir.
#
# Kullanım:
#   MYSQL_PWD=<şifre> bash devops/scripts/db-init.sh <database-klasörü> [mysql bağlantı argümanları...] <veritabanı>
# Örnek:
#   MYSQL_PWD=root bash devops/scripts/db-init.sh database -h 127.0.0.1 -P 3306 -uroot recipe_app_test
#
# NOT: Dosyalardaki "USE ..." ve "CREATE DATABASE ..." satırları çalıştırılmadan önce ATLANIR.
#      Böylece ekibin SQL dosyaları (USE recipe_app_db;) test/canlıda kendi veritabanına
#      (recipe_app_test / recipe_app_prod) kurulur; hedef veritabanını hep son argüman belirler.
#
# KURAL: Test/canlıya gitmiş bir SQL dosyası sonradan DEĞİŞTİRİLMEZ.
#        Tablo değişikliği için yeni dosya eklenir (örn. alter-users-add-age.sql) ve sıranın sonuna yazılır.
set -euo pipefail

DB_DIR="${1:?Kullanim: db-init.sh <database-klasoru> [mysql argumanlari...] <veritabani>}"
shift
ORDER_FILE="$DB_DIR/schema-order.txt"

if [ ! -f "$ORDER_FILE" ]; then
  echo "[db-init] $ORDER_FILE yok, atlaniyor"
  exit 0
fi

sql() { mysql --default-character-set=utf8mb4 "$@"; }

sql -e "CREATE TABLE IF NOT EXISTS _schema_migrations (
          filename   VARCHAR(255) NOT NULL PRIMARY KEY,
          applied_at TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4" "$@" </dev/null

applied=0
skipped=0
while IFS= read -r line || [ -n "$line" ]; do
  line="${line%%#*}"                                   # yorumu at
  line="$(printf '%s' "$line" | tr -d '[:space:]')"    # boşluk ve \r temizle
  [ -z "$line" ] && continue

  file="$DB_DIR/$line"
  if [ ! -f "$file" ]; then
    echo "[db-init] HATA: $file bulunamadi (database/schema-order.txt'yi kontrol et)" >&2
    exit 1
  fi

  done_before="$(sql -N -B -e "SELECT COUNT(*) FROM _schema_migrations WHERE filename = '$line'" "$@" </dev/null | tr -d '\r')"
  if [ "$done_before" != "0" ]; then
    skipped=$((skipped + 1))
    continue
  fi

  echo "[db-init] -> $line"
  # USE / CREATE DATABASE satırlarını at (hedef veritabanı komut satırından gelir)
  sed -E '/^[[:space:]]*(USE[[:space:]]|CREATE[[:space:]]+DATABASE)/Id' "$file" | sql "$@"
  sql -e "INSERT INTO _schema_migrations (filename) VALUES ('$line')" "$@" </dev/null
  applied=$((applied + 1))
done < "$ORDER_FILE"

echo "[db-init] uygulanan: $applied, zaten uygulanmis: $skipped"
