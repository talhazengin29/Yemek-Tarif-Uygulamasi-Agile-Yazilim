# Kalori Alan Tanimlari

## Tablo Alanlari
- ingredients.calories_per_unit: Malzemenin 1 standart birimindeki (orn. 1 g veya 1 adet) kalori degeri (kcal).
- recipes.total_calories: Tarifin tum porsiyonlari icin hesaplanan toplam kalori (kcal).
- recipes.calories_per_serving: total_calories / servings formulu ile hesaplanan tek porsiyon kalori degeri (kcal).

## Hesaplama ve Yuvarlama Kurali
- Tum kalori degerleri kcal cinsinden DECIMAL(8,2) formatinda saklanir.
- Arayuzde gosterilirken en yakin tam sayiya yuvarlanir.