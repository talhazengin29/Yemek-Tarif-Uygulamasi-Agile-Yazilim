# Ortam Güvenliği Raporu

> Sahibi: DevOps Engineer · Hafta 6
> [security-checklist.md](security-checklist.md) uygulanarak hazırlanır, Software Tester ile birlikte gözden geçirilir.

| Bilgi | Değer |
|---|---|
| Tarih | _[DOLDUR]_ |
| Hazırlayan | DevOps Engineer |
| Gözden geçiren | Software Tester |
| İncelenen sürüm | `develop` @ _[commit]_ |

## 1. Gizli bilgi taraması

| Kontrol | Yöntem | Sonuç |
|---|---|---|
| Repoda `.env` | CI (`git ls-files`) | _[DOLDUR]_ |
| Tüm geçmişte şifre/token | CI gitleaks | Ekip reposunun tüm geçmişi 2026-12-17'de `gitleaks git` ile tarandı: ✅ sızıntı yok. Sonraki sonuçlar CI'dan: _[DOLDUR]_ |
| DevOps dosyaları ilk tarama (2026-12-17) | `gitleaks dir` | ✅ Temiz. İlk taramada `.env.example`'daki örnek `JWT_SECRET` yanlış alarm verdi; değer boşaltıldı. Dosya taramadan muaf **tutulmadı**, böylece oraya yanlışlıkla yazılan gerçek değer yakalanır |

## 2. Veritabanı yetkileri

```sql
SHOW GRANTS FOR 'tarif_test_app'@'%';
SHOW GRANTS FOR 'tarif_prod_app'@'%';
```

| Ortam | Kullanıcı | Beklenen | Gerçek | Uygun mu? |
|---|---|---|---|---|
| Lokal | `tarif_app` | Sadece `recipe_app_db.*` | Sadece `recipe_app_db.*` (2026-12-17 Docker ile doğrulandı) | ✅ |
| Test | `tarif_test_app` | Sadece `recipe_app_test.*` | _[DOLDUR]_ | ☐ |
| Canlı | `tarif_prod_app` | DML, sadece `recipe_app_prod.*` | _[DOLDUR]_ | ☐ |

## 3. Ortam ayrımı

| Kontrol | Test | Canlı |
|---|---|---|
| Ayrı veritabanı | ☐ | ☐ |
| Ayrı DB kullanıcısı/şifresi | ☐ | ☐ |
| Ayrı `JWT_SECRET` | ☐ | ☐ |
| `CORS_ORIGIN` kısıtlı | ☐ | ☐ |
| HTTPS | ☐ | ☐ |

## 4. Bulgular

| # | Bulgu | Risk | Öneri | Sorumlu | Trello | Durum |
|---|---|---|---|---|---|---|
| 1 | `scripts/import_to_mysql.py` veritabanına **root** ile bağlanıyor ve şifre kodun içine yazılacak şekilde tasarlanmış (`"password": "BURAYA_MYSQL_SIFRENIZI_YAZIN"`). Repo **herkese açık**; biri gerçek şifresini yazıp commit'lerse herkes görür | Yüksek | Bağlantı bilgileri `os.getenv("DB_HOST")`, `os.getenv("DB_USER")`, `os.getenv("DB_PASSWORD")`, `os.getenv("DB_NAME")` ile `.env`'den okunsun; root yerine `tarif_app` kullanılsın. CI'daki gitleaks taraması sızıntıyı yakalar ama şifre o anda açığa çıkmış olur | Data Analyst | _[kart]_ | Açık |
| 2 | Repo herkese açık (public): GitHub Actions logları ve artifact'ler de herkese açık | Orta | Yedekler yalnızca şifreli (`.gpg`) yüklenir; loglara şifre/veri basılmaz (workflow'lar buna göre yazıldı) | DevOps | — | Önlem alındı |

## 5. Kabul edilen riskler

| Risk | Neden kabul edildi | Ne zaman ele alınacak |
|---|---|---|
| Ücretsiz veritabanında IP kısıtlaması olmayabilir | Okul projesi, ücretsiz plan | SSL + güçlü şifre ile azaltıldı |
| Ücretsiz backend uyku modu | Maliyet | İzleme ile uyanık tutuluyor |

## Sonuç

- [ ] Kritik ve yüksek bulgu yok ya da hepsi kapatıldı.
- [ ] Software Tester onayı: ________
