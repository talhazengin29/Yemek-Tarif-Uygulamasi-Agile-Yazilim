# AI Öneri ve Kalori API Dokümantasyonu (4. Hafta — Proje Geneli Teslimatı)

Bu doküman, `scripts/recommender.py` (öneri motoru) ve `scripts/nutrition.py` (kalori motoru) modüllerinin Backend API uç noktalarına entegrasyon sözleşmesini içerir.

## 1. Öneri Uç Noktası (`POST /api/recipes/recommend`)

### Örnek İstek (Request JSON)
```json
{
  "user_ingredients": ["yumurta", "domates", "kuru soğan", "tere yağı", "tuz"],
  "diet_type": "vejetaryen",
  "excluded_allergens": ["gluten"],
  "disliked_ingredients": ["kereviz"],
  "category": "kahvaltı",
  "max_calories": 500,
  "max_cook_time": 30,
  "top_k": 5
}
```

### Örnek Yanıt (Response JSON)
```json
{
  "count": 1,
  "recipes": [
    {
      "tarif_adi": "Soğanlı Domatesli Yumurta",
      "kategori": "kahvaltı",
      "zorluk": "kolay",
      "porsiyon_basi_kalori_kcal": 215,
      "beslenme_turu": "vejetaryen",
      "ogun_turu": "kahvalti",
      "alerjenler": ["sut", "yumurta"],
      "eslesen_malzeme_sayisi": 5,
      "toplam_malzeme_sayisi": 7,
      "eslesme_yuzdesi": 71.4,
      "eslesen_malzemeler": ["domates", "soğan", "tereyağı", "tuz", "yumurta"],
      "eksik_malzemeler": ["domates salçası", "zeytinyağı"]
    }
  ]
}
```

## 2. AI Sohbet Bağlamı (`build_ai_context`)
Kullanıcı bir tarif seçtiğinde Backend `engine.build_ai_context(recipe_name)` çıktısını LLM'in (Gemini / Groq) sistem bağlamına ekleyerek malzemeler, adımlar ve kalori/makrolara dayalı yanıt üretir.

## 3. Doğrulama Sonuçları
Otomatik test senaryoları `data/recommendation-test-cases.csv` ve `scripts/test_recommender.py` içinde yer almakta olup tüm temel, alerjen, beslenme türü, kalori ve boş giriş senaryoları doğrulanmıştır.
