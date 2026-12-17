# İzleme (Monitoring) Planı

> Sahibi: DevOps Engineer · Hafta 6. Canlı ortamın işletimi için Hafta 8'de [monitoring-guide.md](monitoring-guide.md) yazılır.

## Neyi izliyoruz?

| # | Ne | Nasıl | Sıklık | Alarm |
|---|---|---|---|---|
| 1 | API ayakta mı? | `GET /api/health` → 200 (UptimeRobot) | 5 dk | 2 başarısız kontrol → e-posta (DevOps + Backend Dev 1) |
| 2 | Frontend açılıyor mu? | Ana sayfa → 200 (UptimeRobot) | 5 dk | e-posta |
| 3 | Veritabanı bağlantısı | Health cevabındaki `db` alanı (UptimeRobot "keyword" kontrolü: `"db":"ok"`) | 5 dk | e-posta |
| 4 | Sunucu hataları | Hosting loglarında `"level":"error"` | Günlük göz atma | Aynı hata >10/gün → Trello kartı |
| 5 | Yedekler | Actions → Veritabanı Yedeği son çalıştırma yeşil mi? | Günlük (otomatik e-posta) | Başarısız → GitHub e-postası |
| 6 | CI | `develop`/`main` kontrolleri | Her push | GitHub e-postası + Discord |
| 7 | Veritabanı doluluk | Bulut panelindeki disk kullanımı | Haftalık | %80 üstü → temizlik/plan |
| 8 | Bağımlılık açıkları | Dependabot uyarıları | Haftalık | Kritik → aynı sprintte düzelt |
| 9 | Yanıt süresi | UptimeRobot yanıt süresi grafiği | Haftalık | Ortalama >2 sn → incele |

> Ücretsiz backend 15 dk kullanılmazsa uyur. UptimeRobot'un 5 dakikalık kontrolü onu uyanık tutar; bu yan etki demo için faydalıdır. ⚠️ Hosting'in kullanım saati limitine dikkat edin.

## Health endpoint sözleşmesi (Backend ile)

```http
GET /api/health
200 OK
{ "status": "ok", "db": "ok", "version": "1.0.0", "uptime": 1234 }
```

- Veritabanı erişilemiyorsa `503` ve `"db": "error"` döner.
- Kimlik doğrulama gerektirmez, gizli bilgi göstermez.
- `version` değeri `package.json`'dan (Node) veya uygulamadaki `__version__`/`FastAPI(version=...)` değerinden (Python) okunur; deploy sonrası hangi sürümün çalıştığı buradan görülür.

## Kurulum (Hafta 6: test ortamı, Hafta 8: canlı ortam)

1. uptimerobot.com → ücretsiz hesap (ekip e-postası).
2. *Add New Monitor* → HTTP(s) → `https://<test-api>/api/health` → 5 dk.
3. *Keyword* monitörü → aynı adres, keyword `"db":"ok"`.
4. Alert contacts: DevOps + Backend Dev 1.
5. (İsteğe bağlı) Public status page → Stakeholder'la paylaş.

## Haftalık kontrol rutini (DevOps, her pazartesi)

- [ ] UptimeRobot: geçen hafta kesinti var mı? Varsa sebebi yazıldı mı?
- [ ] Son 7 yedek yeşil mi?
- [ ] Loglarda tekrarlayan `error` var mı?
- [ ] Dependabot uyarısı var mı?
- [ ] Veritabanı disk kullanımı?

Sonuçlar sprint retrospektifine eklenir.
