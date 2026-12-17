# Veritabani Iliski Notlari

- users (1) <-> (1) user_preferences: Her kullanicinin bir adet tercih/profil kaydi bulunur (user_id foreign key).
- users (1) <-> (N) meal_records: Bir kullanici birden fazla ogun kaydi ekleyebilir.
- users (1) <-> (N) favorites: Bir kullanici birden fazla tarifi favorilerine ekleyebilir.
- recipes (1) <-> (N) favorites: Bir tarif birden fazla kullanici tarafindan favoriye eklenebilir.
- recipes (N) <-> (M) ingredients: recipe_ingredients ara tablosu ile baglanir. Her tarif birden fazla malzeme icerebilir, bir malzeme birden fazla tarifte kullanilabilir.