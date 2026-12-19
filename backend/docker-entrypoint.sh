#!/bin/sh
# Konteyner her açıldığında: tabloları kur (var olanlara dokunmaz), veritabanı boşsa
# ekip verisini aktar, sonra API'yi başlat. Mevcut kullanıcı/tarif verisi korunur.
set -e

node scripts/db-setup.js
node scripts/import-team-data.js /data-analyst --skip-if-loaded

exec node app.js
