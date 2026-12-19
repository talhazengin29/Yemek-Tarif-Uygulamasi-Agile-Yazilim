# Veritabani Sorgu Inceleme Notlari

- **favoriteService:** `favorites` tablosunda `(user_id, recipe_id)` uzerinde UNIQUE index tanimlandi; mukerrer kayit ve gereksiz SELECT kontrolu ortadan kaldirildi.
- **mealHistoryService:** Tarih filtrelemesinde `WHERE m.user_id = ?` kosulu ile sonuc kumesi once kullaniciya gore daraltildi.
- **recipe_ingredients:** `recipe_id` ve `ingredient_id` uzerinde foreign key ve UNIQUE kisiti ile veri butunlugu saglandi.
- **Genel:** Tekrarlanan N+1 sorgular yerine `INNER JOIN` ile tek sorguda veri cekimi tercih edildi.