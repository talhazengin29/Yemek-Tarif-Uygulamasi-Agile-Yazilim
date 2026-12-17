#!/usr/bin/env bash
# Lokal "yedek al → geri yükle → karşılaştır" provası (geri yükleme testi).
# Kaynak veritabanına DOKUNMAZ; geçici bir veritabanına yükler, karşılaştırır, siler.
#
# Kullanım: bash devops/scripts/db-restore-test.sh
set -euo pipefail
# shellcheck source-path=SCRIPTDIR source=_db-common.sh
. "$(dirname "$0")/_db-common.sh"
db_setup local

TEST_DB="${DB_NAME}_restore_test"
ROOT_PASS="${MYSQL_ROOT_PASSWORD:?MYSQL_ROOT_PASSWORD tanimli degil}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"; mysql_as root "$ROOT_PASS" -e "DROP DATABASE IF EXISTS \`$TEST_DB\`" </dev/null >/dev/null 2>&1 || true' EXIT

echo "== 1) Yedek alınıyor"
t0=$(date +%s)
FILE="$(bash "$(dirname "$0")/db-backup.sh" local "$TMP" | tail -n 1)"
t1=$(date +%s)

echo "== 2) Geçici veritabanına geri yükleniyor: $TEST_DB"
mysql_as root "$ROOT_PASS" -e "DROP DATABASE IF EXISTS \`$TEST_DB\`" </dev/null
RESTORE_CONFIRM=yes bash "$(dirname "$0")/db-restore.sh" local "$FILE" "$TEST_DB" >/dev/null
t2=$(date +%s)

echo "== 3) Karşılaştırılıyor"
table_counts root "$ROOT_PASS" "$DB_NAME" | LC_ALL=C sort > "$TMP/source.tsv"
table_counts root "$ROOT_PASS" "$TEST_DB" | LC_ALL=C sort > "$TMP/restored.tsv"

printf '%-30s %10s %10s\n' "TABLO" "KAYNAK" "YÜKLENEN"
LC_ALL=C join -t $'\t' -a1 -a2 -e '-' -o '0,1.2,2.2' "$TMP/source.tsv" "$TMP/restored.tsv" |
  while IFS=$'\t' read -r t a b; do printf '%-30s %10s %10s\n' "$t" "$a" "$b"; done

echo
echo "Yedek dosyası boyutu : $(du -h "$FILE" | cut -f1)"
echo "Yedek alma süresi    : $((t1 - t0)) sn"
echo "Geri yükleme süresi  : $((t2 - t1)) sn"
echo "Tablo sayısı         : $(wc -l < "$TMP/source.tsv" | tr -d ' ')"

if diff -q "$TMP/source.tsv" "$TMP/restored.tsv" >/dev/null; then
  echo "SONUÇ: BAŞARILI ✓ (tüm tablolar ve satır sayıları eşleşiyor)"
else
  echo "SONUÇ: BAŞARISIZ ✗ (farklar yukarıda)"
  exit 1
fi
