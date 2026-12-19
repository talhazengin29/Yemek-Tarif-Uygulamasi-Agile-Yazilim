# Frontend yapısı ve akışlar

Ana sayfa `index.html`; diğer ekranlar `pages/` içindedir. `js/app.js` sayfanın modülünü yükler. Ortak başlık, mobil menü, kartlar, alanlar, yüklenme ve hata görünümleri yeniden kullanılır.

## Akışlar

- Ana sayfa → malzeme ekle → öneriler → tarif detayı.
- Tarifler → arama / kategori / kalori filtresi → detay → favori, bağlantı kopyalama veya öğün ekleme.
- Kayıt / giriş → profil → beslenme ve alerji tercihleri → öneriler.
- Kalori takibi → öğün ekle → günlük özet / geçmiş → düzenle veya sil.
- Tarif detayı → eksikleri market listesine ekle → alınanları işaretle.
- Mutfak yardımcısı → hazır mutfak notu veya malzemeye göre öneri.

## Tasarım

UI/UX teslimindeki turuncu `#FF9800`, krem ve yuvarlak kart yaklaşımı kullanıldı. Geniş ekranda üst menü, dar ekranda alt menü bulunur. Klavye odağı, etiketli alanlar, yükleniyor, boş ve hata durumları ortak bileşenlerdir.

