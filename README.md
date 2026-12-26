# LezzetAI — proje çalışma alanı

Bu klasör, mevcut proje dosyalarını koruyarak yeni bir başlangıç için kuruldu. Önceki klasörün geri alınabilir yedeği `C:\Users\Sude Bal\Documents\Codex\_backups\ai-yemek-uygulamasi-before-reset-2026-12-17` konumunda.

## Birleşik proje yapısı

- `backend/`: Çalıştırılabilir birleşik Node.js API. Backend 1’in API’si temel alınmış, Backend 2’nin öğün geçmişi güncelleme özelliği bu API’ye uyarlanmıştır. Favori ve hata işleme modüllerinde ana backend’in mevcut, uyumlu uygulamaları korunur.
- `frontend/`: HTML, CSS ve JavaScript ile hazırlanan, birleşik API’ye bağlanan kullanıcı arayüzü. Kurulum ve ekran bağlantıları için `frontend/README.md` dosyasına bakın.
- `frontend-ai/`: "Harmanla" adlı, React ile hazırlanmış alternatif arayüz prototipi (AI şef sohbeti, haftalık plan, market listesi). Şimdilik backend'e bağlı değildir. Ayrıntılar aşağıdaki "Alternatif arayüz (frontend-ai)" bölümünde.
- `data-analyst/`: Veri hazırlama, tarif etiketleri, besin verileri ve analiz teslimleri.
- `business-analyst-ui-ux/`: Kullanıcı hikâyeleri, kabul kriterleri ve ekran taslakları.
- `backend1/` ve `backend2/`: Takım arkadaşlarının özgün teslimleri ve kaynak dokümanları; birleşik `backend/` kopyasının yerine kullanılmaz.

## Kaynaklar

- `backend1/`: `agile-yemek-backend-main.zip` içindeki Backend 1 teslimi; kaynak klasör yapısı korunmuştur.
- `backend2/`: `feature/backend2` dalındaki Backend 2 katkı dosyaları ve ilgili şema/dokümanlar.
- `data-analyst/`: `yemek-tarifi-projesi.zip` içindeki veri analizi teslimi.
- `business-analyst-ui-ux/`: `proje-teslim.zip` içindeki BA ve UI/UX dokümanları ile SVG taslakları.

## Veri bağlantısı

Birleşik API’nin `backend/` klasöründe `npm run db:import-project` komutu, `data-analyst/` içindeki tarif, malzeme ve besin dosyalarını API veritabanına aktarmak için hazırdır. Kurulum adımları `backend/README.md` dosyasındadır. Önce `.env` dosyası ve MySQL veritabanı ayarlanmalıdır. Veriyi yeniden yükleme işlemi mevcut tarif kayıtlarına zarar verebileceğinden ayrıca `--replace` gerektirir.

Veri analizi teslimi için tek kaynak `data-analyst/` klasörüdür. Ayrı duran `yemek-tarifi-projesi/` kopyası 2026-12-19'da buraya birleştirilip kaldırıldı. 2026-12-26'da `yemek-tarifi-projesi.zip` teslimindeki güncellemeler de buraya alındı: 30 klasik tarif eklendi (toplam 3.350 tarif), malzeme ve alerjen sayıları güncellendi, `database/add_classic_recipes.sql`, `docs/data-analyst-kapsamli-rapor.md` ve `presentation/` altındaki rapor, sunum ve grafikler eklendi. Data Analyst yeni bir sürüm teslim ettiğinde içerik doğrudan `data-analyst/` üzerine kopyalanmalı, ardından backend'de `npm run db:import-project` yeniden çalıştırılmalı ve Harmanla için `node frontend-ai/scripts/sync-recipes.js` komutu verilmelidir.

Dolu bir veritabanına yeni tarifleri eklemek için `database/add_classic_recipes.sql` kullanılmamalıdır. Bu dosya backend'in `allergens`, `diet_type` ve `meal_type` sütunlarını doldurmaz. Alerjeni boş kalan tarif "alerjen içermez" sayılır ve alerjisi olan kullanıcıya önerilebilir. Doğru yol backend'deki `npm run db:import-project -- --replace` komutudur. Bu komut tüm tarifleri etiketleriyle yeniden yükler, ancak favorileri siler ve öğün kayıtlarının tarif bağlantısını koparır. Docker ve Render açılışındaki otomatik aktarım dolu veritabanını atladığı için yeni tarifler mevcut veritabanına kendiliğinden geçmez. `data-analyst/scripts/import_to_mysql.py` artık bağlantı bilgilerini koddan değil `.env` dosyasından okur (`data-analyst/.env.example` dosyasını `.env` olarak kopyalayın). Malzeme adlarındaki Türkçe karakter düzeltmeleri (`zeytinyagi` → `zeytinyağı` vb.) hem bu betikte hem de backend'in `npm run db:import-project` aktarımında (`backend/scripts/lib/recipeImporter.js`) aynı şekilde uygulanır.

