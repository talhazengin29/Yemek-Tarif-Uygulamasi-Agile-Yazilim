# Code Review Süreci

> Sahibi: DevOps Engineer · Hafta 3

## Kim kimi inceler?

| PR'ı açan | İnceleyen (en az 1) |
|---|---|
| Backend Dev 1 | Backend Dev 2 |
| Backend Dev 2 | Backend Dev 1 |
| Frontend Dev 1 | Frontend Dev 2 |
| Frontend Dev 2 | Frontend Dev 1 |
| Data Analyst 1 / 2 | Diğer Data Analyst |
| DevOps | Backend Dev 1 |
| Doküman PR'ları | İlgili rolden herhangi biri |
| `develop → main` sürüm PR'ı | Tester + DevOps |

## PR açan kişinin sorumlulukları

- PR küçük olsun (ideal: 400 satırdan az değişiklik).
- PR şablonu eksiksiz doldurulsun, Trello kartı bağlansın.
- Kendi kodunu PR açmadan önce bir kez gözden geçirsin.
- CI kırmızıysa önce düzeltsin, sonra review istesin.
- Yorumlara 1 iş günü içinde cevap versin.

## İnceleyenin kontrol listesi

**Doğruluk**
- [ ] Kod, Trello kartındaki kabul kriterlerini karşılıyor
- [ ] Hatalı / boş girdi durumları ele alınmış
- [ ] API cevapları ortak formata uyuyor (`docs/api-response-standard.md`)

**Güvenlik**
- [ ] Şifre, token, bağlantı bilgisi koda yazılmamış
- [ ] SQL sorgularında parametre kullanılmış (`?` placeholder), string birleştirme yok
- [ ] Kullanıcı sadece kendi verisine erişebiliyor
- [ ] Şifreler hash'leniyor (bcrypt), loglara şifre/token yazılmıyor

**Okunabilirlik**
- [ ] İsimlendirme kurallarına uyuluyor ([repository-structure.md](repository-structure.md))
- [ ] Gereksiz `console.log`, yorum satırına alınmış eski kod yok
- [ ] Tekrarlanan kod yok

**Entegrasyon**
- [ ] Yeni env değişkeni varsa `.env.example` güncel
- [ ] Yeni SQL dosyası varsa `schema-order.txt` güncel
- [ ] Doküman güncel

## Yorum yazma kuralları

- Koda yorum yap, kişiye değil: "Bu fonksiyon boş liste gelince hata veriyor" ✅, "Yanlış yazmışsın" ❌
- Önem belirt: **[zorunlu]** düzeltilmeden birleşemez · **[öneri]** isteğe bağlı · **[soru]** anlamak için
- Onaylarken kısa bir not yaz: "Postman'de denedim, çalışıyor ✅"

## Süreler

| Adım | Süre |
|---|---|
| Review isteğine ilk cevap | 1 iş günü |
| Yorumlara cevap / düzeltme | 1 iş günü |
| Sprint son günü | Yeni büyük PR açılmaz, sadece düzeltme |
