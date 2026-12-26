USE recipe_app_db;
-- 30 Temel Klasik Turk Mutfagi Tarifi (Mevcut veritabanina guvenli ekleme)

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Pirinç Pilavı', 'ana yemek', 15, 20, '4 Kişilik', 'kolay', 'tencere', 1559, 390, 6.1, 68.0, 9.6, '1. Pirinci ılık ve tuzlu suda 15 dakika bekletip nişastası gidene kadar yıkayıp süzün.
2. Tencerede tereyağı ve sıvı yağı eritin, süzülen pirinci ekleyip 3-4 dakika şeffaflaşana kadar kavurun.
3. Sıcak su ve tuzu ekleyip karıştırın, kaynayınca ocağı en kısığa alıp kapağını kapatın.
4. Suyunu tamamen çekince ocaktan alın, üzerine kağıt havlu kapatarak 15 dakika demlendirip servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Pirinç Pilavı');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Pirinç Pilavı' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('pirinç', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 su bardağı', 340.0, 1241.0
FROM ingredients i WHERE i.ingredient_name = 'pirinç'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 27.3, 195.7
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sıvı yağ', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 13.8, 122.0
FROM ingredients i WHERE i.ingredient_name = 'sıvı yağ'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 su bardağı', 600.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Şehriyeli Pirinç Pilavı', 'ana yemek', 15, 20, '4 Kişilik', 'kolay', 'tencere', 1676, 419, 7.1, 73.9, 9.7, '1. Pirinci yıkayıp 15 dakika ılık suda bekletin ve süzün.
2. Tencerede sıvı yağ ve tereyağının yarısıyla arpa şehriyeyi rengi altın sarısı olana kadar kavurun.
3. Süzülen pirinci ve kalan tereyağını ekleyip 3 dakika daha kavurun.
4. Sıcak su ve tuzu ilave edip kısık ateşte suyunu çekene kadar pişirin, 15 dakika demlendirin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Şehriyeli Pirinç Pilavı');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Şehriyeli Pirinç Pilavı' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('pirinç', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 su bardağı', 340.0, 1241.0
FROM ingredients i WHERE i.ingredient_name = 'pirinç'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('arpa şehriye', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 yemek kaşığı', 31.5, 116.9
FROM ingredients i WHERE i.ingredient_name = 'arpa şehriye'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 27.3, 195.7
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sıvı yağ', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 13.8, 122.0
FROM ingredients i WHERE i.ingredient_name = 'sıvı yağ'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3.5 su bardağı', 700.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Bulgur Pilavı', 'ana yemek', 10, 20, '4 Kişilik', 'kolay', 'tencere', 1342, 336, 9.3, 56.9, 9.9, '1. Tencerede tereyağı ve zeytinyağını eritin.
2. Yıkanıp süzülen pilavlık bulguru ekleyip 2-3 dakika kavurun.
3. Sıcak su ve tuzu ekleyip kapağını kapatın, kısık ateşte suyunu çekene kadar pişirin.
4. Ocaktan alıp 10 dakika demlendirdikten sonra servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Bulgur Pilavı');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Bulgur Pilavı' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('bulgur', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 su bardağı', 300.0, 1026.0
FROM ingredients i WHERE i.ingredient_name = 'bulgur'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 27.3, 195.7
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 13.7, 120.7
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 su bardağı', 800.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Domatesli Bulgur Pilavı', 'ana yemek', 10, 20, '4 Kişilik', 'kolay', 'tencere', 1480, 370, 10.4, 63.5, 10.8, '1. Yemeklik doğranmış soğan ve yeşil biberi zeytinyağı ve tereyağında pembeleşene kadar kavurun.
2. Domates salçasını ve küp doğranmış domatesleri ekleyip 3-4 dakika pişirin.
3. Bulguru ilave edip karıştırın, ardından sıcak su, tuz ve karabiberi ekleyin.
4. Kısık ateşte suyunu çekene kadar pişirip 10 dakika demlendirin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Domatesli Bulgur Pilavı');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Domatesli Bulgur Pilavı' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('bulgur', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 su bardağı', 300.0, 1026.0
FROM ingredients i WHERE i.ingredient_name = 'bulgur'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('soğan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 adet', 110.0, 44.0
FROM ingredients i WHERE i.ingredient_name = 'soğan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('yeşil biber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 40.0, 8.0
FROM ingredients i WHERE i.ingredient_name = 'yeşil biber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 240.0, 43.2
FROM ingredients i WHERE i.ingredient_name = 'domates'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates salçası', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 16.5, 13.5
FROM ingredients i WHERE i.ingredient_name = 'domates salçası'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 13.7, 97.9
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 27.3, 241.3
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3.5 su bardağı', 700.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('karabiber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.5, 6.3
FROM ingredients i WHERE i.ingredient_name = 'karabiber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Salçalı Makarna', 'ana yemek', 5, 15, '4 Kişilik', 'kolay', 'tencere', 2333, 583, 16.8, 95.9, 14.4, '1. Bol tuzlu kaynar suda makarnayı 8-10 dakika haşlayıp bir kepçe suyundan ayırarak süzün.
2. Aynı tencerede tereyağı ve sıvı yağda rendelenmiş sarımsak ile domates salçasını kokusu çıkana kadar kavurun.
3. Ayırdığınız makarna suyundan yarım su bardağı ekleyip sosu açın ve kuru naneyi ilave edin.
4. Süzülen makarnayı sosla harmanlayıp sıcak servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Salçalı Makarna');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Salçalı Makarna' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('makarna', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 paket', 500.0, 1855.0
FROM ingredients i WHERE i.ingredient_name = 'makarna'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates salçası', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 33.0, 27.1
FROM ingredients i WHERE i.ingredient_name = 'domates salçası'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 27.3, 195.7
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sıvı yağ', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 27.6, 244.0
FROM ingredients i WHERE i.ingredient_name = 'sıvı yağ'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sarımsak', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 diş', 5.0, 7.5
FROM ingredients i WHERE i.ingredient_name = 'sarımsak'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 litre', 1000.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kuru nane', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 1.2, 3.6
FROM ingredients i WHERE i.ingredient_name = 'kuru nane'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Yoğurtlu Makarna', 'ana yemek', 5, 15, '4 Kişilik', 'kolay', 'tencere', 2333, 583, 20.3, 100.1, 11.0, '1. Makarnayı tuzlu kaynar suda haşlayıp süzün ve ılınmaya bırakın.
2. Yoğurdu ezilmiş sarımsak ve bir tutam tuzla pürüzsüz olana kadar çırpın.
3. Küçük bir tavada tereyağını kızdırıp kırmızı pul biber ve kuru naneyi yakmadan çevirin.
4. Ilınan makarnayı sarımsaklı yoğurtla karıştırıp üzerine kızgın tereyağlı sosu gezdirin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Yoğurtlu Makarna');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Yoğurtlu Makarna' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('makarna', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 paket', 500.0, 1855.0
FROM ingredients i WHERE i.ingredient_name = 'makarna'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('yoğurt', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 su bardağı', 412.0, 251.3
FROM ingredients i WHERE i.ingredient_name = 'yoğurt'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sarımsak', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 diş', 10.0, 14.9
FROM ingredients i WHERE i.ingredient_name = 'sarımsak'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 27.3, 195.7
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kırmızı pul biber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 4.5, 12.7
FROM ingredients i WHERE i.ingredient_name = 'kırmızı pul biber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kuru nane', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 1.2, 3.6
FROM ingredients i WHERE i.ingredient_name = 'kuru nane'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Kıymalı Makarna', 'ana yemek', 10, 20, '4 Kişilik', 'kolay', 'tencere', 2949, 737, 28.0, 99.8, 24.8, '1. Makarnayı tuzlu kaynar suda haşlayıp süzün.
2. Tavada zeytinyağı ile ince doğranmış soğanı kavurun, ardından kıymayı ekleyip suyunu çekene kadar pişirin.
3. Domates salçası, rendelenmiş domates, tuz ve karabiberi ekleyip 8-10 dakika sosu koyulaştırın.
4. Haşlanan makarnanın üzerine kıymalı sosu gezdirerek servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Kıymalı Makarna');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Kıymalı Makarna' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('makarna', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 paket', 500.0, 1855.0
FROM ingredients i WHERE i.ingredient_name = 'makarna'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kıyma', 'Et & Şarküteri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '250 gr', 250.0, 625.0
FROM ingredients i WHERE i.ingredient_name = 'kıyma'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('soğan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 adet', 110.0, 44.0
FROM ingredients i WHERE i.ingredient_name = 'soğan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates salçası', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 16.5, 13.5
FROM ingredients i WHERE i.ingredient_name = 'domates salçası'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 240.0, 43.2
FROM ingredients i WHERE i.ingredient_name = 'domates'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 yemek kaşığı', 41.0, 362.0
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('karabiber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.5, 6.3
FROM ingredients i WHERE i.ingredient_name = 'karabiber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Domates Soslu Makarna', 'ana yemek', 10, 15, '4 Kişilik', 'kolay', 'tencere', 2325, 581, 17.6, 99.7, 12.4, '1. Makarnayı tuzlu kaynar suda haşlayıp süzün.
2. Tavada zeytinyağı ve ince kıyılmış sarımsağı 1 dakika çevirip rendelenmiş domatesleri ekleyin.
3. Tuz, karabiber ve fesleğen ekleyip sos hafifçe koyulaşana kadar 10 dakika pişirin.
4. Makarnayı domates sosuyla karıştırıp sıcak servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Domates Soslu Makarna');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Domates Soslu Makarna' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('makarna', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 paket', 500.0, 1855.0
FROM ingredients i WHERE i.ingredient_name = 'makarna'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 adet', 480.0, 86.4
FROM ingredients i WHERE i.ingredient_name = 'domates'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sarımsak', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 diş', 10.0, 14.9
FROM ingredients i WHERE i.ingredient_name = 'sarımsak'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 yemek kaşığı', 41.0, 362.0
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('fesleğen', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 2.5, 0.6
FROM ingredients i WHERE i.ingredient_name = 'fesleğen'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('karabiber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.5, 6.3
FROM ingredients i WHERE i.ingredient_name = 'karabiber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'İmam Bayıldı', 'ana yemek', 20, 35, '4 Kişilik', 'orta', 'tencere', 1065, 266, 4.4, 26.8, 17.9, '1. Patlıcanları alacalı soyup acısının çıkması için tuzlu suda 15 dakika bekletin, kurulayıp hafifçe kızartın veya fırınlayın.
2. Tavada zeytinyağı ile piyazlık doğranmış soğan, sarımsak ve yeşil biberi yumuşayana kadar soteleyin.
3. Küp doğranmış domates, toz şeker, tuz ve ince kıyılmış maydanozu ekleyip 5 dakika pişirin.
4. Patlıcanların ortasını yarıp iç harcı doldurun, tencereye dizip 1 su bardağı sıcak suyla kısık ateşte 25 dakika pişirin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'İmam Bayıldı');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'İmam Bayıldı' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('patlıcan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 adet', 1000.0, 250.0
FROM ingredients i WHERE i.ingredient_name = 'patlıcan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('soğan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 220.0, 88.0
FROM ingredients i WHERE i.ingredient_name = 'soğan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 adet', 360.0, 64.8
FROM ingredients i WHERE i.ingredient_name = 'domates'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('yeşil biber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 adet', 60.0, 12.0
FROM ingredients i WHERE i.ingredient_name = 'yeşil biber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sarımsak', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 diş', 20.0, 29.8
FROM ingredients i WHERE i.ingredient_name = 'sarımsak'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('maydanoz', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tutam', 3.0, 1.1
FROM ingredients i WHERE i.ingredient_name = 'maydanoz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '5 yemek kaşığı', 68.2, 603.3
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('toz şeker', 'Tatlı & Kuruyemiş');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 4.2, 16.4
FROM ingredients i WHERE i.ingredient_name = 'toz şeker'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 su bardağı', 200.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Tavuk Sote', 'ana yemek', 15, 25, '4 Kişilik', 'kolay', 'tava', 1143, 286, 29.9, 9.9, 13.8, '1. Kuşbaşı doğranmış tavuk göğsünü kızgın tavada zeytinyağıyla suyunu salıp çekene kadar soteleyin.
2. Yemeklik doğranmış soğan, sarımsak, yeşil biber ve kapya biberi ekleyip 5 dakika kavurun.
3. Salça ve küp doğranmış domatesleri ilave edip baharatları ve tuzu ekleyin.
4. Kapağı kapalı şekilde kısık ateşte 12-15 dakika pişirip sıcak servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Tavuk Sote');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Tavuk Sote' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tavuk göğsü', 'Et & Şarküteri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '500 gr', 500.0, 600.0
FROM ingredients i WHERE i.ingredient_name = 'tavuk göğsü'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('soğan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 adet', 110.0, 44.0
FROM ingredients i WHERE i.ingredient_name = 'soğan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('yeşil biber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 40.0, 8.0
FROM ingredients i WHERE i.ingredient_name = 'yeşil biber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kapya biber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 adet', 150.0, 46.5
FROM ingredients i WHERE i.ingredient_name = 'kapya biber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 240.0, 43.2
FROM ingredients i WHERE i.ingredient_name = 'domates'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sarımsak', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 diş', 10.0, 14.9
FROM ingredients i WHERE i.ingredient_name = 'sarımsak'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates salçası', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 16.5, 13.5
FROM ingredients i WHERE i.ingredient_name = 'domates salçası'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 yemek kaşığı', 41.0, 362.0
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kekik', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 1.5, 4.1
FROM ingredients i WHERE i.ingredient_name = 'kekik'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('karabiber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.5, 6.3
FROM ingredients i WHERE i.ingredient_name = 'karabiber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Patlıcan Musakka', 'ana yemek', 20, 30, '4 Kişilik', 'orta', 'tencere', 1618, 404, 16.6, 22.1, 29.5, '1. Alacalı soyulup halka doğranmış patlıcanları tuzlu suda bekletip kurulayın ve hafifçe kızartın.
2. Ayrı tavada soğan, biber ve kıymayı kavurup sarımsak, salça, domates ve baharatları ekleyin.
3. Tencereye patlıcanları dizin, üzerine kıymalı harcı yayın ve 1 su bardağı sıcak su ekleyin.
4. Kısık ateşte 20 dakika pişirip sıcak servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Patlıcan Musakka');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Patlıcan Musakka' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('patlıcan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 adet', 1000.0, 250.0
FROM ingredients i WHERE i.ingredient_name = 'patlıcan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kıyma', 'Et & Şarküteri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '300 gr', 300.0, 750.0
FROM ingredients i WHERE i.ingredient_name = 'kıyma'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('soğan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 adet', 110.0, 44.0
FROM ingredients i WHERE i.ingredient_name = 'soğan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('yeşil biber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 40.0, 8.0
FROM ingredients i WHERE i.ingredient_name = 'yeşil biber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 240.0, 43.2
FROM ingredients i WHERE i.ingredient_name = 'domates'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sarımsak', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 diş', 10.0, 14.9
FROM ingredients i WHERE i.ingredient_name = 'sarımsak'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates salçası', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 16.5, 13.5
FROM ingredients i WHERE i.ingredient_name = 'domates salçası'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sıvı yağ', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 yemek kaşığı', 55.2, 488.0
FROM ingredients i WHERE i.ingredient_name = 'sıvı yağ'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 su bardağı', 200.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('karabiber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.5, 6.3
FROM ingredients i WHERE i.ingredient_name = 'karabiber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Türlü', 'ana yemek', 20, 35, '4 Kişilik', 'kolay', 'tencere', 1121, 280, 6.5, 35.3, 14.6, '1. Tencerede zeytinyağı ile doğranmış soğan, sarımsak ve salçayı kavurun.
2. Küp doğranmış patates, taze fasulye, patlıcan, kabak ve biberleri ekleyip 3 dakika çevirin.
3. Üzerine doğranmış domatesleri, tuzu ve sıcak suyu ekleyip kapağını kapatın.
4. Sebzeler yumuşayana kadar kısık ateşte yaklaşık 30-35 dakika pişirin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Türlü');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Türlü' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('patlıcan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 500.0, 125.0
FROM ingredients i WHERE i.ingredient_name = 'patlıcan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kabak', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 400.0, 68.0
FROM ingredients i WHERE i.ingredient_name = 'kabak'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('patates', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 300.0, 231.0
FROM ingredients i WHERE i.ingredient_name = 'patates'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('taze fasulye', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '200 gr', 200.0, 62.0
FROM ingredients i WHERE i.ingredient_name = 'taze fasulye'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('yeşil biber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 40.0, 8.0
FROM ingredients i WHERE i.ingredient_name = 'yeşil biber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 adet', 360.0, 64.8
FROM ingredients i WHERE i.ingredient_name = 'domates'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('soğan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 adet', 110.0, 44.0
FROM ingredients i WHERE i.ingredient_name = 'soğan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sarımsak', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 diş', 15.0, 22.4
FROM ingredients i WHERE i.ingredient_name = 'sarımsak'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates salçası', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 16.5, 13.5
FROM ingredients i WHERE i.ingredient_name = 'domates salçası'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 yemek kaşığı', 54.6, 482.7
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1.5 su bardağı', 300.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Domates Çorbası', 'çorba', 10, 20, '4 Kişilik', 'kolay', 'tencere', 546, 137, 4.6, 11.5, 8.7, '1. Tencerede tereyağını eritip unu kokusu çıkana kadar 2 dakika kavurun.
2. Domates salçası ve rendelenmiş domatesleri ekleyip 3-4 dakika karıştırarak pişirin.
3. Sıcak suyu azar azar ekleyip topak kalmayacak şekilde çırpın ve 15 dakika kaynatın.
4. Blenderdan geçirip sütü, tuzu ve karabiberi ekleyin; 2 dakika daha kaynatıp üzerinde rendelenmiş kaşar peyniriyle servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Domates Çorbası');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Domates Çorbası' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '5 adet', 600.0, 108.0
FROM ingredients i WHERE i.ingredient_name = 'domates'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('un', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 16.5, 60.1
FROM ingredients i WHERE i.ingredient_name = 'un'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 27.3, 195.7
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates salçası', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 16.5, 13.5
FROM ingredients i WHERE i.ingredient_name = 'domates salçası'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('süt', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay bardağı', 103.0, 62.8
FROM ingredients i WHERE i.ingredient_name = 'süt'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 su bardağı', 800.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kaşar peyniri', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 yemek kaşığı', 27.0, 99.9
FROM ingredients i WHERE i.ingredient_name = 'kaşar peyniri'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('karabiber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.5, 6.3
FROM ingredients i WHERE i.ingredient_name = 'karabiber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Haşlanmış Yumurta', 'kahvaltı', 2, 8, '2 Kişilik', 'kolay', 'tencere', 292, 146, 12.7, 1.3, 9.6, '1. Oda sıcaklığındaki yumurtaları küçük bir tencereye koyup üzerini geçecek kadar soğuk su ve bir tutam tuz ekleyin.
2. Su kaynamaya başladıktan sonra rafadan için 4 dakika, kayısı kıvamı için 6 dakika, tam katı için 8-9 dakika haşlayın.
3. Sıcak sudan alıp soğuk sudan geçirerek kabuklarını soyun, pul biber ve tuzla servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Haşlanmış Yumurta');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Haşlanmış Yumurta' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('yumurta', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 adet', 200.0, 286.0
FROM ingredients i WHERE i.ingredient_name = 'yumurta'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 su bardağı', 600.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 6.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kırmızı pul biber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.2, 6.3
FROM ingredients i WHERE i.ingredient_name = 'kırmızı pul biber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Kaşarlı Tost', 'kahvaltı', 3, 5, '1 Kişilik', 'kolay', 'tost makinesi', 502, 502, 24.2, 30.5, 31.0, '1. Tost ekmeklerinin arasına kaşar peyniri dilimlerini yerleştirin.
2. Isıtılmış tost makinesine koyup peynir eriyip ekmekler kızarana kadar 4-5 dakika bastırarak pişirin.
3. Sıcakken üzerine tereyağı sürüp servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Kaşarlı Tost');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Kaşarlı Tost' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tost ekmeği', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 dilim', 60.0, 159.0
FROM ingredients i WHERE i.ingredient_name = 'tost ekmeği'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kaşar peyniri', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 dilim', 75.0, 277.5
FROM ingredients i WHERE i.ingredient_name = 'kaşar peyniri'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 9.1, 65.2
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Karışık Tost', 'kahvaltı', 5, 6, '1 Kişilik', 'kolay', 'tost makinesi', 631, 631, 27.8, 32.2, 43.0, '1. Sucuk dilimlerini ısınmış tost makinesinde 1 dakika ön pişirme yapın.
2. Tost ekmeğinin içine ince bir kat salça sürüp kaşar peyniri ve sucukları yerleştirin.
3. Tost makinesinde kızarıp kaşar eriyene kadar pişirin, üzerine tereyağı sürerek sıcak servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Karışık Tost');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Karışık Tost' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tost ekmeği', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 dilim', 60.0, 159.0
FROM ingredients i WHERE i.ingredient_name = 'tost ekmeği'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kaşar peyniri', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 dilim', 50.0, 185.0
FROM ingredients i WHERE i.ingredient_name = 'kaşar peyniri'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sucuk', 'Et & Şarküteri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '6 dilim', 48.0, 217.0
FROM ingredients i WHERE i.ingredient_name = 'sucuk'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates salçası', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 5.5, 4.5
FROM ingredients i WHERE i.ingredient_name = 'domates salçası'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 9.1, 65.2
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Su Böreği', 'atıştırmalık', 35, 40, '8 Kişilik', 'zor', 'fırın', 5086, 636, 18.6, 62.5, 34.5, '1. Yumurta, süt, eritilmiş tereyağı, sıvı yağ ve tuzu derin bir kapta çırpın.
2. Beyaz peyniri ufalayıp ince kıyılmış maydanozla karıştırın.
3. Yağlanmış fırın tepsisine yufkaları aralarına sos sürerek serin; orta kata peynirli harcı yayın.
4. Kalan sosu böreğin üzerine döküp 180 derece fırında üzeri nar gibi kızarana kadar 35-40 dakika pişirin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Su Böreği');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Su Böreği' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('yufka', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '5 adet', 800.0, 2280.0
FROM ingredients i WHERE i.ingredient_name = 'yufka'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('beyaz peynir', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '300 gr', 300.0, 792.0
FROM ingredients i WHERE i.ingredient_name = 'beyaz peynir'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('maydanoz', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 demet', 50.0, 18.0
FROM ingredients i WHERE i.ingredient_name = 'maydanoz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('yumurta', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 adet', 150.0, 214.5
FROM ingredients i WHERE i.ingredient_name = 'yumurta'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('süt', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 su bardağı', 412.0, 251.3
FROM ingredients i WHERE i.ingredient_name = 'süt'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '100 gr', 100.0, 717.0
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sıvı yağ', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '0.5 su bardağı', 92.0, 813.3
FROM ingredients i WHERE i.ingredient_name = 'sıvı yağ'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 6.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Çoban Salata', 'salata', 10, 0, '4 Kişilik', 'kolay', 'çiğ', 531, 133, 1.8, 9.8, 10.6, '1. Domates, salatalık, yeşil biber ve soğanı küçük küpler hâlinde doğrayın.
2. İnce kıyılmış maydanozu ekleyip geniş bir salata kasesinde harmanlayın.
3. Zeytinyağı, limon suyu ve tuzu ekleyip karıştırarak hemen servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Çoban Salata');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Çoban Salata' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 adet', 360.0, 64.8
FROM ingredients i WHERE i.ingredient_name = 'domates'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('salatalık', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 300.0, 45.0
FROM ingredients i WHERE i.ingredient_name = 'salatalık'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('yeşil biber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 40.0, 8.0
FROM ingredients i WHERE i.ingredient_name = 'yeşil biber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('soğan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 adet', 110.0, 44.0
FROM ingredients i WHERE i.ingredient_name = 'soğan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('maydanoz', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tutam', 3.0, 1.1
FROM ingredients i WHERE i.ingredient_name = 'maydanoz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 yemek kaşığı', 41.0, 362.0
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('limon suyu', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 30.0, 6.6
FROM ingredients i WHERE i.ingredient_name = 'limon suyu'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 6.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Mevsim Salata', 'salata', 10, 0, '4 Kişilik', 'kolay', 'çiğ', 556, 139, 2.2, 11.3, 10.6, '1. Marulu yıkayıp iri doğrayın, havucu rendeleyin ve mor lahanayı ince kıyın.
2. Dilimlenmiş salatalıkla tüm sebzeleri salata kasesinde birleştirin.
3. Zeytinyağı, limon suyu ve tuz ekleyip karıştırarak servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Mevsim Salata');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Mevsim Salata' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('marul', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '0.5 adet', 200.0, 30.0
FROM ingredients i WHERE i.ingredient_name = 'marul'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('havuç', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 140.0, 57.4
FROM ingredients i WHERE i.ingredient_name = 'havuç'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('mor lahana', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '0.25 adet', 250.0, 77.5
FROM ingredients i WHERE i.ingredient_name = 'mor lahana'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('salatalık', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 adet', 150.0, 22.5
FROM ingredients i WHERE i.ingredient_name = 'salatalık'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 yemek kaşığı', 41.0, 362.0
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('limon suyu', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 30.0, 6.6
FROM ingredients i WHERE i.ingredient_name = 'limon suyu'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 6.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Kısır', 'salata', 20, 0, '6 Kişilik', 'kolay', 'demleme', 1768, 295, 7.4, 47.8, 10.1, '1. İnce bulguru derin bir kaba alıp üzerine 2 su bardağı kaynar su dökün ve kapağını kapatarak 15 dakika şişmeye bırakın.
2. Domates ve biber salçası, zeytinyağı, nar ekşisi, limon suyu, tuz ve baharatları ekleyip bulgura iyice yedirin.
3. İnce doğranmış taze soğan, maydanoz, domates ve salatalığı ilave edip karıştırın.
4. Marul yapraklarıyla birlikte servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Kısır');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Kısır' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('ince bulgur', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 su bardağı', 300.0, 1026.0
FROM ingredients i WHERE i.ingredient_name = 'ince bulgur'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 su bardağı', 400.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates salçası', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 16.5, 13.5
FROM ingredients i WHERE i.ingredient_name = 'domates salçası'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('biber salçası', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 16.5, 14.8
FROM ingredients i WHERE i.ingredient_name = 'biber salçası'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('taze soğan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '5 sap', 75.0, 24.0
FROM ingredients i WHERE i.ingredient_name = 'taze soğan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('maydanoz', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '0.5 demet', 25.0, 9.0
FROM ingredients i WHERE i.ingredient_name = 'maydanoz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 adet', 240.0, 43.2
FROM ingredients i WHERE i.ingredient_name = 'domates'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('salatalık', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 adet', 150.0, 22.5
FROM ingredients i WHERE i.ingredient_name = 'salatalık'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 yemek kaşığı', 54.6, 482.7
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('nar ekşisi', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 39.0, 105.3
FROM ingredients i WHERE i.ingredient_name = 'nar ekşisi'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('limon suyu', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 30.0, 6.6
FROM ingredients i WHERE i.ingredient_name = 'limon suyu'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kırmızı pul biber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 4.5, 12.7
FROM ingredients i WHERE i.ingredient_name = 'kırmızı pul biber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kimyon', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.0, 7.5
FROM ingredients i WHERE i.ingredient_name = 'kimyon'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Mercimek Köftesi', 'atıştırmalık', 20, 20, '6 Kişilik', 'orta', 'tencere', 1946, 324, 11.8, 49.7, 10.4, '1. Yıkanmış kırmızı mercimeği 3 su bardağı su ile iyice yumuşayıp suyunu hafif çekene kadar haşlayın.
2. Ocaktan alıp ince bulguru ekleyin, karıştırıp kapağını kapatarak 15 dakika demlendirin.
3. Tavada zeytinyağı ile ince doğranmış soğanı ve salçaları kavurup bulgurlu karışıma ekleyin.
4. Baharatlar, limon suyu, taze soğan ve maydanozu katıp yoğurun, elinizle sıkarak şekil verip servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Mercimek Köftesi');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Mercimek Köftesi' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kırmızı mercimek', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 su bardağı', 160.0, 572.8
FROM ingredients i WHERE i.ingredient_name = 'kırmızı mercimek'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('ince bulgur', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1.5 su bardağı', 225.0, 769.5
FROM ingredients i WHERE i.ingredient_name = 'ince bulgur'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('soğan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 adet', 110.0, 44.0
FROM ingredients i WHERE i.ingredient_name = 'soğan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('domates salçası', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 16.5, 13.5
FROM ingredients i WHERE i.ingredient_name = 'domates salçası'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('biber salçası', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 16.5, 14.8
FROM ingredients i WHERE i.ingredient_name = 'biber salçası'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 yemek kaşığı', 54.6, 482.7
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('taze soğan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 sap', 60.0, 19.2
FROM ingredients i WHERE i.ingredient_name = 'taze soğan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('maydanoz', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '0.5 demet', 25.0, 9.0
FROM ingredients i WHERE i.ingredient_name = 'maydanoz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('limon suyu', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 30.0, 6.6
FROM ingredients i WHERE i.ingredient_name = 'limon suyu'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kimyon', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.0, 7.5
FROM ingredients i WHERE i.ingredient_name = 'kimyon'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kırmızı pul biber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.2, 6.3
FROM ingredients i WHERE i.ingredient_name = 'kırmızı pul biber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 su bardağı', 600.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Patates Salatası', 'salata', 15, 20, '4 Kişilik', 'kolay', 'haşlama', 1000, 250, 3.6, 28.6, 14.1, '1. Patatesleri kabuklu olarak haşlayın, soyup ılındıktan sonra küp küp doğrayın.
2. İnce kıyılmış taze soğan ve maydanozu patateslere ekleyin.
3. Zeytinyağı, limon suyu, sumak, pul biber ve tuzu karıştırıp salataya gezdirerek harmanlayın.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Patates Salatası');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Patates Salatası' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('patates', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 adet', 600.0, 462.0
FROM ingredients i WHERE i.ingredient_name = 'patates'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('taze soğan', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 sap', 60.0, 19.2
FROM ingredients i WHERE i.ingredient_name = 'taze soğan'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('maydanoz', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '0.5 demet', 25.0, 9.0
FROM ingredients i WHERE i.ingredient_name = 'maydanoz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 yemek kaşığı', 54.6, 482.7
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('limon suyu', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 yemek kaşığı', 45.0, 9.9
FROM ingredients i WHERE i.ingredient_name = 'limon suyu'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sumak', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 4.5, 10.8
FROM ingredients i WHERE i.ingredient_name = 'sumak'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kırmızı pul biber', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.2, 6.3
FROM ingredients i WHERE i.ingredient_name = 'kırmızı pul biber'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 12.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Haydari', 'salata', 10, 2, '4 Kişilik', 'kolay', 'çiğ', 729, 182, 9.4, 4.6, 13.8, '1. Küçük tavada tereyağını eritip kuru naneyi 10 saniye kokusu çıkana kadar çevirin ve soğutun.
2. Süzme yoğurt, çatalla ezilmiş beyaz peynir, rendelenmiş sarımsak, ince kıyılmış dereotu ve tuzu karıştırın.
3. Naneli tereyağını ekleyip harmanlayın, servis tabağına alıp üzerine zeytinyağı gezdirin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Haydari');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Haydari' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('süzme yoğurt', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1.5 su bardağı', 330.0, 363.0
FROM ingredients i WHERE i.ingredient_name = 'süzme yoğurt'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('beyaz peynir', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '50 gr', 50.0, 132.0
FROM ingredients i WHERE i.ingredient_name = 'beyaz peynir'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sarımsak', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 diş', 5.0, 7.5
FROM ingredients i WHERE i.ingredient_name = 'sarımsak'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('dereotu', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tutam', 3.0, 1.3
FROM ingredients i WHERE i.ingredient_name = 'dereotu'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 13.7, 97.9
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('kuru nane', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 2.5, 7.1
FROM ingredients i WHERE i.ingredient_name = 'kuru nane'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('zeytinyağı', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 13.7, 120.7
FROM ingredients i WHERE i.ingredient_name = 'zeytinyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '0.5 çay kaşığı', 3.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Sütlaç', 'tatlı', 10, 30, '6 Kişilik', 'kolay', 'tencere', 1690, 282, 6.5, 51.8, 5.8, '1. Yıkanmış pirinci 2 su bardağı suyla iyice yumuşayana kadar haşlayın.
2. Sütü ekleyip kaynatın, ardından toz şekeri ilave edip 10 dakika kısık ateşte pişirin.
3. Az soğuk sütle açtığınız nişastayı ve vanilyayı ekleyip kıvam alana kadar 5 dakika karıştırarak pişirin.
4. Kaselere paylaştırıp soğutun, üzerine tarçın serperek servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Sütlaç');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Sütlaç' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('süt', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 litre', 1030.0, 628.3
FROM ingredients i WHERE i.ingredient_name = 'süt'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('pirinç', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '0.5 su bardağı', 85.0, 310.2
FROM ingredients i WHERE i.ingredient_name = 'pirinç'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 su bardağı', 400.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('toz şeker', 'Tatlı & Kuruyemiş');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 su bardağı', 170.0, 657.9
FROM ingredients i WHERE i.ingredient_name = 'toz şeker'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('nişasta', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 18.0, 68.6
FROM ingredients i WHERE i.ingredient_name = 'nişasta'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('vanilya', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 paket', 5.0, 19.0
FROM ingredients i WHERE i.ingredient_name = 'vanilya'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tarçın', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.5, 6.2
FROM ingredients i WHERE i.ingredient_name = 'tarçın'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Kazandibi', 'tatlı', 10, 30, '6 Kişilik', 'orta', 'tencere', 1669, 278, 5.8, 47.8, 7.6, '1. Süt, toz şeker, pirinç unu ve nişastayı tencerede sürekli karıştırarak koyu muhallebi kıvamına gelene kadar pişirin; vanilyayı ekleyin.
2. Geniş bir tepsiyi tereyağıyla yağlayıp tabanına pudra şekeri serpin.
3. Muhallebiyi tepsiye döküp ocağın üzerinde çevirerek altını karamelize edin.
4. Buzdolabında 3 saat soğutup dilimleyerek rulo şeklinde servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Kazandibi');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Kazandibi' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('süt', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 litre', 1030.0, 628.3
FROM ingredients i WHERE i.ingredient_name = 'süt'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('toz şeker', 'Tatlı & Kuruyemiş');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 su bardağı', 170.0, 657.9
FROM ingredients i WHERE i.ingredient_name = 'toz şeker'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('pirinç unu', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 yemek kaşığı', 27.0, 98.8
FROM ingredients i WHERE i.ingredient_name = 'pirinç unu'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('nişasta', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '3 yemek kaşığı', 27.0, 102.9
FROM ingredients i WHERE i.ingredient_name = 'nişasta'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 yemek kaşığı', 13.7, 97.9
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('vanilya', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 paket', 5.0, 19.0
FROM ingredients i WHERE i.ingredient_name = 'vanilya'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('pudra şekeri', 'Tatlı & Kuruyemiş');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 yemek kaşığı', 16.5, 64.2
FROM ingredients i WHERE i.ingredient_name = 'pudra şekeri'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Un Helvası', 'tatlı', 5, 25, '6 Kişilik', 'kolay', 'tencere', 3238, 540, 5.2, 71.6, 27.0, '1. Şerbet için toz şeker ve sıcak suyu ayrı bir kapta şeker eriyene kadar karıştırın.
2. Tencerede tereyağı ve sıvı yağı eritip unu ekleyin, kısık ateşte sürekli karıştırarak rengi koyulaşana kadar 15-20 dakika kavurun.
3. İri kırılmış cevizi ekleyip şerbeti dikkatlice dökün ve hızlıca karıştırarak toparlayın.
4. Kaşıkla şekil vererek ılık servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Un Helvası');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Un Helvası' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('un', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 su bardağı', 220.0, 800.8
FROM ingredients i WHERE i.ingredient_name = 'un'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tereyağı', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '100 gr', 100.0, 717.0
FROM ingredients i WHERE i.ingredient_name = 'tereyağı'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('sıvı yağ', 'Yağ & Sos');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '0.5 çay bardağı', 46.0, 406.6
FROM ingredients i WHERE i.ingredient_name = 'sıvı yağ'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('toz şeker', 'Tatlı & Kuruyemiş');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1.5 su bardağı', 255.0, 986.9
FROM ingredients i WHERE i.ingredient_name = 'toz şeker'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 su bardağı', 400.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('ceviz', 'Tatlı & Kuruyemiş');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '0.5 su bardağı', 50.0, 327.0
FROM ingredients i WHERE i.ingredient_name = 'ceviz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Ayran', 'içecek', 3, 0, '2 Kişilik', 'kolay', 'çiğ', 188, 94, 5.4, 7.3, 5.1, '1. Yoğurdu ve tuzu derin bir kapta pürüzsüz olana kadar çırpın.
2. Soğuk suyu azar azar ekleyip köpürene kadar çırpmaya devam edin ve bardaklara doldurun.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Ayran');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Ayran' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('yoğurt', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1.5 su bardağı', 309.0, 188.5
FROM ingredients i WHERE i.ingredient_name = 'yoğurt'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1.5 su bardağı', 300.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tuz', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '0.5 çay kaşığı', 3.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'tuz'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Limonata', 'içecek', 15, 0, '6 Kişilik', 'kolay', 'çiğ', 775, 129, 0.7, 34.6, 0.2, '1. Limonların sarı kabuklarını rendeleyip toz şekerle birlikte elinizle 2-3 dakika ovun.
2. Limonların suyunu sıkıp şekerli kabuklara ekleyin ve üzerine 1 litre soğuk su dökün.
3. Şeker tamamen eriyince ince süzgeçten geçirip taze nane yapraklarıyla soğuk servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Limonata');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Limonata' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('limon', 'Sebze & Meyve');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '4 adet', 400.0, 116.0
FROM ingredients i WHERE i.ingredient_name = 'limon'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('toz şeker', 'Tatlı & Kuruyemiş');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 su bardağı', 170.0, 657.9
FROM ingredients i WHERE i.ingredient_name = 'toz şeker'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 litre', 1000.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('taze nane', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tutam', 3.0, 1.3
FROM ingredients i WHERE i.ingredient_name = 'taze nane'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Türk Kahvesi', 'içecek', 2, 4, '2 Kişilik', 'kolay', 'cezve', 54, 27, 0.0, 4.2, 0.0, '1. Cezveye soğuk su, kahve ve isteğe göre toz şekeri koyup iyice karıştırın.
2. En kısık ateşte karıştırmadan kabarmasını bekleyin; üstteki köpüğü fincanlara paylaştırın.
3. Bir taşım daha kabartıp fincanlara yavaşça dökerek servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Türk Kahvesi');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Türk Kahvesi' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('su', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 türk kahve fincanı', 140.0, 0.0
FROM ingredients i WHERE i.ingredient_name = 'su'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('türk kahvesi', 'Temel Gıda');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 tatlı kaşığı', 14.0, 21.0
FROM ingredients i WHERE i.ingredient_name = 'türk kahvesi'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('toz şeker', 'Tatlı & Kuruyemiş');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 çay kaşığı', 8.5, 32.9
FROM ingredients i WHERE i.ingredient_name = 'toz şeker'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

INSERT INTO recipes (recipe_name, category, prep_time_minutes, cook_time_minutes, servings, difficulty, cooking_method, total_calories, calories_per_serving, protein_g, carbs_g, fat_g, instructions)
SELECT 'Salep', 'içecek', 3, 10, '2 Kişilik', 'kolay', 'tencere', 346, 173, 6.7, 22.1, 6.8, '1. Soğuk süt, toz şeker ve nişastayı küçük bir tencerede pürüzsüz olana kadar çırpın.
2. Orta-kısık ateşte sürekli karıştırarak kıvam alıp kaynayana kadar 8-10 dakika pişirin.
3. Fincanlara döküp üzerine bol tarçın serperek sıcak servis edin.'
WHERE NOT EXISTS (SELECT 1 FROM recipes WHERE recipe_name = 'Salep');
SET @rid = (SELECT recipe_id FROM recipes WHERE recipe_name = 'Salep' LIMIT 1);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('süt', 'Süt Ürünleri');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 su bardağı', 412.0, 251.3
FROM ingredients i WHERE i.ingredient_name = 'süt'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('nişasta', 'Bakliyat & Tahıl');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 tatlı kaşığı', 6.0, 22.9
FROM ingredients i WHERE i.ingredient_name = 'nişasta'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('toz şeker', 'Tatlı & Kuruyemiş');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '2 tatlı kaşığı', 17.0, 65.8
FROM ingredients i WHERE i.ingredient_name = 'toz şeker'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);
INSERT IGNORE INTO ingredients (ingredient_name, category) VALUES ('tarçın', 'Baharat & Katkı');
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, unit_amount, estimated_grams, calories_kcal)
SELECT @rid, i.ingredient_id, '1 çay kaşığı', 2.5, 6.2
FROM ingredients i WHERE i.ingredient_name = 'tarçın'
AND NOT EXISTS (SELECT 1 FROM recipe_ingredients ri WHERE ri.recipe_id = @rid AND ri.ingredient_id = i.ingredient_id);

SELECT COUNT(*) AS toplam_tarif_sayisi FROM recipes;