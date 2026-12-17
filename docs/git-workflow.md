# Git Çalışma Akışı

> Sahibi: DevOps Engineer · Hafta 1

Bu doküman, ekipteki herkesin aynı şekilde dal açması, commit atması ve Pull Request (PR) göndermesi için yazıldı.

## 1. Dallar

| Dal | Amacı | Kim push eder? | Nereye deploy olur? |
|---|---|---|---|
| `main` | Yayındaki (canlı) kod | Kimse doğrudan push etmez, yalnızca PR ile | Canlı ortam |
| `develop` | Birleştirilmiş, test edilecek kod | Kimse doğrudan push etmez, yalnızca PR ile | Test ortamı |
| `feature/<alan>-<kısa-ad>` | Yeni özellik | Görevin sahibi | — |
| `fix/<alan>-<kısa-ad>` | Hata düzeltme | Görevin sahibi | — |
| `docs/<kısa-ad>` | Sadece doküman | Görevin sahibi | — |
| `hotfix/<kısa-ad>` | Canlıdaki acil hata | DevOps + ilgili geliştirici | `main` ve `develop` |

**Alan** değerleri: `backend`, `frontend`, `database`, `data`, `design`, `devops`, `testing`.

Örnekler: `feature/backend-register-api`, `feature/frontend-login-page`, `fix/backend-duplicate-email`, `docs/sprint3-retro`.

Ayrıntılar için: [branching-strategy.md](branching-strategy.md)

## 2. Günlük akış

```bash
# 1) develop'u güncelle
git checkout develop
git pull origin develop

# 2) Göreve özel dal aç
git checkout -b feature/backend-register-api

# 3) Çalış, küçük küçük commit at
git add backend/src/services/userService.js
git commit -m "feat(backend): kullanıcı kayıt servisi eklendi"

# 4) Dalı GitHub'a gönder
git push -u origin feature/backend-register-api

# 5) GitHub'da develop'a PR aç, şablonu doldur, review iste
```

PR açılmadan önce develop'taki son değişiklikleri al:

```bash
git checkout develop && git pull
git checkout feature/backend-register-api
git merge develop          # çakışma varsa çöz, test et, commit et
git push
```

## 3. Commit mesaj standardı

Biçim: `<tür>(<alan>): <ne yapıldı>`. Açıklamayı Türkçe ve kısa yaz.

| Tür | Ne zaman |
|---|---|
| `feat` | Yeni özellik |
| `fix` | Hata düzeltme |
| `docs` | Doküman |
| `style` | Biçim/CSS, davranış değişmez |
| `refactor` | Davranışı değiştirmeyen kod düzenleme |
| `test` | Test ekleme/düzeltme |
| `chore` | Yapılandırma, bağımlılık, CI |

Örnekler:

```
feat(backend): tarif listeleme API'si eklendi
fix(frontend): mobil menü kapanmıyordu
docs(devops): test ortamı rehberi eklendi
chore(devops): CI'a backend sağlık kontrolü eklendi
```

Kurallar:
- Bir commit tek bir iş yapsın.
- "update", "fix", "asdf" gibi anlamsız mesaj yazma.
- Trello kart numarası varsa sona ekle: `... (#42)`.

## 4. Pull Request süreci

1. PR **her zaman** `develop`'a açılır. `main`'e yalnızca sürüm ve hotfix PR'ları açılır.
2. PR şablonundaki kontrol listesi doldurulur.
3. En az **1 onay** (review) gerekir. Kendi PR'ını kendin onaylayamazsın.
4. CI kontrolleri ([automated-checks.md](automated-checks.md)) yeşil olmalı.
5. Birleştirme yöntemi: **Squash and merge** (develop geçmişi temiz kalır).
6. Birleşen dal silinir.

Review kuralları: [code-review-process.md](code-review-process.md)

## 5. Gizli bilgiler

- `.env` dosyası **asla** commit edilmez (`.gitignore` engeller). Repoda yalnızca `.env.example` durur.
- Şifre, token, veritabanı bilgisi koda yazılmaz; `process.env.X` ile okunur.
- Yanlışlıkla gizli bilgi push edersen: **hemen DevOps'a haber ver.** Şifre değiştirilir. Commit'i silmek yetmez, çünkü geçmişte kalır.
- CI her PR'da gizli bilgi taraması yapar (gitleaks).

## 6. Trello ↔ GitHub ilişkisi

- Her Trello kartının bir numarası/linki olur. Dal adı ve PR açıklamasında bu kart belirtilir.
- Trello'daki **GitHub Power-Up** açılır; PR ve commit'ler karta bağlanır.
- Kart akışı: `Backlog → To Do → In Progress → Code Review (PR açık) → Testing → Done`.
- PR açıldığında kart **Code Review**'a, PR develop'a birleşince **Testing**'e taşınır.

## 7. Sık karşılaşılan durumlar

| Durum | Çözüm |
|---|---|
| Yanlış dalda commit attım | `git stash` → doğru dala geç → `git stash pop` (commit'lenmişse DevOps'a sor) |
| Push reddedildi (rejected) | `git pull --rebase origin <dal>` sonra tekrar push |
| Çakışma (conflict) | [branching-strategy.md#çakışma-çözme](branching-strategy.md#çakışma-çözme) |
| `.env` dosyamı push ettim | Hemen DevOps'a haber ver, şifreler değişecek |
