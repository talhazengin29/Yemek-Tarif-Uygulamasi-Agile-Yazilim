"""
AI Destekli Tarif Öneri Algoritması (v1 - Basit Versiyon)
---------------------------------------------------------
Backend API'ye (FastAPI / Flask) doğrudan entegre edilebilecek, sıfır dış
bağımlılıklı (Pure Python) tarif öneri ve AI sohbet bağlamı (context) modülü.

Özellikler:
- Kullanıcı malzeme girişlerini standartlaştırır (örn: "kuru soğan" -> "soğan").
- Eşleşen malzeme sayısı, eşleşme yüzdesi ve nadir malzeme bonusu (IDF) ile skorlar.
- 6 ana kritere + porsiyon başı maksimum kaloriye göre filtreleme yapar.
- Seçilen tarif için LLM (Gemini / Groq / OpenAI) sohbet asistanına gönderilecek
  hazır sistem bağlamı (RAG context) üretir.
"""

import json
import math
import os
from collections import Counter

from clean_data import INGREDIENT_SYNONYMS

DEFAULT_DATA_PATH = (
    "data/recipes_with_calories.json"
    if os.path.exists("data/recipes_with_calories.json")
    else "data/recipes_cleaned_final.json"
)

# Kullanıcının evde varsayılan olarak bulundurduğu kabul edilebilecek temel malzemeler
PANTRY_STAPLES = {"tuz", "su", "karabiber", "sıvı yağ", "zeytinyağı"}


def normalize_ingredient(name: str) -> str:
    """Malzeme adını küçük harfe çevirip eş anlamlılar sözlüğünden standartlaştırır."""
    cleaned = str(name or "").strip().lower()
    return INGREDIENT_SYNONYMS.get(cleaned, cleaned)


