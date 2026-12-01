USE recipe_app_db;

-- 1. Mevcut 'recipes' tablosuna kalori ve makro sütunlarını ekle
ALTER TABLE recipes
    ADD COLUMN total_calories INT DEFAULT 0 AFTER cooking_method,
    ADD COLUMN calories_per_serving INT DEFAULT 0 AFTER total_calories,
    ADD COLUMN protein_g DECIMAL(6,1) DEFAULT 0.0 AFTER calories_per_serving,
    ADD COLUMN carbs_g DECIMAL(6,1) DEFAULT 0.0 AFTER protein_g,
    ADD COLUMN fat_g DECIMAL(6,1) DEFAULT 0.0 AFTER carbs_g;

-- 2. Mevcut 'recipe_ingredients' tablosuna tahmini gram ve kalori sütunlarını ekle
ALTER TABLE recipe_ingredients
    ADD COLUMN estimated_grams DECIMAL(7,1) DEFAULT NULL AFTER unit_amount,
    ADD COLUMN calories_kcal DECIMAL(7,1) DEFAULT NULL AFTER estimated_grams;

-- 3. Malzeme Kalori Referans Tablosunu Oluştur (100g Bazlı)
CREATE TABLE IF NOT EXISTS ingredient_nutrition (
    nutrition_id INT AUTO_INCREMENT PRIMARY KEY,
    ingredient_id INT NOT NULL UNIQUE,
    kcal_per_100g DECIMAL(6,1) NOT NULL DEFAULT 0.0,
    protein_g DECIMAL(5,1) DEFAULT 0.0,
    carb_g DECIMAL(5,1) DEFAULT 0.0,
    fat_g DECIMAL(5,1) DEFAULT 0.0,
    FOREIGN KEY (ingredient_id) REFERENCES ingredients(ingredient_id) ON DELETE CASCADE
);

-- Kontrol: 6 tabloyu görmelisin
SHOW TABLES;
