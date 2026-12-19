# API bağlantı haritası

| Ekran | İstek |
|---|---|
| Kayıt / giriş | POST /auth/register, POST /auth/login |
| Çıkış | POST /auth/logout |
| Profil | GET /profile, PATCH /profile |
| Tarifler | GET /recipes, GET /recipes/categories |
| Detay | GET /recipes/:id, GET /calories/recipes/:id?portion= |
| Öneri | POST /recommendations |
| Favoriler | GET /favorites, POST /favorites/:recipeId, DELETE /favorites/:recipeId |
| Günlük özet | GET /calories/daily?date= |
| Öğün geçmişi | GET /meals?from=&to=&page=&limit= |
| Öğün işlemleri | POST /meals, PATCH /meals/:id, DELETE /meals/:id |

Tüm yollar `API_BASE` değerine eklenir. Yanıtlarda `data`, listelerde gerektiğinde `meta` kullanılır. Alan hataları ve API bağlantı hataları arayüzde gösterilir.

