#!/usr/bin/env bash
# Yedeği bir veritabanına geri yükler. Hedefteki AYNI ADLI TABLOLAR DEĞİŞTİRİLİR.
#
# Kullanım:
#   bash devops/scripts/db-restore.sh local  <yedek.sql.gz[.gpg]> [hedef-veritabanı]
#   bash devops/scripts/db-restore.sh remote <yedek.sql.gz[.gpg]> [hedef-veritabanı]
#
# - Hedef verilmezse DB_NAME kullanılır.
# - local modda root ile bağlanır, hedef veritabanı yoksa oluşturur.
# - remote modda DB_USER ile bağlanır, hedef veritabanı önceden var olmalı.
# - .gpg uzantılı (şifreli) yedek için BACKUP_PASSPHRASE gerekir.
# - Onay sormadan çalıştırmak için: RESTORE_CONFIRM=yes
set -euo pipefail
# shellcheck source-path=SCRIPTDIR source=_db-common.sh
. "$(dirname "$0")/_db-common.sh"

db_setup "${1:?Kullanim: db-restore.sh <local|remote> <yedek-dosyasi> [hedef-db]}"
FILE="${2:?yedek dosyasi verilmedi}"
TARGET="${3:-$DB_NAME}"
[ -f "$FILE" ] || die "dosya yok: $FILE"

# Önce dosyayı aç ve doğrula; veritabanına ancak dosya sağlamsa dokunulur.
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT     # şifresi çözülmüş geçici dosya iş bitince silinir
case "$FILE" in
  *.gpg)
    gpg --batch --quiet --yes --passphrase "${BACKUP_PASSPHRASE:?BACKUP_PASSPHRASE gerekli}" \
        -o "$WORK/backup.sql.gz" --decrypt "$FILE" 2>/dev/null \
      || die "sifre cozulemedi (BACKUP_PASSPHRASE yanlis olabilir)"
    GZ="$WORK/backup.sql.gz" ;;
  *.gz)  GZ="$FILE" ;;
  *.sql) gzip -c "$FILE" > "$WORK/backup.sql.gz"; GZ="$WORK/backup.sql.gz" ;;
  *)     die "desteklenmeyen dosya: $FILE" ;;
esac
gzip -t "$GZ" 2>/dev/null || die "yedek dosyasi bozuk: $FILE"

if [ "${RESTORE_CONFIRM:-}" != "yes" ]; then
  echo "UYARI: [$DB_MODE] '$TARGET' veritabanindaki tablolar yedektekilerle DEGISTIRILECEK."
  read -r -p "Devam etmek icin 'evet' yaz: " answer
  [ "$answer" = "evet" ] || die "iptal edildi"
fi

if [ "$DB_MODE" = "local" ]; then
  U=root
  P="${MYSQL_ROOT_PASSWORD:?MYSQL_ROOT_PASSWORD tanimli degil}"
  mysql_as "$U" "$P" -e "CREATE DATABASE IF NOT EXISTS \`$TARGET\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci" </dev/null
else
  U="$DB_USER"
  P="$DB_PASSWORD"
fi

echo "[restore] $FILE -> $TARGET"
start=$(date +%s)
gunzip -c "$GZ" | mysql_as "$U" "$P" "$TARGET"
echo "[restore] tamam ($(( $(date +%s) - start )) sn). Tablolar:"
table_counts "$U" "$P" "$TARGET" | sed 's/^/  /'
