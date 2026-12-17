# Geri Yükleme Testi Raporu

> Sahibi: DevOps Engineer · Hafta 5

## Test 1: Lokal prova (yedek → geçici DB'ye yükleme → karşılaştırma)

| Bilgi | Değer |
|---|---|
| Tarih | 2026-12-17 |
| Ortam | Lokal Docker, MySQL 8.4 (`utf8mb4_unicode_ci`) |
| Şema | Ekibin gerçek dosyaları: `create_tables.sql` → `user_preferences.sql` → `meal_records.sql` (9 tablo + 1 view) |
| Veri | `scripts/import_to_mysql.py` ile yüklenen gerçek tarif verisi (`data/recipes_with_calories.json`, `data/nutrition_reference.csv`) |
| Komut | `bash devops/scripts/db-restore-test.sh` |
| Yöntem | `mysqldump` → gzip → geçici veritabanına (`*_restore_test`) geri yükleme → tablo bazında satır sayısı karşılaştırması |

```
TABLO                              KAYNAK  YÜKLENEN
_schema_migrations                      3          3
ingredient_nutrition                  178        178
ingredients                          1219       1219
meal_records                            0          0
recipe_ingredients                  29816      29816
recipes                              3320       3320
user_favorites                          0          0
user_preferences                        0          0
users                                   0          0

Yedek dosyası boyutu : 992K
Yedek alma süresi    : 1 sn
Geri yükleme süresi  : 5 sn
Tablo sayısı         : 9
SONUÇ: BAŞARILI ✓ (tüm tablolar ve satır sayıları eşleşiyor)
```

Ek senaryolar:

| Senaryo | Beklenen | Sonuç |
|---|---|---|
| `recipes`, `recipe_ingredients` tabloları ve `v_daily_calorie_summary` view'ı silindi → şifreli (`.gpg`) yedekten geri yüklendi | Tablolar, view ve satır sayıları geri gelir | ✅ 3320 tarif, 29816 tarif-malzeme kaydı ve view geri geldi (2 sn). Türkçe adlar ("Sodalı Köfte") bozulmadı |
| Yanlış `BACKUP_PASSPHRASE` | İşlem durur, veritabanına dokunulmaz | ✅ "sifre cozulemedi" |
| Yedeği **root olmayan** kullanıcıyla (`tarif_app`) yükleme | View hatasız oluşur | ❌ → ✅ İlk denemede `ERROR 1227 ... SET_ANY_DEFINER privilege` (dökümdeki `DEFINER=root@localhost`). `db-backup.sh` artık DEFINER'ı dökümden siliyor; tekrar denemede yüklendi |
| Şema, farklı adlı veritabanına kurulumu (`recipe_app_test`) | SQL dosyalarındaki `USE recipe_app_db;` hedefi değiştirmez | ✅ `db-init.sh` `USE`/`CREATE DATABASE` satırlarını atlıyor; 10 nesne `recipe_app_test`'e kuruldu |
| `db-init.sh` ikinci kez çalıştırma | Hiçbir dosya tekrar uygulanmaz | ✅ "uygulanan: 0, zaten uygulanmis: 3" |
| Bozuk yedek dosyası *(örnek veriyle)* | İşlem durur | ✅ "yedek dosyasi bozuk" |
| Onay sorusuna "evet" dışında cevap *(örnek veriyle)* | İşlem iptal | ✅ "iptal edildi" |
| Prova sonrası geçici veritabanı | Silinir | ✅ `recipe_app_db_restore_test` kalmadı |

## Test 2: Test ortamı yedeğinin geri yüklenmesi

| Bilgi | Değer |
|---|---|
| Tarih | _[DOLDUR]_ |
| Yedek | `db-backup.yml` çalıştırma #_[DOLDUR]_, dosya: _[DOLDUR]_ |
| Hedef | Lokal Docker, geçici veritabanı `tarif_kontrol` |
| Komut | `BACKUP_PASSPHRASE=*** bash devops/scripts/db-restore.sh local <dosya>.gpg tarif_kontrol` |

| Kontrol | Sonuç |
|---|---|
| Şifreli dosya açıldı | ☐ |
| Tüm tablolar oluştu | ☐ |
| Satır sayıları Actions özetiyle aynı | ☐ |
| Türkçe karakterler bozulmadan geldi | ☐ |
| Backend geri yüklenen DB'ye bağlanıp tarifleri listeledi | ☐ |
| Geri yükleme süresi | ___ sn |

## Bulgular ve aksiyonlar

| Bulgu | Aksiyon | Sorumlu | Durum |
|---|---|---|---|
| View'lı yedek başka kullanıcıyla yüklenemiyordu (DEFINER) | `db-backup.sh` DEFINER ifadelerini siliyor | DevOps | ✅ Kapandı |
| Import scripti 1223 tekil malzeme bildiriyor, tabloda 1219 kayıt var (muhtemelen `utf8mb4_unicode_ci` büyük/küçük harf ve aksan farkını aynı sayıyor) | Data Analyst kontrol etsin | Data Analyst | Açık |
| | | | |

## Sonuç

- [ ] Yedekten geri dönüş mümkün ve süresi RTO hedefinin (1 saat) altında.
