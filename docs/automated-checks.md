# Otomatik Kontroller (GitHub Actions)

> Sahibi: DevOps Engineer · Hafta 5

## Workflow'lar

| Dosya | Ne zaman çalışır | Ne yapar |
|---|---|---|
| `.github/workflows/project-check.yml` | `main`/`develop`'a her push ve PR'da | Gizli bilgi taraması, şema kurulumu, backend başlatma, frontend ve Python kontrolü |
| `.github/workflows/db-backup.yml` | Her gün 03:00 (TR) + elle | Test/canlı veritabanı yedeği ([backup-plan.md](../devops/backup-plan.md)) |
| `.github/workflows/db-migrate.yml` | Sadece elle | Şemayı test veya canlı veritabanına uygular |

## project-check.yml işleri

| İş | Kontrol | Kırmızı olursa |
|---|---|---|
| **Gizli bilgi taraması** | Repoda `.env` var mı? gitleaks ile şifre/token/anahtar araması (tüm geçmiş) | Gizli bilgiyi kaldır **ve DevOps'a haber ver**: şifre değiştirilmeli |
| **Veritabanı şeması + backend** | 1) `schema-order.txt`'deki SQL'leri boş MySQL 8.4'e kurar 2) Backend dilini algılar (`package.json` → Node, `requirements.txt`/`pyproject.toml` → Python) 3) **Node:** `npm ci` → `npm run lint` (varsa) → `npm test` (varsa) → `npm start` · **Python:** `pip install -r requirements.txt` → `pytest` (`backend/tests/` varsa) → `uvicorn` 4) 60 sn içinde `GET /api/health` → 200 bekler | Log çıktısına bak: SQL hatası, eksik bağımlılık, başlamayan sunucu |
| **Frontend dosya kontrolü** | `devops/scripts/check-frontend.mjs`: kırık yerel bağlantı (src/href/url), JS söz dizimi hatası. Eksik `lang`/`title`/`viewport`/`alt` **uyarı** olarak gösterilir | PR'daki "Files changed" sekmesinde hata satırı işaretlidir |
| **Python söz dizimi + script testleri** | Repodaki tüm `.py` dosyalarını `py_compile` ile derler, ardından `scripts/test_*.py` dosyalarını çalıştırır (şu an `test_recommender.py`) | Söz dizimi hatasını / başarısız testi düzelt |
| **Hata bildirimi** | Push sonrası bir iş kırmızıysa Discord kanalına mesaj atar | — |

Henüz `backend/` veya `frontend/` yoksa ilgili adımlar **atlanır** (not olarak görünür), CI kırılmaz.

## Backend ekibinden beklenenler

- **Node ise:** `backend/package.json` içinde `start` scripti; `package-lock.json` commit'lenir.
- **Python ise:** `backend/requirements.txt` (fastapi, uvicorn dahil); uygulama `backend/app/main.py` → `app` (veya `backend/main.py` → `app`). Başka bir yerdeyse GitHub → Settings → Secrets and variables → Actions → **Variables** → `APP_MODULE` (örn. `src.server:app`). Testler `backend/tests/` altına pytest ile yazılır.
- Uygulama `PORT` ortam değişkenini dinler ve `GET /api/health` → 200 döner.
- DB bilgileri `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD`, `DB_NAME` değişkenlerinden okunur.
- Node'da test yazılırsa `npm test` ile çalışır. `npm init`'in koyduğu varsayılan "no test specified" scripti otomatik atlanır.

## Lokalde aynı kontrolleri çalıştırma

```bash
node devops/scripts/check-frontend.mjs frontend      # frontend kontrolü
docker compose down -v && docker compose up -d db    # şema boş DB'ye kuruluyor mu?
docker compose logs db | grep db-init
cd backend && npm test && npm start                  # backend (Node)
cd backend && python -m pytest && uvicorn app.main:app --port 3000   # backend (Python)
python scripts/test_recommender.py                  # veri/AI testi (repo kökünden)
```

## Başarısız kontrollerde bilgilendirme

1. **E-posta (otomatik):** GitHub, push'u yapan kişiye başarısız workflow için e-posta gönderir. Ayar: GitHub → Settings → Notifications → Actions → *Only notify for failed workflows*.
2. **PR ekranı:** Kırmızı ✗ işareti; dal koruması sayesinde CI yeşil olmadan birleştirme yapılamaz.
3. **Discord (isteğe bağlı):** Ekip Discord kanalında *Kanal Ayarları → Entegrasyonlar → Webhook oluştur* → URL'yi GitHub → Settings → Secrets → `DISCORD_WEBHOOK_URL` olarak ekle. `main`/`develop`'a yapılan push'ta kontrol kırılırsa kanala mesaj düşer.
4. **Sorumluluk:** CI'ı kıran kişi düzeltir. 1 gün içinde düzelmezse Trello'da kart açılır, DevOps etiketlenir.

## Dal korumasına ekleme

GitHub → Settings → Rules → Rulesets → `main` ve `develop` → *Require status checks to pass*:
`Gizli bilgi taraması`, `Veritabanı şeması + backend başlatma`, `Frontend dosya kontrolü`, `Python söz dizimi (AI / veri scriptleri)`
