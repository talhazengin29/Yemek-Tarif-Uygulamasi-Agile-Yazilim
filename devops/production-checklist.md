# Canlı Ortam Kontrol Listesi

> Sahibi: DevOps Engineer · Hafta 8 · Yayın günü ve sonrasında uygulanır.

**Sürüm:** `v1.0.0` · **Tarih:** ____ · **Kontrol eden:** ____

## Altyapı

- [ ] Canlı backend çalışıyor: `/api/health` → `{"status":"ok","db":"ok","version":"1.0.0"}`
- [ ] Canlı MySQL bağlantısı doğrulandı (health `db: ok` + Workbench SSL bağlantısı)
- [ ] Frontend canlı API'ye bağlanıyor (DevTools → Network → istek adresleri canlı)
- [ ] HTTPS her iki adreste de çalışıyor
- [ ] CORS sadece canlı frontend'e izin veriyor (başka origin'den istek reddediliyor)
- [ ] `NODE_ENV=production`, `LOG_LEVEL=info`
- [ ] Hata cevaplarında stack trace görünmüyor

## Kullanıcı akışları (canlıda)

| Akış | Masaüstü | Mobil | Not |
|---|---|---|---|
| Kayıt ol | ☐ | ☐ | |
| Giriş / çıkış | ☐ | ☐ | |
| Profil ve tercih güncelleme | ☐ | ☐ | |
| Tarif arama / listeleme / detay | ☐ | ☐ | |
| AI öneri alma | ☐ | ☐ | |
| Öğün ekleme / silme, günlük kalori | ☐ | ☐ | |
| Favori ekleme / çıkarma | ☐ | ☐ | |

> Canlıda test için açılan hesaplar ve veriler kontrol sonrası silinir.

## Operasyon

- [ ] Canlı hata kayıtları incelendi: `error` sayısı ____
- [ ] İlk canlı yedeği doğrulandı (yayın sonrası otomatik yedek #____ yeşil)
- [ ] UptimeRobot monitörleri aktif, test alarmı alındı
- [ ] Rollback planı ekiple paylaşıldı ([rollback-plan.md](rollback-plan.md))
- [ ] Render ve veritabanı panellerine erişimi olan 2. kişi belirlendi
- [ ] Etiket `v1.0.0` ve GitHub Release yayınlandı
