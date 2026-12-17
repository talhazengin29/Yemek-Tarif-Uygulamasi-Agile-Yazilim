# Test Ortamı Kontrol Listesi

> Sahibi: DevOps Engineer · Hafta 4

**Tarih:** ____ · **Kontrol eden:** ____ · **develop commit:** ____

## Kurulum

- [ ] Test MySQL oluşturuldu, SSL ile bağlanılabiliyor
- [ ] `recipe_app_test` veritabanı ve `tarif_test_app` kullanıcısı oluşturuldu (root/admin uygulamada kullanılmıyor)
- [ ] Test veritabanı geliştirme veritabanından ayrı (farklı sunucu veya farklı veritabanı + kullanıcı)
- [ ] GitHub Secrets'a `TEST_DB_*` eklendi
- [ ] Şema "Veritabanı Şeması Uygula" workflow'u ile kuruldu
- [ ] Test backend `develop`'tan otomatik deploy oluyor
- [ ] Test frontend `develop`'tan otomatik deploy oluyor
- [ ] Ortam değişkenleri girildi; `JWT_SECRET` lokal ile farklı
- [ ] `CORS_ORIGIN` yalnızca test frontend adresi

## Çalışma kontrolü

- [ ] `GET /api/health` → 200 ve DB bağlantısı OK
- [ ] Frontend açılıyor, konsolda hata yok
- [ ] Frontend → backend isteği başarılı (CORS hatası yok)
- [ ] Postman koleksiyonu **Test** ortamıyla çalıştı
- [ ] Kayıt → giriş akışı test ortamında çalıştı
- [ ] Tarif listeleme test verisiyle çalıştı
- [ ] Türkçe karakterli kayıt doğru görüntüleniyor

## Erişim ve güvenlik

- [ ] Erişim bilgileri dokümanlarda/sohbetlerde paylaşılmadı
- [ ] Test ortamı adresleri ekiple paylaşıldı ([test-environment-guide.md](../docs/test-environment-guide.md))
- [ ] Tester ve Stakeholder test adresine erişebildi

## Sonuç

- [ ] Test ortamı hazır. Ekibe duyuruldu: ____ (tarih)
