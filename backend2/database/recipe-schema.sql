CREATE TABLE IF NOT EXISTS recipes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    instructions TEXT NOT NULL,
    prep_time_minutes INT NOT NULL DEFAULT 0,
    cook_time_minutes INT NOT NULL DEFAULT 0,
    servings INT NOT NULL DEFAULT 1,
    total_calories DECIMAL(8, 2) NOT NULL DEFAULT 0.00,
    calories_per_serving DECIMAL(8, 2) NOT NULL DEFAULT 0.00,
    category VARCHAR(50),
    difficulty ENUM('kolay', 'orta', 'zor') DEFAULT 'orta',
    diet_type VARCHAR(50) DEFAULT 'standart',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;