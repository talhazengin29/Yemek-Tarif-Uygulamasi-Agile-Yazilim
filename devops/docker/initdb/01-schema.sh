#!/bin/bash
# MySQL resmi imajı bu dosyayı, veri volume'u BOŞKEN (ilk açılışta) bir kez çalıştırır.
# database/schema-order.txt içindeki SQL dosyalarını sırayla uygular.
# Not: İmaj bu dosyayı "source" edebilir; bu yüzden burada exit/set -e kullanılmaz.
MYSQL_PWD="$MYSQL_ROOT_PASSWORD" bash /devops-scripts/db-init.sh /database -uroot "$MYSQL_DATABASE"
