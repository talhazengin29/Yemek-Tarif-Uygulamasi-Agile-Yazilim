# Geliştirme Ortamı Kurulumu

> Sahibi: DevOps Engineer · Hafta 2
> Hedef: Ekipteki herkes projeyi **30 dakika içinde** kendi bilgisayarında çalıştırabilmeli.

## 1. Gerekli araçlar

| Araç | Sürüm | Kim için | Not |
|---|---|---|---|
| Git | 2.40+ | Herkes | Windows: "Git for Windows" (Git Bash dahil) |
| Visual Studio Code | güncel | Herkes | Eklentiler: ESLint, EditorConfig, Live Server |
| Node.js | **24 LTS** | Frontend, DevOps; backend Node seçilirse Backend | `node -v` → `v24.x` |
| Docker Desktop | güncel | Backend, DevOps (önerilen) | MySQL'i tek komutla kurar |
| MySQL | **8.4** | Docker kullanmayanlar | Docker yoksa MySQL Installer ile kur |
| MySQL Workbench | 8.x | Backend, Data | Veritabanını görmek için |
| Postman | güncel | Backend, Test | `testing/postman/` koleksiyonu |
| Python | **3.12** (3.11+ çalışır) | Data Analyst; backend Python seçilirse Backend | `python --version` |

## 2. Projeyi indir

```bash
git clone <repo-url>
cd <repo-klasoru>
git checkout develop
```

## 3. Ortam değişkenleri

```bash
cp .env.example .env
```

`.env` içindeki `DB_PASSWORD`, `MYSQL_ROOT_PASSWORD` ve `JWT_SECRET` değerlerini değiştir. Değişkenlerin anlamı: [environment-variables.md](environment-variables.md)

## 4. Veritabanı

### Seçenek A: Docker (önerilen)

```bash
docker compose up -d db          # MySQL 8.4 başlar
docker compose ps                # STATUS: healthy olmalı
docker compose logs db           # [db-init] satırları şemanın kurulduğunu gösterir
```

- İlk açılışta `database/schema-order.txt` içindeki SQL dosyaları otomatik çalışır.
- `.env` içindeki `DB_NAME` veritabanı ile `DB_USER`/`DB_PASSWORD` kullanıcısı otomatik oluşur.
- Şemayı sıfırdan kurmak için (**tüm lokal veri silinir**): `docker compose down -v && docker compose up -d db`

### Seçenek B: Docker olmadan (MySQL Installer)

[database/development-database-guide.md](../database/development-database-guide.md) içindeki "Docker olmadan kurulum" adımlarını uygula.

### Workbench ile bağlanma

`+` → Connection Name: `tarif-lokal` · Hostname: `127.0.0.1` · Port: `3306` · Username: `.env`'deki `DB_USER` · Password: `DB_PASSWORD`

## 5. Backend

> Backend dili henüz ekip kararı bekliyor. CI ikisini de otomatik algılar:
> `backend/package.json` varsa **Node**, `backend/requirements.txt` varsa **Python**. `.env` içindeki `BACKEND_RUNTIME` de aynı seçime ayarlanmalı (Docker imajı buna göre seçilir).

**Node ise:**

```bash
cd backend
npm install
npm run dev        # veya: npm start
```

**Python (FastAPI) ise:**

```bash
cd backend
python -m venv .venv
# Windows: .venv\Scripts\activate    ·    macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload --port 3000
```

Kontrol: tarayıcıda `http://localhost:3000/api/health` → `200` cevabı.

> **Backend ekibiyle anlaşma (CI ve Docker buna göre kuruldu):**
> - Node: `package.json` içinde `start` (ve tercihen `dev`) scripti olmalı.
> - Python: `requirements.txt` içinde `fastapi` ve `uvicorn` olmalı; uygulama nesnesi `backend/app/main.py` içinde `app` adıyla (veya `backend/main.py`) durmalı. Farklıysa `.env`'de ve GitHub repo değişkeninde `APP_MODULE` ayarlanır.
> - Uygulama `PORT` ortam değişkenindeki portu dinlemeli.
> - `GET /api/health` → `200` dönmeli; mümkünse veritabanına `SELECT 1` atıp sonucu da göstermeli.
> - Veritabanı bilgisi sadece `DB_*` değişkenlerinden okunmalı.

## 6. Frontend

Seçeneklerden biri:
- VS Code **Live Server**: `frontend/index.html` → sağ tık → *Open with Live Server*
- `npx serve frontend -l 8080`
- Docker: `docker compose --profile full up -d frontend` → `http://localhost:8080`

API adresi `frontend/js/config.js` içinden okunur (bkz. [environment-variables.md](environment-variables.md#frontend-api-adresi)).

## 7. Hepsini Docker ile çalıştırma (isteğe bağlı)

```bash
docker compose --profile full up -d --build
```

| Servis | Adres |
|---|---|
| Backend | http://localhost:3000 |
| Frontend | http://localhost:8080 |
| MySQL | 127.0.0.1:3306 |

## 8. Sık karşılaşılan sorunlar

| Belirti | Sebep / Çözüm |
|---|---|
| `port is already allocated` (3306) | Bilgisayarda başka MySQL çalışıyor. `.env`'de `DB_PORT=3307` yap, compose'u yeniden başlat |
| `ER_ACCESS_DENIED_ERROR` | `.env`'deki şifre, volume ilk oluşturulduğundaki şifreden farklı. `docker compose down -v` ile sıfırla |
| `[db-init] HATA: ... bulunamadı` | `schema-order.txt`'de olan bir dosya repoda yok. Dosya adını kontrol et |
| Şema değişti ama tablolar eski | initdb yalnızca boş volume'da çalışır. `docker compose down -v && docker compose up -d db` |
| `bad interpreter: /bin/bash^M` | Script CRLF kaydedilmiş. `.gitattributes` bunu önler; dosyayı LF olarak kaydet |
| `docker: command not found` | Docker Desktop açık değil veya kurulu değil |
| Türkçe karakterler `?` görünüyor | Tablo/bağlantı `utf8mb4` değil. SQL'de `DEFAULT CHARSET=utf8mb4` kullan |

Sorun çözülmezse: Trello'da kart aç, **Blocked** etiketi ekle, DevOps'u etiketle.
