# Entegrasyon Kontrol Listesi

> Sahibi: DevOps Engineer · Hafta 3
> Her sprint sonunda `develop → main` birleştirmesinden önce test ortamında uygulanır.

**Sürüm:** `v0.__.0` · **Tarih:** ____ · **Kontrol eden:** ____

## 1. Kod ve CI

- [ ] Sprint'e ait tüm PR'lar `develop`'a birleşti, açık PR yok (ya da bilinçli ertelendi)
- [ ] `develop` üzerinde CI yeşil
- [ ] `schema-order.txt` güncel, CI şemayı boş veritabanına sorunsuz kurdu
- [ ] `.env.example` güncel, yeni değişkenler test ortamına eklendi

## 2. Backend ↔ Veritabanı

- [ ] Test ortamında backend çalışıyor: `GET /api/health` → 200
- [ ] Health cevabı veritabanı bağlantısını başarılı gösteriyor
- [ ] Yeni tablolar test veritabanında oluştu
- [ ] Türkçe karakterli veri doğru kaydedilip okunuyor

## 3. Frontend ↔ Backend

- [ ] Frontend test API adresini kullanıyor (`js/config.js`)
- [ ] Tarayıcı konsolunda CORS hatası yok
- [ ] Kayıt → giriş → token ile korumalı istek çalışıyor
- [ ] Hata durumunda kullanıcıya anlaşılır mesaj görünüyor (API kapalıyken de)

## 4. Uçtan uca akışlar (sprint'te var olanlar)

| Akış | Sonuç | Not |
|---|---|---|
| Kayıt ol | ☐ | |
| Giriş yap / çıkış yap | ☐ | |
| Tarif listele / ara / detay | ☐ | |
| AI tarif önerisi al | ☐ | |
| Profil ve tercih güncelle | ☐ | |
| Öğün ekle / sil, günlük kalori | ☐ | |
| Favori ekle / çıkar | ☐ | |

## 5. Sürüm

- [ ] Postman koleksiyonu test ortamında çalıştı (Runner, hepsi geçti)
- [ ] Tester onayı alındı
- [ ] Sürüm notu hazırlandı ([versioning-policy.md](versioning-policy.md))
- [ ] `develop → main` PR'ı açıldı ve birleştirildi
- [ ] Etiket atıldı: `v0.__.0`

## Sorunlar

| Sorun | Sorumlu | Trello | Durum |
|---|---|---|---|
| | | | |
