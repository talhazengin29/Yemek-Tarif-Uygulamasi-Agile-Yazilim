# Repo Yapısı

> Sahibi: DevOps Engineer · Hafta 1

## Klasörler

Mevcut repo (Data Analyst çalışmaları) + DevOps eklemeleri. `backend/`, `frontend/`, `design/`, `presentation/` ilgili roller işe başladıkça dolar.

```
project-root/
├── .github/
│   ├── pull_request_template.md   # PR açılınca otomatik gelen şablon
│   ├── ISSUE_TEMPLATE/            # Hata bildirimi ve görev şablonları
│   └── workflows/                 # GitHub Actions (CI, yedekleme, migration)
├── backend/                       # API (Backend Dev 1-2) — dil ekip kararı bekliyor
│   ├── (Node)   package.json, src/routes, src/controllers, src/services, src/config
│   └── (Python) requirements.txt, app/main.py, app/routes, app/services, tests/
├── frontend/                      # HTML/CSS/JS (Frontend Dev 1-2)
│   ├── css/  js/  assets/  pages/
│   └── index.html
├── database/                      # SQL scriptleri (create_tables.sql, user_preferences.sql, meal_records.sql)
│   └── schema-order.txt           # Hangi SQL hangi sırayla kurulur (DevOps)
├── data/                          # Ham/işlenmiş veri, test vakaları (Data Analyst)
│   ├── raw/  processed/  final/  final-dataset/  final-data-archive/
├── ai-data/                       # Ön işleme scripti + işlenmiş tarifler (Data Analyst)
├── scripts/                       # Veri temizleme, kalori, öneri, MySQL import scriptleri (Python)
│   └── test_*.py                  # CI'da otomatik çalışır
├── notebooks/                     # Jupyter analizleri
├── docs/                          # Tüm dokümanlar (veri + DevOps + ekip süreçleri)
├── devops/                        # Ortam, yedekleme, yayın, izleme dokümanları
│   ├── scripts/                   # db-init / db-backup / db-restore / check-frontend
│   └── docker/                    # Backend Dockerfile'ları (node / python), MySQL init
├── testing/                       # Postman koleksiyonu ve ortam dosyaları
├── design/                        # Figma çıktıları (UI/UX)
├── presentation/                  # Final sunumu
├── docker-compose.yml             # Lokal MySQL (+ isteğe bağlı backend/frontend)
├── .env.example                   # Ortam değişkeni şablonu (gerçek değer içermez)
├── .gitignore  .gitattributes  .editorconfig
└── README.md                      # Proje README'si (ekip yönetir; DevOps üzerine yazmaz)
```

### Kökte duran, toparlanması önerilen dosyalar (ekip kararıyla — DevOps silmedi)

| Dosya | Durum | Öneri |
|---|---|---|
| `schema.sql` | `database/create_tables.sql` ile birebir aynı | Silinsin; tek kaynak `database/create_tables.sql` |
| `er_diagram.png` | `database/er_diagram.png` ile aynı | Kökteki silinsin |
| `add_calories_db.sql` | Eklediği kolonlar `create_tables.sql`'de zaten var | `database/archive/` altına taşınsın veya silinsin |
| `standardize_db.sql` | Tek seferlik veri düzeltme | `scripts/` veya `database/one-off/` altına taşınsın |

## İsimlendirme kuralları

| Ne | Kural | Örnek |
|---|---|---|
| Klasörler | küçük harf, kebab-case | `ai-data`, `user-guide-screenshots` |
| Doküman (`.md`) | kebab-case | `test-environment-guide.md` |
| SQL dosyaları | snake_case (repoda mevcut düzen) | `create_tables.sql`, `meal_records.sql` |
| JS (backend) | camelCase | `userService.js`, `authController.js` |
| JS (frontend) | kebab-case | `recipe-list.js`, `api-service.js` |
| CSS | kebab-case | `recipe-card.css` |
| Python | snake_case | `data_preprocessing.py` |
| Ortam değişkenleri | BÜYÜK_HARF | `DB_HOST`, `JWT_SECRET` |
| Dallar | `tür/alan-kısa-ad` | `feature/backend-login-api` |

Türkçe karakter (ç, ğ, ı, ö, ş, ü) dosya ve klasör adlarında **kullanılmaz**.

## ⚠️ Ekipçe karar verilmesi gerekenler

Ders dokümanları kendi içinde tutarsız. Aşağıdakiler önerilen varsayılanlar; ekip onaylayınca bu bölümden "Karar" olarak işaretlenecek.

| Konu | Çelişki | Durum |
|---|---|---|
| Backend dili | Rol planları Node.js/Express, `TECH_STACK_AND_ARCHITECTURE.md` Python/FastAPI diyor | **Karar bekliyor.** CI ve Docker ikisini de destekliyor (`package.json` → Node, `requirements.txt` → Python) |
| Backend klasörü | `backend/routes/` ile `backend/src/routes/` | Dil seçilince netleşir (Node: `src/`, Python: `app/`) |
| CSS klasörü | `frontend/css/` ile `frontend/styles/` | Önerilen: `frontend/css/` (Frontend planları) |
| Veri klasörü | `data/` ile `ai-data/` | **Mevcut düzen korunuyor:** ikisi de kullanılıyor |
| SQL dosya adı | `user_preferences.sql` ile `user-preferences.sql` | **Mevcut düzen korunuyor:** snake_case |
| Veritabanı adı | — | Lokal `recipe_app_db` (ekip scriptleriyle aynı), test `recipe_app_test`, canlı `recipe_app_prod` |

## Şablon dosya adları hakkında not

Ders planı `.github/pull-request-template.md` ve `.github/issue-template.md` adlarını veriyor. GitHub şablonları **yalnızca** `.github/pull_request_template.md` ve `.github/ISSUE_TEMPLATE/` adlarıyla otomatik tanır. Bu yüzden çalışan adlar kullanıldı:

- PR şablonu → `.github/pull_request_template.md`
- Issue şablonları → `.github/ISSUE_TEMPLATE/hata-bildirimi.md`, `.github/ISSUE_TEMPLATE/gorev.md`

## Dal koruması (GitHub ayarı)

GitHub → Settings → Branches → **Add branch ruleset**: `main` ve `develop` için:
- [x] Require a pull request before merging (1 onay)
- [x] Require status checks to pass → `Proje Kontrolü` işleri
- [x] Block force pushes
- [x] Restrict deletions
