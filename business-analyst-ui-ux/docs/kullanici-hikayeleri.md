# Kullanıcı Hikâyeleri

**Proje:** AI Destekli Akıllı Yemek Uygulaması
**Hazırlayan:** Ayşegül Akman (Business Analyst + UI/UX Designer)
**Kalıp:** "Kullanıcı olarak ... istiyorum, böylece ... yapabilirim."

## Kullanıcı Tipleri

| Kod | Kullanıcı tipi | Kısa tanım |
|---|---|---|
| K1 | Yemek yapmayı yeni öğrenen | Mutfakta deneyimi az, adım adım anlatıma ihtiyaç duyar |
| K2 | Zamanı kısıtlı çalışan | Evdeki malzemeyle hızlı yemek bulmak ister |
| K3 | Beslenmesine dikkat eden | Kalori ve alerji/beslenme tercihlerini takip eder |

---

## K1: Yemek yapmayı yeni öğrenen

### K1-H1 Malzemeye göre tarif bulma
Yemek bilmeyen bir kullanıcı olarak evdeki malzemeleri girmek istiyorum, böylece bu malzemelerle yapabileceğim tarifleri görebilirim.

**Kabul kriterleri**
- Kullanıcı arama kutusundan malzeme ekleyebilir; eklenen malzemeler etiket olarak görünür ve silinebilir.
- Aynı malzeme listeye iki kez eklenemez.
- Boş malzeme listesiyle arama yapılamaz, kullanıcıya uyarı gösterilir.
- Sonuçlar, malzemelerle en çok eşleşen tarif en üstte olacak şekilde sıralanır.

### K1-H2 Adım adım tarif anlatımı
Yemek bilmeyen bir kullanıcı olarak tarifi numaralı ve kısa adımlarla görmek istiyorum, böylece yemeği takılmadan yapabilirim.

**Kabul kriterleri**
- Tarif detayında önce malzeme listesi, sonra numaralı yapılış adımları yer alır.
- Her adım ayrı kutuda ve kısa cümlelerle yazılır.
- Yazı boyutu mobil ekranda rahat okunur (en az 16 punto).

### K1-H3 Yapay zeka asistanından yardım alma
Yemek bilmeyen bir kullanıcı olarak yemek yaparken asistana soru sormak istiyorum, böylece takıldığım yerde hemen yardım alabilirim.

**Kabul kriterleri**
- Kullanıcı sohbet ekranına mesaj yazabilir ve yanıt alabilir.
- Asistan yalnızca yemek ve mutfakla ilgili sorulara yanıt verir.
- Yanıt beklenirken yükleniyor göstergesi, yanıt gelmezse anlaşılır hata mesajı görünür.

---

## K2: Zamanı kısıtlı çalışan

### K2-H1 Hızlı tarif filtreleme
Zamanı kısıtlı bir kullanıcı olarak tarifleri hazırlama süresine göre görmek istiyorum, böylece kısa sürede yapılabilecek yemeği seçebilirim.

**Kabul kriterleri**
- Her tarif kartında hazırlama süresi ve zorluk seviyesi görünür.
- Kullanıcı sonuçları süreye göre sıralayabilir.
- Uygun tarif bulunamazsa bilgilendirme mesajı gösterilir.

### K2-H2 Eksik malzeme için market listesi
Zamanı kısıtlı bir kullanıcı olarak tarif için eksik malzemeleri tek dokunuşla market listeme eklemek istiyorum, böylece alışverişe giderken neyi alacağımı unutmam.

**Kabul kriterleri**
- Tarif detayında eksik malzemeler ayrı olarak işaretlenir.
- Eksik malzemeler tek dokunuşla market listesine eklenir.
- Market listesinde malzemeler "alındı" olarak işaretlenebilir ve silinebilir.

### K2-H3 Tarifleri favorilere kaydetme
Zamanı kısıtlı bir kullanıcı olarak beğendiğim tarifleri favorilerime eklemek istiyorum, böylece sonraki sefer hızlıca ulaşabilirim.

**Kabul kriterleri**
- Tarif kartında ve detayında favori simgesi bulunur.
- Favoriler ayrı bir ekranda listelenir.
- Favoriden çıkarma işlemi tek dokunuşla yapılır.

---

## K3: Beslenmesine dikkat eden

### K3-H1 Kayıt ve giriş
Beslenmesine dikkat eden bir kullanıcı olarak hesap oluşturup giriş yapmak istiyorum, böylece tercihlerim ve kayıtlarım saklanır.

**Kabul kriterleri**
- Kullanıcı e-posta ve şifre ile kayıt olabilir ve giriş yapabilir.
- Hatalı veya eksik girişte alan altında anlaşılır hata mesajı görünür.
- Şifre ekranda gizli girilir.

### K3-H2 Alerji ve beslenme tercihleri
Beslenmesine dikkat eden bir kullanıcı olarak alerjilerimi ve beslenme tercihlerimi profilime kaydetmek istiyorum, böylece bana uygun tarifler önerilir.

**Kabul kriterleri**
- Profil ekranında alerji ve beslenme tercihi (ör. vejetaryen, glutensiz) seçilebilir.
- Tercihler güncellenebilir.
- Tarif önerileri ve yapay zeka asistanı kayıtlı tercihleri dikkate alır.

### K3-H3 Öğün ve kalori takibi
Beslenmesine dikkat eden bir kullanıcı olarak öğünlerimi ekleyip günlük toplam kaloriyi görmek istiyorum, böylece beslenmemi takip edebilirim.

**Kabul kriterleri**
- Kullanıcı öğün türünü (kahvaltı, öğle, akşam, ara öğün) seçerek öğün ekleyebilir ve silebilir.
- Porsiyona göre kalori hesaplanır.
- Günlük toplam kalori ekranda görüntülenir.

---

## Öncelik Özeti

| Öncelik | Hikâyeler |
|---|---|
| Yüksek | K1-H1, K1-H2, K1-H3, K3-H1 |
| Orta | K2-H1, K2-H2, K3-H2, K3-H3 |
| Düşük | K2-H3 |

Tüm hikâyeler Trello'da Product Backlog listesine kart olarak eklenir.
