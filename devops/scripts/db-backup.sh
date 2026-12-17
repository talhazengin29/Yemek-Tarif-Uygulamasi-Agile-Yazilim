#!/usr/bin/env bash
# Veritabanı yedeği alır (sıkıştırılmış .sql.gz).
#
# Kullanım:
#   bash devops/scripts/db-backup.sh local  [çıktı-klasörü]    # Docker'daki lokal MySQL
#   bash devops/scripts/db-backup.sh remote [çıktı-klasörü]    # DB_* ortam değişkenlerindeki sunucu
#
# Son satıra yedek dosyasının yolunu yazar (başka scriptler kullanabilsin diye).
#
# View/trigger'lardaki DEFINER=`kullanici`@`host` ifadeleri dökümden SİLİNİR. Aksi halde yedek,
# view'ı oluşturan kullanıcıdan farklı bir kullanıcıyla (örn. root -> tarif_app, test -> canlı)
# yüklenirken "Access denied; you need SET_USER_ID / SET_ANY_DEFINER privilege" hatası verir.
set -euo pipefail
# shellcheck source-path=SCRIPTDIR source=_db-common.sh
. "$(dirname "$0")/_db-common.sh"

db_setup "${1:-local}"
OUT_DIR="${2:-$ROOT_DIR/backups}"
mkdir -p "$OUT_DIR"
FILE="$OUT_DIR/${DB_NAME}-$(date +%Y%m%d-%H%M%S).sql.gz"

# shellcheck disable=SC2016  # ters tırnaklar SQL'in parçası, kabuk ifadesi değil
STRIP_DEFINER='s/DEFINER=`[^`]*`@`[^`]*`//g'

echo "[backup] $DB_MODE / $DB_NAME -> $FILE" >&2
MYSQL_PWD="$DB_PASSWORD" "${MYSQLDUMP_CMD[@]}" "${CONN_ARGS[@]}" -u"$DB_USER" \
  --single-transaction --routines --triggers --no-tablespaces --set-gtid-purged=OFF \
  --default-character-set=utf8mb4 "$DB_NAME" \
  | sed -E "$STRIP_DEFINER" \
  | gzip -9 > "$FILE"

# Doğrulama: dosya bozuk değil ve döküm sonuna kadar yazılmış
gzip -t "$FILE" || die "yedek dosyasi bozuk"
grep -q "Dump completed" <<< "$(gunzip -c "$FILE" | tail -n 1)" || die "yedek eksik gorunuyor (Dump completed satiri yok)"

echo "[backup] tamam ($(du -h "$FILE" | cut -f1))" >&2
echo "$FILE"
