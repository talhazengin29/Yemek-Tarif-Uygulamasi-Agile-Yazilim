# Favoriler API Dokumantasyonu

- **GET /api/favorites/:userId** - Kullanicinin favori tariflerini listeler (sadece kendi userId si icin).
- **POST /api/favorites** - Body: `{ "recipe_id": 1 }` -> Tarifi favorilere ekler.
- **DELETE /api/favorites/:recipeId** - Tarifi kullanicinin favorilerinden cikarir.