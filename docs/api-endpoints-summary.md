# Backend 2 - API Endpoint Ozeti

## Kullanici Tercihleri
- **GET /api/preferences/:userId** - Kullanici tercihlerini getirir.
- **POST / PUT /api/preferences/:userId** - Tercih olusturur veya gunceller.

## Favoriler
- **GET /api/favorites/:userId** - Favori tarifleri listeler.
- **POST /api/favorites** - Tarifi favorilere ekler (`{ "recipe_id": 1 }`).
- **DELETE /api/favorites/:recipeId** - Tarifi favorilerden siler.

## Ogun Gecmisi
- **GET /api/meals/:userId?date=YYYY-MM-DD** - Ogun gecmisini listeler (tarih opsiyonel).
- **POST /api/meals** - Yeni ogun kaydi ekler ve kalorisini hesaplar.
- **PUT /api/meals/:recordId** - Ogun turu veya porsiyon gunceller.
- **DELETE /api/meals/:recordId** - Ogun kaydini siler.