## Öğün geçmişi

`GET/POST/DELETE /api/meals` uçlarına ek olarak giriş yapmış kullanıcı kendi öğün kaydını `PATCH /api/meals/:id` ile güncelleyebilir. Gövde alanları `mealType` (`kahvalti`, `ogle`, `aksam`, `ara_ogun`) ve/veya `portion` (0.1–10) şeklindedir. Porsiyon değişince kayıtlı kalori ve makrolar aynı oranla güncellenir.

## Frontend

Backend ve veritabanını hazırladıktan sonra `frontend/` içinde `python -m http.server 5173` çalıştırın ya da VS Code Live Server ile açın (5500). Tarayıcıda `http://localhost:5173` adresini açın. API adresi `frontend/js/config.js` içinde ortama göre seçilir: 5500/5173 portlarında `http://<makine>:3000/api`, canlıda ve Docker'da sitenin kendi adresindeki `/api`.

## Alternatif arayüz (frontend-ai)

`frontend-ai/`, ana arayüzden bağımsız bir prototiptir. React 18 ve Babel tarayıcıda yüklenir, derleme adımı yoktur.

- Çalıştırmak için `frontend-ai/` içinde `python -m http.server 5174` komutunu verin, ardından `http://localhost:5174` adresini açın. İnternet bağlantısı gerekir: React, Babel ve fontlar CDN'den, görseller Unsplash ve Wikimedia'dan gelir.
- Tarifler `data/recipes.json` dosyasından okunur (3.350 tarif). Data Analyst verisine yeni tarif eklendiğinde proje kökünde `node frontend-ai/scripts/sync-recipes.js` komutunu çalıştırın. Betik yalnızca yeni tarifleri sona ekler. Mevcut kayıtlar ve id'ler değişmez, böylece kullanıcıların favorileri ve planları bozulmaz. Giriş ekranı backend'e istek atmaz, yalnızca arayüzü gösterir. AI şef yanıtları `js/data.js` içindeki kurallarla üretilir. Favoriler, market listesi, haftalık plan ve notlar tarayıcının localStorage'ında saklanır.
- Backend'e bağlamak için hazır şablon `js/data.js` içindeki `API_CONFIG` nesnesidir; henüz kullanılmıyor.
- Vercel'de yayınlamak için projenin **Root Directory** ayarı `frontend-ai` yapılır (Framework Preset: Other, build komutu yok). Güvenlik başlıkları `frontend-ai/vercel.json` dosyasındadır. CSP, unpkg'den gelen React/Babel'e, Babel'in sayfaya eklediği satır içi script'lere, Google Fonts'a ve Unsplash/Wikimedia/Pexels görsellerine izin verir. React ve Babel sürümleri `index.html` içinde sabitlenmiştir. `scripts/` klasörü ve görsel önbellekleri `.vercelignore` ile siteye çıkmaz.
- Docker kurulumuna dahil değildir. `docker compose` hâlâ `frontend/` (Kıvam) arayüzünü sunar.
- `scripts/fetch-images.js` görselleri Pexels'tan çeker ve `PEXELS_API_KEY` ortam değişkeni ister. Anahtarı koda yazmayın.

## Docker ile çalıştırma / canlıya alma

MySQL 8.4, backend API ve frontend (Nginx) `docker-compose.yml` ile tek komutla kalkar. Nginx statik sayfaları sunar ve `/api` isteklerini backend'e iletir; böylece tarayıcı tek adres görür, CORS ayarı gerekmez.

1. `.env.example` dosyasını `.env` olarak kopyalayın ve şifreleri/`JWT_SECRET`'ı rastgele değerlerle doldurun (eksik değerde compose başlamadan hata verir).
2. `docker compose up -d --build`
3. `http://localhost:8080` adresini açın. `docker compose ps` üç servisi de `healthy` göstermelidir.

Backend konteyneri her açılışta tabloları kurar (var olanlara dokunmaz) ve veritabanı boşsa `data-analyst/` verisini aktarır; dolu veritabanında aktarımı atlar. Veriler `lezzetai_db-data` biriminde kalıcıdır. `docker compose down` veriyi korur, `docker compose down -v` siler.

Canlı sunucuda aynı adımlar uygulanır; ek olarak `.env` içinde `PUBLIC_URL` sitenin gerçek adresi yapılmalı ve sunucunun önüne HTTPS sağlayan bir katman (Caddy, Nginx + Let's Encrypt ya da barındırma platformunun TLS'i) konmalıdır. Kayıtlar için `docker compose logs -f backend`.

