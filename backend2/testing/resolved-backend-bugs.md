# Cozulen Backend Hatalari

| ID | Hata Aciklamasi | Cozum | Durum |
|----|-----------------|-------|-------|
| B1 | Ogun guncellerken 0 veya negatif porsiyon girilebilmesi | mealHistoryService icine servings > 0 kontrolu eklendi | Cozuldu |
| B2 | Ayni tarifin favorilere iki kez eklenmeye calisilmasi | UNIQUE kisiti ve INSERT IGNORE kullanildi | Cozuldu |
| B3 | Baska user_id ile tercih/ogun verisi okunabilmesi | requestUserId karsilastirmasi ve 403 donusu eklendi | Cozuldu |