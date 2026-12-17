# shellcheck shell=bash
# Ortak yardımcılar. db-backup.sh, db-restore.sh, db-restore-test.sh ve
# db-backup.yml tarafından "source" edilir; tek başına çalıştırılmaz.
#
# Modlar:
#   local  → docker-compose'daki MySQL konteyneri (tarif-mysql). Değerler .env'den okunur.
#   remote → DB_HOST/DB_PORT/DB_USER/DB_PASSWORD/DB_NAME ortam değişkenleri (test/canlı, CI).
#            Bu bilgisayarda mysql / mysqldump istemcisi gerekir.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
DB_CONTAINER="${DB_CONTAINER:-tarif-mysql}"

die() { echo "HATA: $*" >&2; exit 1; }

db_setup() {
  DB_MODE="${1:-}"
  case "$DB_MODE" in
    local)
      if [ -f "$ROOT_DIR/.env" ]; then
        set -a
        # shellcheck disable=SC1090
        . <(tr -d '\r' < "$ROOT_DIR/.env")
        set +a
      fi
      command -v docker >/dev/null || die "docker bulunamadi"
      docker ps --format '{{.Names}}' | tr -d '\r' | grep -qx "$DB_CONTAINER" \
        || die "$DB_CONTAINER konteyneri calismiyor. Once: docker compose up -d db"
      MYSQL_CMD=(docker exec -i -e MYSQL_PWD "$DB_CONTAINER" mysql)
      MYSQLDUMP_CMD=(docker exec -i -e MYSQL_PWD "$DB_CONTAINER" mysqldump)
      CONN_ARGS=()
      ;;
    remote)
      command -v mysql >/dev/null || die "mysql istemcisi bulunamadi"
      MYSQL_CMD=(mysql)
      MYSQLDUMP_CMD=(mysqldump)
      CONN_ARGS=(-h "${DB_HOST:?DB_HOST tanimli degil}" -P "${DB_PORT:-3306}")
      if [ "${DB_SSL:-false}" = "true" ]; then CONN_ARGS+=(--ssl-mode=REQUIRED); fi
      ;;
    *)
      die "mod 'local' veya 'remote' olmali"
      ;;
  esac
  : "${DB_NAME:?DB_NAME tanimli degil}" "${DB_USER:?DB_USER tanimli degil}" "${DB_PASSWORD:?DB_PASSWORD tanimli degil}"
}

# mysql_as <kullanıcı> <şifre> [mysql argümanları...]
mysql_as() {
  local user="$1" pass="$2"
  shift 2
  MYSQL_PWD="$pass" "${MYSQL_CMD[@]}" "${CONN_ARGS[@]}" -u"$user" --default-character-set=utf8mb4 "$@"
}

# table_counts <kullanıcı> <şifre> <veritabanı>  →  her satır: "tablo<TAB>satır_sayısı"
table_counts() {
  local user="$1" pass="$2" db="$3" t n
  mysql_as "$user" "$pass" -N -B -e \
    "SELECT table_name FROM information_schema.tables
      WHERE table_schema = '$db' AND table_type = 'BASE TABLE' ORDER BY table_name" </dev/null |
    tr -d '\r' |
    while read -r t; do
      [ -z "$t" ] && continue
      n="$(mysql_as "$user" "$pass" -N -B -e "SELECT COUNT(*) FROM \`$db\`.\`$t\`" </dev/null | tr -d '\r')"
      printf '%s\t%s\n' "$t" "$n"
    done
}
