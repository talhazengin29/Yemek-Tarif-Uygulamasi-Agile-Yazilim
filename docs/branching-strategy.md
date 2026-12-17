# Dal (Branch) Stratejisi

> Sahibi: DevOps Engineer · Hafta 3

## Model

```
feature/* ──PR──▶ develop ──(sprint sonu PR)──▶ main ──▶ Canlı
fix/*     ──PR──▶ develop        │                 ▲
docs/*    ──PR──▶ develop        ▼                 │
                              Test ortamı      hotfix/* ──PR──▶ main (+ develop'a geri birleştirilir)
```

| Dal | Kaynağı | Hedefi | Ömrü |
|---|---|---|---|
| `main` | — | — | Kalıcı. Her zaman çalışır durumda, canlıdaki kod |
| `develop` | `main` | `main` | Kalıcı. Test ortamına otomatik gider |
| `feature/*`, `fix/*`, `docs/*` | `develop` | `develop` | Görev bitince silinir (en fazla birkaç gün) |
| `hotfix/*` | `main` | `main` ve `develop` | Acil düzeltme bitince silinir |

## Kurallar

1. `main` ve `develop`'a **doğrudan push yasak** (GitHub branch ruleset ile zorunlu).
2. Dallar **kısa ömürlü** olur. 3 günü geçen dal develop'tan güncellenir veya bölünür.
3. Bir dal = bir Trello kartı = bir PR.
4. PR birleşmeden önce: 1 onay + yeşil CI.
5. Birleştirme: feature → develop **Squash and merge**; develop → main **Create a merge commit** (sürüm geçmişi görünür kalsın).

## Sprint sonu: develop → main

1. DevOps, develop'tan `main`'e PR açar: başlık `release: v0.X.0`.
2. Tester test ortamında [integration-checklist.md](integration-checklist.md) listesini doğrular.
3. Onay gelince birleştirilir, `main` üzerinde etiket atılır (bkz. [versioning-policy.md](versioning-policy.md)).

## Hotfix

```bash
git checkout main && git pull
git checkout -b hotfix/login-500-hatasi
# düzelt, commit
git push -u origin hotfix/login-500-hatasi
# PR: hotfix → main (1 onay + CI), birleşince yama sürümü etiketlenir (v1.0.1)
# Ardından main → develop PR'ı açılır, düzeltme develop'ta da olsun
```

## Çakışma çözme

Çakışma, iki kişi aynı dosyanın aynı satırlarını değiştirdiğinde olur.

```bash
git checkout develop && git pull
git checkout feature/benim-dalim
git merge develop
# CONFLICT (content): Merge conflict in backend/app.js
```

1. VS Code çakışan dosyayı gösterir: `<<<<<<<`, `=======`, `>>>>>>>` işaretleri.
2. **Accept Current / Incoming / Both** ile ya da elle düzenleyerek doğru hâli oluştur.
3. Tüm işaretleri sil, uygulamayı çalıştırıp test et.
4. Kaydet ve tamamla:

```bash
git add backend/app.js
git commit            # merge commit mesajı otomatik gelir
git push
```

5. Emin değilsen dosyanın diğer sahibine sor. Başkasının kodunu silmeden önce mutlaka konuş.

**Çakışmayı azaltmak için:**
- Sık sık `develop`'u kendi dalına al.
- Ortak dosyalarda (`app.js`, `components.css`, `schema-order.txt`) küçük değişiklik yap ve hemen PR aç.
- Aynı dosyada çalışacaksanız Trello'da önceden haber verin.
- Dosyaların tamamını yeniden biçimlendirme (format) yapma; `.editorconfig`'e uy.