## Ücretsiz yayın (Vercel + Render + TiDB Cloud)

Kart gerektirmeyen ücretsiz planlarla üç parça ayrı yerlerde çalışır:

| Parça | Nerede | Not |
|---|---|---|
| Frontend | Vercel | Statik dosyalar; `/api` istekleri `frontend/vercel.json` ile Render'a yönlendirilir (tarayıcı tek adres görür, CORS/CSP değişmez) |
| Backend | Render (free, Docker) | `render.yaml`; 15 dk istek gelmezse uyur, ilk istekte ~1 dk'da açılır |
| Veritabanı | TiDB Cloud Starter | MySQL uyumlu, 5 GB; yalnızca TLS ile bağlanılır (`DB_SSL=true`) |

Ön koşul: bu klasör bir GitHub reposunun **kökü** olmalı (`render.yaml` repo kökünde durmalı). `.env` dosyaları `.gitignore` ile dışarıda kalır.

**1. Veritabanı (TiDB Cloud)**
1. tidbcloud.com'da hesap açın, **Starter** küme oluşturun; bölge olarak **AWS Frankfurt (eu-central-1)** seçin (Render ile aynı bölge).
2. Kümenin SQL Editor'ünde: `CREATE DATABASE recipe_app_db;`
3. **Connect** penceresinde şifre üretin; *host*, *user* (`xxxx.root` biçiminde) ve *password* değerlerini bir kenara not edin. Port 4000'dir.

**2. Backend (Render)**
1. render.com > **New + > Blueprint** > GitHub reposunu seçin. `render.yaml` okunur.
2. İstenen `DB_HOST`, `DB_USER`, `DB_PASSWORD` alanlarına TiDB değerlerini girin, **Apply**. `JWT_SECRET`'ı Render kendisi üretir.
3. İlk açılışta tablolar kurulur ve 3.350 tarif aktarılır (birkaç dakika). Loglarda `✓` satırlarını görün; sonra `https://lezzetai-api.onrender.com/api/health` `ok` dönmelidir.
4. Servis adresi farklıysa (ad alınmışsa Render ek getirir) `frontend/vercel.json` içindeki `destination` adresini onunla değiştirip push edin.

**3. Frontend (Vercel)**
1. vercel.com > **Add New > Project** > aynı repo. **Root Directory: `frontend`**, Framework Preset: **Other**, build komutu yok.
2. Deploy bitince `https://<proje>.vercel.app` açılır.
3. (İsteğe bağlı) Render'da `CORS_ORIGIN` ortam değişkenine bu adresi yazın.

Sonrasında her `git push` iki servisi de otomatik yeniden yayınlar. Uyku nedeniyle sunumdan birkaç dakika önce siteyi bir kez açın; ilk istek zaman aşımına düşerse sayfayı yenileyin.

## Güvenlik notları

- `JWT_SECRET` rastgele olmalıdır; backend `.env.example` içindeki örnek değerlerle (`buraya…`) başlamayı reddeder. Anahtar sızarsa değiştirin: tüm oturumlar düşer, kullanıcılar yeniden giriş yapar.
- `TRUST_PROXY` yalnızca backend bir ters proxy (Nginx) arkasındayken `1` yapılır; Docker kurulumunda `1`, Render'da `true` (istek Vercel + Render proxy'lerinden geçtiği için). Render'da bilinen sınır: `onrender.com` adresine doğrudan istek atan biri bu başlıkla giriş deneme sınırını aşabilir; okul projesi için kabul edilebilir, gerçek üründe backend yalnızca proxy'den erişilebilir yapılmalıdır. Backend doğrudan internete açıksa boş bırakın, aksi halde giriş deneme sınırı sahte `X-Forwarded-For` başlığıyla aşılabilir.
- İstek sınırları: giriş/kayıt 15 dakikada IP başına 20, tüm API dakikada IP başına 300 (`API_RATE_LIMIT`).
- Nginx sıkı bir Content-Security-Policy gönderir: yalnızca sitenin kendi script/stil dosyaları çalışır. Frontend'e harici script, font veya inline `<script>`/`style="..."` eklenirse `frontend/nginx.conf` ve `frontend/vercel.json` içindeki politika da güncellenmelidir.
- Canlıda HTTPS zorunludur; HSTS başlığı TLS'i sonlandıran katmanda (Caddy/Nginx/platform) açılmalıdır.
- Yerel geliştirmede MySQL yalnızca `127.0.0.1` üzerinden dinlemelidir (XAMPP `my.ini` → `bind-address=127.0.0.1`).
