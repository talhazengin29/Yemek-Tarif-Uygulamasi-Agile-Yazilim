# 🤖 AI Tarif Öneri Algoritması ve Backend Entegrasyon Dokümantasyonu

Bu doküman, `scripts/recommender.py` dosyasında geliştirilen **Tarif Öneri Algoritması (v1)** ve **AI Sohbet Asistanı Bağlam (Context) Üreticisi** modülünün çalışma mantığını, test sonuçlarını ve Backend API entegrasyon örneğini açıklar.

---

## 1. Algoritma Nasıl Çalışır?

`RecipeRecommender` sınıfı sıfır dış bağımlılıkla (saf Python) çalışır ve 4 adımda öneri üretir:

1. **Girdi Standartlaştırma:** Kullanıcının girdiği malzemeler (`["kuru soğan", "tere yağı", "yumurta"]`) küçük harfe çevrilir ve `clean_data.INGREDIENT_SYNONYMS` sözlüğünden geçirilerek standart isimlere (`["soğan", "tereyağı", "yumurta"]`) dönüştürülür.
2. **Çoklu Filtreleme (6 Ana Kriter + Kalori):** İsteğe bağlı olarak `category`, `difficulty`, `max_cook_time`, `max_prep_time`, `cooking_method` ve `max_calories` (porsiyon başı maksimum kcal) filtreleri uygulanır.
3. **IDF Ağırlıklı Eşleştirme ve Skorlama:**
   * Her tarif için kullanıcının elindeki malzemelerle kesişim (`eslesen_malzeme_sayisi`), toplam malzeme oranı (`eslesme_yuzdesi`) ve **IDF (Inverse Document Frequency)** skoru hesaplanır.
   * *IDF Neden Önemli?* Tuz veya su gibi her tarifte geçen malzemeler yerine, `"patlıcan"`, `"tavuk göğsü"`, `"kaşar peyniri"` gibi ayırt edici malzemeleri eşleşen tarifler eşitlik durumunda öne çıkar.
4. **Sıralama Kuralı:**
   * 1. Öncelik: `eslesen_malzeme_sayisi` (Yüksek → Düşük)
   * 2. Öncelik: `eslesme_yuzdesi` (Yüksek → Düşük)
   * 3. Öncelik: `idf_skoru` (Yüksek → Düşük)

---

## 2. AI Sohbet Asistanı Bağlamı (`build_ai_context`)

Kullanıcı bir tarifi seçip AI sohbet asistanına soru sorduğunda (örn. *"Tereyağı yerine ne kullanabilirim?"* veya *"Bu tarif diyete uygun mu?"*), `engine.build_ai_context("Soğanlı Domatesli Yumurta")` fonksiyonu tarifin tüm malzemelerini, yapılış adımlarını ve porsiyon başı kalori/makro bilgilerini yapılandırılmış metin olarak döndürür. Backend bu metni LLM'in (Gemini / Groq) `system_prompt` alanına vererek halüsinasyonsuz yanıt üretir.

---

## 3. Backend (FastAPI) Entegrasyon Örneği

Backend ekibi (`Faruk` & `Kemal`) öneri motorunu doğrudan API'ye şu şekilde bağlayabilir:

```python
from fastapi import FastAPI
from pydantic import BaseModel
from scripts.recommender import RecipeRecommender

app = FastAPI()
recommender = RecipeRecommender("data/recipes_with_calories.json")

class RecommendRequest(BaseModel):
    ingredients: list[str]
    category: str | None = None
    difficulty: str | None = None
    max_cook_time: int | None = None
    max_calories: int | None = None
    top_k: int = 10

@app.post("/api/recipes/recommend")
def get_recommendations(req: RecommendRequest):
    results = recommender.recommend(
        user_ingredients=req.ingredients,
        category=req.category,
        difficulty=req.difficulty,
        max_cook_time=req.max_cook_time,
        max_calories=req.max_calories,
        top_k=req.top_k,
    )
    return {"count": len(results), "recipes": results}
```

---

## 4. Otomatik Test Verileri ve Sonuçları

Test senaryoları `data/recommender_test_cases.json` dosyasında tutulur ve `python scripts/test_recommender.py` komutuyla çalıştırılır.

| Test Kodu | Senaryo | Sonuç |
| :--- | :--- | :--- |
| **TS-01** | Kahvaltı temel malzemeleriyle yüksek eşleşme (`Soğanlı Domatesli Yumurta` 5/5) | ✅ PASS |
| **TS-02** | Eş anlamlı / hatalı yazım toleransı (`kuru soğan`, `tere yağı`) | ✅ PASS |
| **TS-03** | Çoklu filtre (`ana yemek` + `kolay` + `<= 30 dk`) | ✅ PASS |
| **TS-04** | Kalori filtresi (`max_calories <= 350 kcal`) | ✅ PASS |
| **TS-05** | Eşleşmeyen egzotik malzeme (sıfır sonuç güvenliği) | ✅ PASS |
| **TS-06** | Boş malzeme listesi (`[]`) güvenliği | ✅ PASS |
| **TS-07** | AI sohbet asistanı bağlam (`build_ai_context`) üretimi | ✅ PASS |
