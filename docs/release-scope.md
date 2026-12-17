# Yayın Kapsamı (v1.0.0)

> Hazırlayan: DevOps Engineer · Hafta 7 · **Onaylayan: Stakeholder** (`docs/release-scope-approval.md`)
> Aşağıdaki liste ders planındaki "Haftanın sonunda" ve "Done şartı" maddelerinden çıkarılmış taslaktır. Stakeholder kararına göre güncellenir.

## Yayına girecek özellikler

| # | Özellik | Durum (UAT) | Not |
|---|---|---|---|
| 1 | Kayıt, giriş, çıkış | ☐ Hazır ☐ Eksik | |
| 2 | Profil: ad, yaş, boy, kilo, günlük kalori hedefi | ☐ / ☐ | |
| 3 | Beslenme tercihi (vegan, vejetaryen…), alerji, istenmeyen malzeme | ☐ / ☐ | |
| 4 | Tarif listeleme, arama, kategori/kalori filtresi | ☐ / ☐ | |
| 5 | Tarif detayı: malzemeler, adımlar, kalori ve porsiyon | ☐ / ☐ | |
| 6 | AI tarif önerisi (tercih, alerji, mevcut malzeme, kalori hedefi dikkate alınarak) | ☐ / ☐ | |
| 7 | Öğün ekleme/silme (kahvaltı, öğle, akşam, ara öğün), porsiyona göre kalori | ☐ / ☐ | |
| 8 | Günlük kalori toplamı ve geçmiş öğünler | ☐ / ☐ | |
| 9 | Favorilere ekleme/çıkarma, favoriler sayfası | ☐ / ☐ | |
| 10 | Mobil ve masaüstü uyumlu arayüz | ☐ / ☐ | |
| 11 | AI önerilerinin sınırlılıklarının kullanıcıya açıklanması | ☐ / ☐ | Stakeholder isteği (Hafta 4) |

## Yayına girmeyecekler (Product Backlog'a)

| Özellik | Sebep |
|---|---|
| _[Stakeholder kararı]_ | |

## Teknik kapsam

| Konu | Değer |
|---|---|
| Sürüm | `v1.0.0` (aday: `v1.0.0-rc.1`) |
| Kaynak | `main` @ _[commit]_ |
| Veritabanı şeması | `database/schema-order.txt` içindeki tüm dosyalar |
| Başlangıç verisi | `ai-data/final/` (____ tarif, ____ malzeme) |
| Ortam | [devops/production-configuration-guide.md](../devops/production-configuration-guide.md) |

## Bilinen sorunlar (kabul edilen)

| Sorun | Önem | Neden kabul edildi |
|---|---|---|
| | | |

## Onay

| Rol | Ad | Tarih | Karar |
|---|---|---|---|
| Stakeholder | | | ☐ Onay ☐ Revizyon |
| Software Tester | | | |
| DevOps | | | |
