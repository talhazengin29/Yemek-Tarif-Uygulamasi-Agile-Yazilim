CREATE DATABASE IF NOT EXISTS recipe_app_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE recipe_app_db;

-- 1. Tarifler Tablosu
CREATE TABLE IF NOT EXISTS recipes (
    recipe_id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    prep_time_minutes INT DEFAULT 15,
    cook_time_minutes INT DEFAULT 25,
    servings VARCHAR(100) DEFAULT '4 Kişilik',
    difficulty VARCHAR(50) DEFAULT 'orta',
    cooking_method VARCHAR(100) DEFAULT 'Genel',
    instructions TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Malzemeler Ana Tablosu
CREATE TABLE IF NOT EXISTS ingredients (
    ingredient_id INT AUTO_INCREMENT PRIMARY KEY,
    ingredient_name VARCHAR(150) NOT NULL UNIQUE,
    category VARCHAR(100) DEFAULT 'Genel'
);

-- 3. Tarif - Malzeme İlişki (Köprü) Tablosu
CREATE TABLE IF NOT EXISTS recipe_ingredients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    recipe_id INT NOT NULL,
    ingredient_id INT NOT NULL,
    unit_amount VARCHAR(100),
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    FOREIGN KEY (ingredient_id) REFERENCES ingredients(ingredient_id) ON DELETE CASCADE
);