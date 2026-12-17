# Backend Performans Notlari

## 1. Veritabani Iyilestirmeleri
- `favorites(user_id, recipe_id)` ve `recipe_ingredients(recipe_id, ingredient_id)` tablolarinda UNIQUE index kullanildi.
- `meal_records` sorgularinda `user_id` ve `consumed_at` uzerinden filtreleme yapilarak tam tablo taramalari onlendi.

## 2. Servis Katmani
- `favoriteService` ve `mealHistoryService` icinde N+1 sorgu problemi `INNER JOIN` kullanilarak giderildi.
- Gereksiz tekrar eden validasyonlar tek merkezde toplandi.