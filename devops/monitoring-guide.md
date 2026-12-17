# Canlı Ortam İzleme Rehberi

> Sahibi: DevOps Engineer · Hafta 8. Plan için: [monitoring-plan.md](monitoring-plan.md)

## Günlük (2 dk)

1. **UptimeRobot** paneli: canlı API ve frontend yeşil mi? Son 24 saatte kesinti var mı?
2. **GitHub → Actions → Veritabanı Yedeği**: dünkü `production` yedeği yeşil mi?
3. **Render → tarif-api → Logs**: `"level":"error"` ara. Yeni bir hata tipi var mı?

## Haftalık (15 dk)

- [ ] Yanıt süresi ortalaması (UptimeRobot) < 2 sn
- [ ] Veritabanı disk kullanımı (bulut paneli) < %80
- [ ] Dependabot / `npm audit` uyarıları
- [ ] Bir yedeği lokal geçici DB'ye açıp kontrol et (ayda bir)
- [ ] Sonuçları retro'ya ekle

## Alarm gelince ne yapılır?

| Alarm | İlk kontrol | Olası çözüm |
|---|---|---|
| API down | Render → Events: deploy hatası mı? Logs: çöküyor mu? | Son deploy hatalıysa → [rollback-plan.md](rollback-plan.md) Seviye 1 |
| `db` keyword alarmı | Bulut MySQL paneli: servis çalışıyor mu, disk dolu mu? | Servisi yeniden başlat; şifre değiştiyse Render env güncelle |
| Frontend down | Render static site deploy durumu | Önceki deploy'a dön |
| Yedek başarısız | Actions logu: bağlantı mı, doğrulama mı? | Secret'ları kontrol et, elle tekrar çalıştır |
| Hata sayısı arttı | Logda `reqId` ile örnek istekleri bul | Trello kartı, gerekirse hotfix |

## Olay kaydı

Her kesinti veya ciddi hata için `docs/post-release-observation-report.md` → **Olaylar** tablosuna satır eklenir: ne zaman başladı, ne zaman fark edildi, ne yapıldı, ne zaman çözüldü, kalıcı önlem.

## Erişimler

| Panel | Birincil | Yedek kişi |
|---|---|---|
| Render | DevOps | Backend Dev 1 |
| Bulut MySQL | DevOps | Backend Dev 1 |
| UptimeRobot | DevOps | Backend Dev 1 |
| GitHub (admin) | DevOps | _[proje lideri]_ |