class RecipeRecommender:
    """Malzeme bazlı tarif öneri ve filtreleme motoru."""

    def __init__(self, data_path: str = DEFAULT_DATA_PATH):
        with open(data_path, "r", encoding="utf-8") as f:
            self.recipes = json.load(f)

        # Her tarif için standartlaştırılmış malzeme kümesini önbelleğe al
        # ve malzemelerin IDF (nadirlik) ağırlıklarını hesapla
        doc_freq = Counter()
        self._recipe_ing_sets = []
        for r in self.recipes:
            ings = {
                normalize_ingredient(m.get("isim", ""))
                for m in r.get("malzemeler", [])
                if isinstance(m, dict) and str(m.get("isim", "")).strip()
            }
            self._recipe_ing_sets.append(ings)
            for ing in ings:
                doc_freq[ing] += 1

        total_docs = max(len(self.recipes), 1)
        self._idf = {
            ing: math.log((total_docs + 1) / (df + 1)) + 1.0
            for ing, df in doc_freq.items()
        }

    def recommend(
        self,
        user_ingredients: list[str],
        category: str | None = None,
        difficulty: str | None = None,
        max_cook_time: int | None = None,
        max_prep_time: int | None = None,
        cooking_method: str | None = None,
        max_calories: int | None = None,
        assume_pantry: bool = False,
        min_match: int = 1,
        top_k: int = 10,
    ) -> list[dict]:
        """
        Kullanıcının elindeki malzemelere ve filtrelere göre en uygun tarifleri döndürür.

        Sıralama önceliği:
        1. Eşleşen malzeme sayısı (yüksekten düşüğe)
        2. Eşleşme yüzdesi (yüksekten düşüğe)
        3. IDF ağırlıklı nadir malzeme skoru (yüksekten düşüğe)
        """
        normalized_user = {
            normalize_ingredient(ing)
            for ing in (user_ingredients or [])
            if str(ing or "").strip()
        }
        if not normalized_user:
            return []

        effective_user = set(normalized_user)
        if assume_pantry:
            effective_user |= PANTRY_STAPLES

        results = []
        for idx, recipe in enumerate(self.recipes):
            # --- 6 Ana Kriter + Kalori Filtreleri ---
            if category and str(recipe.get("kategori", "")).lower() != category.strip().lower():
                continue
            if difficulty and str(recipe.get("zorluk", "")).lower() != difficulty.strip().lower():
                continue
            if max_cook_time is not None and int(recipe.get("pisirme_suresi_dk", 0)) > max_cook_time:
                continue
            if max_prep_time is not None and int(recipe.get("hazirlik_suresi_dk", 0)) > max_prep_time:
                continue
            if cooking_method and cooking_method.strip().lower() not in str(recipe.get("pisirme_yontemi", "")).lower():
                continue
            if max_calories is not None and int(recipe.get("porsiyon_basi_kalori_kcal", 0)) > max_calories:
                continue

            recipe_ings = self._recipe_ing_sets[idx]
            if not recipe_ings:
                continue

            matched = recipe_ings & effective_user
            # Gerçekten kullanıcının girdiği malzemelerden en az min_match tane eşleşmeli
            direct_matched = recipe_ings & normalized_user
            if len(direct_matched) < min_match:
                continue

            missing = sorted(recipe_ings - effective_user)
            match_pct = round(len(matched) * 100.0 / len(recipe_ings), 1)
            idf_score = round(sum(self._idf.get(ing, 1.0) for ing in direct_matched), 2)

            results.append({
                "tarif_adi": recipe.get("tarif_adi"),
                "kategori": recipe.get("kategori"),
                "zorluk": recipe.get("zorluk"),
                "hazirlik_suresi_dk": recipe.get("hazirlik_suresi_dk"),
                "pisirme_suresi_dk": recipe.get("pisirme_suresi_dk"),
                "porsiyon": recipe.get("porsiyon"),
                "pisirme_yontemi": recipe.get("pisirme_yontemi"),
                "porsiyon_basi_kalori_kcal": recipe.get("porsiyon_basi_kalori_kcal"),
                "eslesen_malzeme_sayisi": len(direct_matched),
                "toplam_malzeme_sayisi": len(recipe_ings),
                "eslesme_yuzdesi": match_pct,
                "idf_skoru": idf_score,
                "eslesen_malzemeler": sorted(direct_matched),
                "eksik_malzemeler": missing,
            })

        results.sort(
            key=lambda x: (
                x["eslesen_malzeme_sayisi"],
                x["eslesme_yuzdesi"],
                x["idf_skoru"],
            ),
            reverse=True,
        )
        return results[:top_k]

    def build_ai_context(self, recipe_name: str) -> str | None:
        """
        Seçilen tarif hakkında AI sohbet asistanına (LLM) verilecek yapılandırılmış
        bağlam (context) metnini oluşturur.
        """
        target = recipe_name.strip().lower()
        recipe = next(
            (r for r in self.recipes if str(r.get("tarif_adi", "")).strip().lower() == target),
            None,
        )
        if not recipe:
            return None

        ing_lines = "\n".join(
            f"- {m.get('isim')} ({m.get('miktar', '')} {m.get('birim', '')})".replace("()", "").strip()
            for m in recipe.get("malzemeler", [])
            if isinstance(m, dict)
        )
        step_lines = "\n".join(
            f"{i+1}. {step}"
            for i, step in enumerate(recipe.get("yapilis_adimlari", []))
        )

        return (
            f"Tarif Adı: {recipe.get('tarif_adi')}\n"
            f"Kategori: {recipe.get('kategori')} | Zorluk: {recipe.get('zorluk')} | "
            f"Porsiyon: {recipe.get('porsiyon')}\n"
            f"Hazırlık: {recipe.get('hazirlik_suresi_dk')} dk | "
            f"Pişirme: {recipe.get('pisirme_suresi_dk')} dk | "
            f"Yöntem: {recipe.get('pisirme_yontemi')}\n"
            f"Porsiyon Başı Besin Değeri: {recipe.get('porsiyon_basi_kalori_kcal', 'N/A')} kcal "
            f"(Protein: {recipe.get('porsiyon_basi_protein_g', 'N/A')}g, "
            f"Karb: {recipe.get('porsiyon_basi_karbonhidrat_g', 'N/A')}g, "
            f"Yağ: {recipe.get('porsiyon_basi_yag_g', 'N/A')}g)\n\n"
            f"Malzemeler:\n{ing_lines}\n\n"
            f"Yapılış Adımları:\n{step_lines}"
        )


if __name__ == "__main__":
    engine = RecipeRecommender()
    sample_inputs = ["yumurta", "domates", "kuru soğan", "tere yağı", "tuz"]
    print(f"Girdi Malzemeleri: {sample_inputs}\n")
    recs = engine.recommend(sample_inputs, min_match=3, top_k=5)
    for i, r in enumerate(recs, 1):
        print(
            f"{i}. {r['tarif_adi']} ({r['kategori']}) | "
            f"Eşleşme: {r['eslesen_malzeme_sayisi']}/{r['toplam_malzeme_sayisi']} "
            f"(%{r['eslesme_yuzdesi']}) | {r['porsiyon_basi_kalori_kcal']} kcal"
        )
