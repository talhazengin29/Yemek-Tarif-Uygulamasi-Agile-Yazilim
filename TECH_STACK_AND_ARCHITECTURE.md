# 🏗️ Teknoloji Yığını, AI Kütüphaneleri ve Sistem Mimarisi

Bu doküman, **AI Destekli Akıllı Yemek Uygulaması** projesinin veritabanı, veri işleme, yapay zeka kütüphane seçenekleri ve yüksek seviye sistem mimarisi kararlarını içerir.

---

## 1. Onaylanan Teknoloji Yığını (Veri & Veritabanı Katmanı)

| Katman | Seçilen Teknoloji | Seçim Gerekçesi |
| :--- | :--- | :--- |
| **Veritabanı (RDBMS)** | **MySQL 8.0** (`utf8mb4_unicode_ci`) | 3NF ilişkisel yapı (Tarif ↔ Malzeme N-M köprü tablosu), Türkçe karakter desteği, hızlı `JOIN` / `GROUP BY` filtreleme ve Backend ORM uyumu. |
| **Veritabanı Yönetimi** | **DBeaver** | ER diyagramı üretimi, canlı SQL sorgu testleri ve tablo doğrulama. |
| **Veri İşleme & ETL** | **Python 3** (`pandas`, `json`, `csv`, `mysql-connector-python`) | Ham JSON ve CSV kalori referanslarının temizlenmesi, standartlaştırılması ve MySQL'e aktarılması. |
| **Öneri Motoru (v1)** | **Saf Python (IDF + Küme Eşleştirme)** | Sıfır ek bağımlılıkla Backend API'ye (FastAPI / Flask) doğrudan import edilebilen hızlı ilk sürüm öneri motoru. |

---

## 2. AI ve Öneri Sistemi Kütüphane Seçenekleri

Projenin hem **Malzemeye Göre Tarif Önerisi** hem de **Tarif İçi AI Sohbet Asistanı** modülleri için değerlendirilen kütüphaneler:

### A) Tarif Öneri & Eşleştirme Kütüphaneleri
1. **Pure Python (`math`, `collections`) — *İlk Sürüm (v1) Seçimi*:**
   * *Artıları:* Dış bağımlılık yok, milisaniyeler içinde yanıt, 3.320 tariflik veri setinde yüksek doğruluk.
   * *Kullanım:* `scripts/recommender.py` içinde IDF ağırlıklı eşleşme ve 6 kriter + kalori filtreleme.
2. **Scikit-learn (`TfidfVectorizer`, `cosine_similarity`):**
   * *Artıları:* Veri seti 50.000+ tarife çıktığında vektör tabanlı benzerlik ve içerik bazlı öneri (Content-Based Filtering) için ideal.
3. **RapidFuzz / FuzzyWuzzy:**
   * *Artıları:* Kullanıcının serbest metin yazım hatalarını (örn. `"sogan"` → `"soğan"`, `"domates salcasi"` → `"domates salçası"`) toleranslı eşleştirme.
4. **Sentence-Transformers (HuggingFace):**
   * *Artıları:* Anlamsal arama (örn. *"akşama hafif ve proteinli bir şey"* sorgusu için embedding tabanlı arama).

### B) AI Sohbet Asistanı (LLM) Seçenekleri
1. **Google Gemini API (`google-genai`) — *Önerilen*:**
   * *Artıları:* Güçlü Türkçe dil başarımı, ücretsiz/düşük maliyetli geliştirme kotası, tarif bağlamı (RAG context) ile yüksek uyumluluk.
2. **Groq API (`groq` — Llama 3 modelleri):**
   * *Artıları:* Çok düşük gecikme süresi (hızlı sohbet yanıtı), ham veri temizliğinde kanıtlanmış performans.
3. **OpenAI API (`openai`):**
   * *Artıları:* Geniş ekosistem ve kararlı JSON çıktısı (Structured Outputs).

---

## 3. Yüksek Seviye Sistem Mimarisi Diyagramı

```mermaid
flowchart LR
    U["Kullanıcı (Web / Mobil)"] --> FE["Frontend Arayüzü\n(Malzeme Girişi, Filtre, Chatbot)"]
    FE <-->|"REST API (JSON)"| BE["Backend API\n(Python / FastAPI)"]

    subgraph Data_and_AI["Veri & AI Katmanı"]
        BE <-->|"SQL Sorguları"| DB[("MySQL 8.0\nrecipes, ingredients,\ningredient_nutrition,\nrecipe_ingredients,\nusers, user_favorites")]
        BE <-->|"recommend()"| REC["Tarif Öneri Motoru\n(scripts/recommender.py)"]
        BE <-->|"build_ai_context() + Soru"| LLM["AI Sohbet Asistanı\n(Gemini / Groq LLM API)"]
    end

    subgraph ETL["Veri Hattı (Offline ETL)"]
        RAW["Ham Tarif JSON\n(3.320 Tarif)"] --> CLEAN["clean_data.py\n(NaN + 53 Eş Anlamlı)"]
        NUT["nutrition_reference.csv\n(178 Malzeme Kalori)"] --> CAL["add_calories.py\n(Kalori & Makro Hesaplama)"]
        CLEAN --> CAL
        CAL --> IMP["import_to_mysql.py"]
        IMP --> DB
    end
```

---

## 4. Katmanlar Arası Sorumluluk Paylaşımı
* **Data Analyst (Miraç & Oktay):** Veri toplama, temizleme, malzeme standartlaştırma, kalori hesaplama, MySQL 3NF şeması, ilk öneri algoritması (`recommender.py`) ve test senaryoları.
* **Backend Developers (Faruk & Kemal):** REST API uç noktaları (`/recipes/recommend`, `/recipes/{id}`, `/favorites`, `/chat`), MySQL bağlantısı, kullanıcı kimlik doğrulama (Auth) ve LLM API entegrasyonu.
* **Frontend & UI/UX (Sude, Meryem, Ayşegül):** Malzeme giriş ekranı, filtre kartları, tarif detay & kalori görünümü ve chatbot arayüzü.
