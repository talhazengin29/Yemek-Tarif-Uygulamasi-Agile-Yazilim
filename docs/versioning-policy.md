# Sürüm Numaralandırma Politikası

> Sahibi: DevOps Engineer · Hafta 3

## Biçim: Semantic Versioning (SemVer)

`vANA.KÜÇÜK.YAMA` → örn. `v1.2.3`

| Parça | Ne zaman artar | Örnek |
|---|---|---|
| ANA | Geriye uyumsuz değişiklik (API cevap yapısı değişti vb.) | `v1.0.0 → v2.0.0` |
| KÜÇÜK | Yeni özellik, geriye uyumlu | `v1.0.0 → v1.1.0` |
| YAMA | Hata düzeltmesi | `v1.0.0 → v1.0.1` |

Ön sürüm etiketi: `v1.0.0-rc.1` (yayın adayı, Release Candidate).

## Proje takvimi

| Sprint sonu | Sürüm | İçerik |
|---|---|---|
| Hafta 3 | `v0.1.0` | Temel backend + frontend iskeleti, kayıt/giriş |
| Hafta 4 | `v0.2.0` | Tarif API'leri, AI öneri ve kalori servisi (ilk sürüm) |
| Hafta 5 | `v0.3.0` | Profil, öğün takibi, favoriler |
| Hafta 6 | `v0.4.0` | Test, güvenlik ve hata düzeltmeleri |
| Hafta 7 | `v1.0.0-rc.1` | Yayın adayı (kullanıcı kabul testi) |
| Hafta 8 | `v1.0.0` | İlk canlı sürüm |

`v1.0.0`'dan önce (`0.x`) API değişebilir; değişiklik sürüm notunda yazılır.

## Etiket (tag) atma

`develop → main` PR'ı birleştikten sonra DevOps:

```bash
git checkout main && git pull
git tag -a v0.2.0 -m "Sprint 4: tarif ve öneri API'leri"
git push origin v0.2.0
```

Ardından GitHub → **Releases → Draft a new release** → etiketi seç → **Generate release notes** → aşağıdaki formata göre düzenle.

## Sürüm notu formatı

```markdown
## v0.2.0 (2026-MM-GG)

### Yeni özellikler
- Tarif listeleme ve detay API'si (#12)
- Alerji filtresine göre tarif önerisi (#15)

### Düzeltmeler
- Aynı e-posta ile tekrar kayıt engellendi (#9)

### Değişiklikler (dikkat)
- `GET /api/recipes` cevabı artık `{ success, data, message }` formatında

### Veritabanı
- Yeni tablo: `recipe_ingredients` (`recipe-ingredient-relation.sql`)

### Bilinen sorunlar
- Porsiyon değişiminde kalori yuvarlaması 1 kcal sapabiliyor (#21)
```

Bu notlar Hafta 8'deki `docs/release-notes.md`'nin temelini oluşturur.
