# Yayın Öncesi Kontrol Listesi (ilk canlı yayın: v1.0.0)

> Sahibi: DevOps Engineer · Hafta 7

**Yayın adayı:** `v1.0.0-rc.__` · **Planlanan yayın:** ____ (tarih/saat) · **Sorumlu:** DevOps

## 1. Kapsam ve onaylar

- [ ] Yayın kapsamı kesin ([docs/release-scope.md](../docs/release-scope.md)), Stakeholder onayladı
- [ ] Kullanıcı kabul testi (UAT) tamamlandı, Tester raporu: `testing/uat-report.md`
- [ ] Açık **kritik** hata yok (`testing/release-blockers.md` boş)
- [ ] Yüksek öncelikli açık hatalar Stakeholder tarafından kabul edildi / ertelendi

## 2. Kod

- [ ] `develop` = yayın adayı; CI yeşil
- [ ] `npm audit` kritik/yüksek yok
- [ ] Gereksiz `console.log`, test kodu, örnek veri temizlendi
- [ ] Uygulama sürümü `1.0.0` (Node: `package.json` · Python: `FastAPI(version=...)`)

## 3. Canlı ortam hazır ([production-configuration-guide.md](production-configuration-guide.md))

- [ ] `recipe_app_prod` veritabanı ve kullanıcılar oluşturuldu, yetkiler kontrol edildi
- [ ] Şema "Veritabanı Şeması Uygula → production" ile kuruldu
- [ ] Başlangıç tarif verisi yüklendi (Data Analyst `ai-data/final/`), sayısı doğrulandı: ____ tarif
- [ ] Canlıda test kullanıcısı / örnek veri **yok**
- [ ] Render `tarif-api` ve `tarif-web` servisleri `main`'e bağlı, ortam değişkenleri girildi
- [ ] `JWT_SECRET`, DB şifreleri testten farklı
- [ ] GitHub `production` environment'ı korumalı (required reviewer)
- [ ] `PROD_DB_*` secret'ları girildi

## 4. Yedek ve geri dönüş

- [ ] İlk canlı veritabanı yedeği alındı ([initial-production-backup-report.md](initial-production-backup-report.md))
- [ ] Yedek geri yükleme ile doğrulandı (workflow özeti ✅)
- [ ] [rollback-plan.md](rollback-plan.md) ekiple gözden geçirildi, **test ortamında prova edildi**
- [ ] Rollback kararını verecek kişi belli: ____

## 5. İzleme

- [ ] UptimeRobot canlı API + frontend monitörleri hazır (yayından hemen sonra açılacak)
- [ ] Alarm e-postaları doğru kişilere gidiyor

## 6. İletişim

- [ ] Stakeholder'a yayın zamanı ve beklenen kesinti bildirildi (aşağıdaki şablon)
- [ ] Yayın sırasında ekipten kimlerin hazır olacağı belli (DevOps, Backend Dev 1, Frontend Dev 1, Tester)

### Stakeholder bildirimi şablonu

> **Konu:** Tarif Uygulaması v1.0.0 Yayın Planı
>
> Merhaba,
> Uygulamanın ilk sürümü **[tarih] [saat]**'te canlıya alınacaktır.
> - Beklenen süre: ~30 dakika. Bu sürede canlı adres kısa süreli erişilemez olabilir (ilk yayın olduğu için mevcut kullanıcı yoktur).
> - Yayın kapsamı: [release-scope.md bağlantısı]
> - Yayın sonrası duman testi tamamlanınca ayrıca bilgi verilecektir.
> - Sorun çıkarsa geri dönüş planımız hazırdır; karar [kişi] tarafından verilecektir.
>
> DevOps Engineer

## 7. Yayın günü sırası

| # | Adım | Sorumlu | Süre | ✓ |
|---|---|---|---|---|
| 1 | Son CI ve UAT kontrolü | DevOps + Tester | 10 dk | ☐ |
| 2 | Canlı DB yedeği (elle) | DevOps | 5 dk | ☐ |
| 3 | `develop → main` PR birleştir | DevOps | 2 dk | ☐ |
| 4 | Şema uygula (gerekirse) | DevOps | 2 dk | ☐ |
| 5 | Render deploy'larını izle | DevOps | 5 dk | ☐ |
| 6 | Health + duman testi | Tester + DevOps | 10 dk | ☐ |
| 7 | Etiket `v1.0.0` + GitHub Release | DevOps | 3 dk | ☐ |
| 8 | UptimeRobot'u aç, Stakeholder'a bildir | DevOps | 3 dk | ☐ |
