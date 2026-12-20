# LezzetAI frontend

HTML, CSS ve JavaScript modülleriyle hazırlanan arayüz. Çalışan ana API projenin `backend/` klasöründedir. Arayüz, API'nin `/api` yollarını kullanır; veriler gerçek backend'den gelir.

## Çalıştırma

1. Proje kökündeki `backend/README.md` adımlarına göre MySQL ve backend'i hazırlayın. API varsayılan olarak `http://localhost:3000` adresindedir.
2. `frontend/` klasöründe `python -m http.server 5173` çalıştırın.
3. Tarayıcıda `http://localhost:5173` adresini açın.

`js/config.js` API adresini ortama göre seçer: 5500 (Live Server) ve 5173 portlarında `http://<makine>:3000/api`, diğer her yerde (Docker, canlı) sitenin kendi adresindeki `/api`. Docker kurulumunda bu yol `nginx.conf` ile backend'e iletilir. Frontend ve API farklı alan adlarında yayınlanacaksa `config.js` içindeki `PRODUCTION_API_BASE` değerini tam API adresiyle değiştirin. HTML dosyalarını doğrudan çift tıklamak yerine HTTP üzerinden açın.

## Yapı

- `index.html`, `pages/`: Ana sayfa ve kullanıcı ekranları.
- `css/`: Ortak görünüm, bileşenler, formlar ve uyumlu yerleşim.
- `js/api-service.js`: API yanıtları ve oturum bağlantısı.
- `js/pages/`: Ekranların işlevleri; `js/` altında ortak bileşenler ve araçlar.
- `assets/`: Yerel mutfak illüstrasyonu.
- `docs/`: Ekran akışları ve teslim rehberi.

## Bağlantılar ve sınırlar

Tarifler, öneriler, profil, favoriler, kayıt, giriş ve öğünler mevcut API'ye bağlıdır. Tarif API'si görsel adresi döndürmediği için kartlarda yerel dekoratif çizimler kullanılır. Mutfak yardımcısı malzeme öneri API'sini ve sınırlı yerel mutfak notlarını kullanır; mevcut backend'de genel sohbet API'si yoktur. Market listesi ve malzeme listesi bu tarayıcıda saklanır. Oturum sekme boyunca saklanır.

Canlı yayın, gerçek kullanıcı geri bildirimi ve tarayıcı/cihaz kontrolleri ayrıca yapılmalıdır; bunların yapılmış olduğu iddia edilmez.


## Kıvam teması

Marka görünümü `css/kivam-theme.css` dosyasındadır ve `css/main.css` içinde en son yüklenir: renkler, başlık stili ve ana sayfa bandı buradan değişir, sayfa düzeni diğer CSS dosyalarında kalır. Logo `assets/kivam-logo.svg`, sekme simgesi `assets/kivam-simge.svg`.

Ana sayfa fotoğrafı (`assets/gunun-makarnasi.jpg`) [Unsplash](https://images.unsplash.com/photo-1551183053-bf91a1d81141) kaynaklıdır (Unsplash lisansı).
