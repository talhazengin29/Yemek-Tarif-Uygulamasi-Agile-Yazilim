# Sürüm Kontrol Listesi (her sprint sürümü)

> Sahibi: DevOps Engineer · Hafta 6
> Her `develop → main` birleştirmesinde kullanılır. İlk canlı yayın için ayrıca [pre-release-checklist.md](pre-release-checklist.md).

**Sürüm:** `v____` · **Tarih:** ____ · **Sorumlu:** ____

## Önce

- [ ] [docs/integration-checklist.md](../docs/integration-checklist.md) test ortamında tamamlandı
- [ ] `develop`'ta CI yeşil
- [ ] Tester onayı var, açık **kritik** hata yok
- [ ] Sürüm notu hazır ([docs/versioning-policy.md](../docs/versioning-policy.md))
- [ ] Bu sürümde şema değişikliği var mı? ☐ Yok ☐ Var → dosyalar: ____
- [ ] Yeni ortam değişkeni var mı? ☐ Yok ☐ Var → canlıya eklendi
- [ ] (Canlı varsa) Elle yedek alındı: Actions → Veritabanı Yedeği → `production` → çalıştırma #____

## Yayın

- [ ] `develop → main` PR'ı açıldı, onaylandı, birleştirildi
- [ ] (Şema değişikliği varsa) "Veritabanı Şeması Uygula" → `production`
- [ ] Hosting deploy'u tamamlandı (Render → Events → *Deploy live*)
- [ ] Etiket atıldı ve GitHub Release yayınlandı: `v____`

## Sonra (15 dk içinde)

- [ ] `/api/health` → 200, `version` alanı yeni sürüm
- [ ] Duman testi: kayıt, giriş, tarif listeleme, öneri, öğün ekleme
- [ ] Loglarda yeni `error` yok
- [ ] Ekibe duyuruldu (sürüm + değişiklikler)

Sorun varsa → [rollback-plan.md](rollback-plan.md)
