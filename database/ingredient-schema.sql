CREATE TABLE IF NOT EXISTS ingredients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50),
    default_unit ENUM('g', 'ml', 'adet', 'yemek_kasigi', 'cay_kasigi', 'su_bardagi') NOT NULL DEFAULT 'g',
    calories_per_unit DECIMAL(8, 2) NOT NULL DEFAULT 0.00,
    is_allergen BOOLEAN NOT NULL DEFAULT FALSE,
    allergen_type VARCHAR(50) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;