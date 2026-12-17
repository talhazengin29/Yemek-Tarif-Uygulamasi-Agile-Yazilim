# Backend Kodlama Standartları

## 1. Kullanılan Teknolojiler
- Çalışma Ortamı: Node.js
- Framework: Express.js
- Veritabanı: MySQL
- Dil: JavaScript (ES6+)

## 2. Klasör Yapısı
backend/src/
├── config/       # Veritabanı ve ortam ayarları
├── controllers/  # HTTP istek ve yanıt yönetimi
├── models/       # Veritabanı sorguları
├── routes/       # API endpoint tanımları
└── services/     # İş kuralları ve doğrulamalar

## 3. İsimlendirme Kuralları
- Dosya İsimleri: camelCase (örn. preferenceService.js, mealHistoryService.js)
- Değişken ve Fonksiyonlar: camelCase (örn. getUserPreferences, totalCalories)
- Sabitler: UPPER_SNAKE_CASE (örn. MAX_CALORIE_LIMIT)
- Veritabanı Tablo ve Sütunları: snake_case (örn. user_preferences, created_at)

## 4. Hata ve Kod Düzeni
- Her servis fonksiyonu try/catch ile hata yönetmelidir.
- Gizli bilgiler (DB şifresi, API anahtarı vb.) .env dosyasında tutulur, GitHub'a gönderilmez.