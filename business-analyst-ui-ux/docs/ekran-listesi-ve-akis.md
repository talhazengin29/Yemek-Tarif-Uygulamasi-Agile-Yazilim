# Ekran Listesi ve Kullanıcı Akışı

**Proje:** AI Destekli Akıllı Yemek Uygulaması
**Hazırlayan:** Ayşegül Akman (UI/UX Designer)

## 1. Ekran Listesi

| No | Ekran | Amaç | Durum |
|---|---|---|---|
| 1 | Ana Sayfa | Malzeme arama ve öne çıkan tarifler | Figma'da hazır |
| 2 | Malzeme Girişi | Evdeki malzemeleri etiket olarak ekleme | Figma'da hazır |
| 3 | Tarif Sonuçları | Uygun tarifleri kartlarla listeleme | Figma'da hazır |
| 4 | Tarif Detayı | Malzemeler ve numaralı yapılış adımları | Figma'da hazır |
| 5 | Sohbet Asistanı | Yapay zeka ile tarif önerisi ve soru-cevap | Figma'da hazır |
| 6 | Market | Eksik malzemeler için alışveriş listesi | Figma'da hazır |
| 7 | Giriş | E-posta ve şifre ile giriş | Tasarlanacak |
| 8 | Kayıt | Hesap oluşturma | Tasarlanacak |
| 9 | Profil | Alerji ve beslenme tercihleri | Tasarlanacak |
| 10 | Kalori Takibi | Öğün ekleme, günlük toplam kalori | Tasarlanacak |
| 11 | Favoriler | Kaydedilen tarifler | Tasarlanacak |
| 12 | Boş liste, yükleniyor, hata durumları | Kullanıcıya geri bildirim | Tasarlanacak |

## 2. Ana Kullanıcı Akışı

1. Kullanıcı **Ana Sayfa**'dan uygulamaya girer.
2. **Malzeme Girişi** ekranında evdeki malzemeleri ekler ve "Tarifleri Göster"e basar.
3. **Tarif Sonuçları** ekranında uygun tarifleri görür, birini seçer.
4. **Tarif Detayı** ekranında malzemeleri ve adımları okur.
5. Takıldığında **Sohbet Asistanı**'na soru sorar.
6. Eksik malzeme varsa **Market** listesine ekler.

**Hesap akışı:** Giriş / Kayıt, ardından Ana Sayfa; Profil ve Kalori Takibi alt menüden açılır.

## 3. Navigasyon (Alt Menü)

| Sekme | Açılan ekran |
|---|---|
| Ana Sayfa | Ana Sayfa |
| Asistan | Sohbet Asistanı |
| Market | Market |
| Favoriler | Favoriler |
| Profil | Profil, Kalori Takibi |

## 4. Tasarım Kuralları

**Renkler**
- Ana renk (turuncu): `#FF9800`
- Zemin (krem): `#FFF3E0`
- Kart (beyaz): `#FFFFFF`
- Yazı (koyu gri): `#333333`

**Yazı tipi:** Inter. Başlık 24 (Bold), alt başlık 20 (Medium), metin 16 (Regular).

**Bileşenler:** Kartlar ve butonlar yuvarlak köşeli (12-16), numaralı adımlarda turuncu daire, kullanıcı mesajı turuncu balon, asistan mesajı beyaz balon.

## 5. Tutarlılık Kontrol Listesi
- [ ] Tüm ekranlarda aynı renk paleti kullanılıyor
- [ ] Buton, form ve kartlar aynı köşe yuvarlaklığında
- [ ] Yazı boyutları mobilde okunabilir
- [ ] Ekranlar arası oklar akışı doğru gösteriyor
- [ ] Boş, yükleniyor ve hata durumları tasarlandı
