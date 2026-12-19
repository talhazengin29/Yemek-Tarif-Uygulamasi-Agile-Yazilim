# Birleşik API

Bu klasör çalıştırılabilir ana backend uygulamasıdır. Backend 1’in Express/MySQL API’sini temel alır; Backend 2’deki öğün geçmişi güncelleme özelliği mevcut API veri biçimine uyarlanmıştır. Backend 2’nin ayrı favori ve hata işleyici örnekleri bu sürümün tabloları ve hata yanıtlarıyla uyumlu olmadığı için doğrudan kopyalanmamıştır; aynı favori ve standart hata yanıtı işlevleri ana API’de zaten bulunur.

## Kurulum

1. Bu klasörde `npm install` çalıştırın.
2. `.env.example` dosyasını `.env` olarak kopyalayıp MySQL bağlantı ayarlarını girin.
3. MySQL’de proje veritabanını oluşturun, sonra `npm run db:setup` çalıştırın.
4. Proje içindeki Data Analyst tarif ve besin verilerini içe aktarmak için `npm run db:import-project` çalıştırın.
5. API’yi `npm run dev` ile başlatın. API tabanı `/api` yoludur.

`db:import-project` mevcut tarif tablosu doluysa aktarımı güvenlik amacıyla durdurur. Yalnızca bilerek veriyi değiştireceğinizde genel `db:import` komutuna `--replace` verin.

## Birleştirilmiş Backend 2 özelliği

Giriş yapmış kullanıcı öğün kaydını `PATCH /api/meals/:id` ile düzenleyebilir. JSON gövdesinde `mealType` ve/veya `portion` gönderilir. Porsiyon değişikliği kalori ve besin değerlerini orantılı günceller. Kullanıcı kimliği oturum belirtecinden alınır; başka kullanıcıya ait kayıt güncellenemez.

Diğer Backend 2 katkıları `../backend2/` altında ve özgün teslimler `../backend1/` altında inceleme için korunmuştur. Veri analizi ve UI/UX teslimleri sırasıyla `../data-analyst/` ile `../business-analyst-ui-ux/` konumundadır.
