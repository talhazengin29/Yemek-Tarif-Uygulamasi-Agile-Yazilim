# Geliştirme Ortamı Kontrol Listesi

> Sahibi: DevOps Engineer · Hafta 2
> Her ekip üyesi kendi satırını doldurur. Hepsi ✅ olunca Hafta 2 tamam.

## Kişisel kontrol (her üye)

- [ ] Git kurulu, `git config user.name` / `user.email` ayarlı
- [ ] Repo klonlandı, `develop` dalı çekildi
- [ ] Kendi dalını açıp PR oluşturabildi
- [ ] `.env` oluşturuldu (`.env.example`'dan), git status'ta görünmüyor
- [ ] (Backend/DevOps) Node.js 24 LTS kurulu (backend Node ise)
- [ ] (Backend/Data) Python 3.12 kurulu (backend Python ise + veri scriptleri için)
- [ ] (Backend/DevOps) MySQL çalışıyor (Docker veya lokal kurulum)
- [ ] (Backend/DevOps) Workbench ile `recipe_app_db`'e bağlanabildi
- [ ] (Backend) `npm run dev` çalışıyor, `/api/health` 200 dönüyor
- [ ] (Frontend) `frontend/index.html` tarayıcıda açılıyor
- [ ] (Frontend) Frontend lokal backend'den veri çekebiliyor
- [ ] (Data) Python ortamı kurulu, veri scriptleri çalışıyor

## Ekip durumu

| Üye | Rol | Git/Repo | .env | Node | MySQL | Backend çalışıyor | Frontend çalışıyor | Sorun |
|---|---|---|---|---|---|---|---|---|
| | Backend Dev 1 | | | | | | | |
| | Backend Dev 2 | | | | | | | |
| | Frontend Dev 1 | | | | | | | |
| | Frontend Dev 2 | | | | | | | |
| | Data Analyst 1 | | | — | | — | — | |
| | Data Analyst 2 | | | — | | — | — | |
| | UI/UX | | — | — | — | — | | |
| | Tester | | | | | | | |
| | DevOps | | | | | | | |

## Ortam doğrulaması (DevOps)

- [ ] Backend ve frontend aynı anda lokalde birlikte çalışıyor (frontend → backend isteği başarılı)
- [ ] Backend veritabanına bağlanıyor (`/api/health` DB durumunu gösteriyor)
- [ ] `docker compose down -v && docker compose up -d db` sonrası şema otomatik kuruluyor
- [ ] Türkçe karakterli kayıt eklenip doğru okunuyor (utf8mb4)

## Çözülen kurulum sorunları

| Tarih | Kişi | Sorun | Çözüm |
|---|---|---|---|
| | | | |
