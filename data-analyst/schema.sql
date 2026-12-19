CREATE DATABASE IF NOT EXISTS recipe_app_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE recipe_app_db;

-- 1. Tarifler Tablosu (Kalori ve Makro Besin Değerleri Dahil)
CREATE TABLE IF NOT EXISTS recipes (
    recipe_id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    prep_time_minutes INT DEFAULT 15,
    cook_time_minutes INT DEFAULT 25,
    servings VARCHAR(100) DEFAULT '4 Kişilik',
    difficulty VARCHAR(50) DEFAULT 'orta',
    cooking_method VARCHAR(100) DEFAULT 'Genel',
    total_calories INT DEFAULT 0,
    calories_per_serving INT DEFAULT 0,
    protein_g DECIMAL(6,1) DEFAULT 0.0,
    carbs_g DECIMAL(6,1) DEFAULT 0.0,
    fat_g DECIMAL(6,1) DEFAULT 0.0,
    instructions TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Malzemeler Ana Tablosu
CREATE TABLE IF NOT EXISTS ingredients (
    ingredient_id INT AUTO_INCREMENT PRIMARY KEY,
    ingredient_name VARCHAR(150) NOT NULL UNIQUE,
    category VARCHAR(100) DEFAULT 'Temel Gıda'
);

-- 3. Malzeme Kalori ve Besin Değeri Referans Tablosu (100g Bazlı)
CREATE TABLE IF NOT EXISTS ingredient_nutrition (
    nutrition_id INT AUTO_INCREMENT PRIMARY KEY,
    ingredient_id INT NOT NULL UNIQUE,
    kcal_per_100g DECIMAL(6,1) NOT NULL DEFAULT 0.0,
    protein_g DECIMAL(5,1) DEFAULT 0.0,
    carb_g DECIMAL(5,1) DEFAULT 0.0,
    fat_g DECIMAL(5,1) DEFAULT 0.0,
    FOREIGN KEY (ingredient_id) REFERENCES ingredients(ingredient_id) ON DELETE CASCADE
);

-- 4. Tarif - Malzeme İlişki (Köprü) Tablosu
CREATE TABLE IF NOT EXISTS recipe_ingredients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_id INT NOT NULL,
    ingredient_id INT NOT NULL,
    unit_amount VARCHAR(100),
    estimated_grams DECIMAL(7,1) DEFAULT NULL,
    calories_kcal DECIMAL(7,1) DEFAULT NULL,
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    FOREIGN KEY (ingredient_id) REFERENCES ingredients(ingredient_id) ON DELETE CASCADE
);

-- 5. Kullanıcılar Tablosu (Backend Auth ve Favoriler İlişkisi İçin Temel Tablo)
CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 6. Kullanıcı Favorileri Ara (Köprü) Tablosu
CREATE TABLE IF NOT EXISTS user_favorites (
    favorite_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    recipe_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_user_recipe (user_id, recipe_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id) ON DELETE CASCADE
);
