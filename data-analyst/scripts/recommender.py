"""
AI Destekli Tarif Öneri Algoritması (v2 — Alerjen, Beslenme Tercihi ve Kalori Destekli)
---------------------------------------------------------------------------------------
Backend API'ye (FastAPI / Flask) doğrudan entegre edilebilecek, sıfır dış
bağımlılıklı (Pure Python) tarif öneri ve AI sohbet bağlamı (context) modülü.

Özellikler:
- Kullanıcı malzeme girişlerini standartlaştırır (örn: "kuru soğan" -> "soğan").
- Alerjenler (excluded_allergens), istenmeyen malzemeler (disliked_ingredients) ve
  beslenme türü (diet_type: vegan/vejetaryen/pesketaryen/etli) için sert güvenlik filtresi uygular.
- 6 ana kritere + kalori aralığına (min_calories / max_calories) + öğün türüne göre filtreler.
- Eşleşen malzeme sayısı, eşleşme yüzdesi ve nadir malzeme bonusu (IDF) ile skorlar.
- Seçilen tarif için LLM sohbet asistanına gönderilecek hazır RAG bağlamı üretir.
"""

import json
import math
import os
from collections import Counter

from clean_data import INGREDIENT_SYNONYMS
from labeling import label_recipe

DEFAULT_DATA_PATH = (
    "data/recipes_with_calories.json"
    if os.path.exists("data/recipes_with_calories.json")
    else "data/recipes_cleaned_final.json"
)

PANTRY_STAPLES = {"tuz", "su", "karabiber", "sıvı yağ", "zeytinyağı"}


def normalize_ingredient(name: str) -> str:
    """Malzeme adını küçük harfe çevirip eş anlamlılar sözlüğünden standartlaştırır."""
    cleaned = str(name or "").strip().lower()
    return INGREDIENT_SYNONYMS.get(cleaned, cleaned)


class RecipeRecommender:
    """Malzeme, beslenme tercihi, alerjen ve kalori bazlı tarif öneri motoru."""

    def __init__(self, data_path: str = DEFAULT_DATA_PATH):
        with open(data_path, "r", encoding="utf-8") as f:
            self.recipes = json.load(f)

        doc_freq = Counter()
        self._recipe_ing_sets = []
        self._recipe_labels = []
        for r in self.recipes:
            ings = {
                normalize_ingredient(m.get("isim", ""))
                for m in r.get("malzemeler", [])
                if isinstance(m, dict) and str(m.get("isim", "")).strip()
            }
            self._recipe_ing_sets.append(ings)
            self._recipe_labels.append(label_recipe(r))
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
        meal_type: str | None = None,
        diet_type: str | None = None,
        excluded_allergens: list[str] | None = None,
        disliked_ingredients: list[str] | None = None,
        difficulty: str | None = None,
        max_cook_time: int | None = None,
        max_prep_time: int | None = None,
        cooking_method: str | None = None,
        min_calories: int | None = None,
        max_calories: int | None = None,
        exclude_recipe_names: list[str] | None = None,
        assume_pantry: bool = False,
        min_match: int = 1,
        top_k: int = 10,
    ) -> list[dict]:
        """Kullanıcının malzemelerine, alerjilerine, beslenme tercihine ve filtrelere göre öneri döndürür."""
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

        blocked_allergens = {str(a).strip().lower() for a in (excluded_allergens or []) if str(a).strip()}
        disliked_set = {normalize_ingredient(d) for d in (disliked_ingredients or []) if str(d).strip()}
        seen_names = {str(n).strip().lower() for n in (exclude_recipe_names or []) if str(n).strip()}
        diet_req = diet_type.strip().lower() if diet_type else None

        results = []
        for idx, recipe in enumerate(self.recipes):
            name_key = str(recipe.get("tarif_adi", "")).strip().lower()
            if name_key in seen_names:
                continue

            labels = self._recipe_labels[idx]
            recipe_ings = self._recipe_ing_sets[idx]
            if not recipe_ings:
                continue

            # --- 1. Sert Güvenlik Filtreleri (Alerjen & İstenmeyen Malzeme & Diyet) ---
            if blocked_allergens and (set(labels["alerjenler"]) & blocked_allergens):
                continue
            if disliked_set and (recipe_ings & disliked_set):
                continue
            if diet_req == "vegan" and not labels["vegan_uygun"]:
                continue
            if diet_req == "vejetaryen" and not labels["vejetaryen_uygun"]:
                continue
            if diet_req in ("pesketaryen", "etli") and labels["beslenme_turu"] != diet_req:
                continue

            # --- 2. 6 Ana Kriter + Öğün + Kalori Aralığı Filtreleri ---
            if category and str(recipe.get("kategori", "")).lower() != category.strip().lower():
                continue
            if meal_type and labels["ogun_turu"] != meal_type.strip().lower():
                continue
            if difficulty and str(recipe.get("zorluk", "")).lower() != difficulty.strip().lower():
                continue
            if max_cook_time is not None and int(recipe.get("pisirme_suresi_dk", 0)) > max_cook_time:
                continue
            if max_prep_time is not None and int(recipe.get("hazirlik_suresi_dk", 0)) > max_prep_time:
                continue
            if cooking_method and cooking_method.strip().lower() not in str(recipe.get("pisirme_yontemi", "")).lower():
                continue
            kcal = int(recipe.get("porsiyon_basi_kalori_kcal", 0))
            if min_calories is not None and kcal < min_calories:
                continue
            if max_calories is not None and kcal > max_calories:
                continue

            # --- 3. Eşleştirme ve IDF Skorlama ---
            matched = recipe_ings & effective_user
            direct_matched = recipe_ings & normalized_user
            if len(direct_matched) < min_match:
                continue

            missing = sorted(recipe_ings - effective_user)
            match_pct = round(len(matched) * 100.0 / len(recipe_ings), 1)
            idf_score = round(sum(self._idf.get(ing, 1.0) for ing in direct_matched), 2)
            seen_names.add(name_key)

            results.append({
                "tarif_adi": recipe.get("tarif_adi"),
                "kategori": recipe.get("kategori"),
                "zorluk": recipe.get("zorluk"),
                "hazirlik_suresi_dk": recipe.get("hazirlik_suresi_dk"),
                "pisirme_suresi_dk": recipe.get("pisirme_suresi_dk"),
                "porsiyon": recipe.get("porsiyon"),
                "pisirme_yontemi": recipe.get("pisirme_yontemi"),
                "porsiyon_basi_kalori_kcal": kcal,
                "beslenme_turu": labels["beslenme_turu"],
                "ogun_turu": labels["ogun_turu"],
                "alerjenler": labels["alerjenler"],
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
        """Seçilen tarif hakkında AI sohbet asistanına verilecek yapılandırılmış bağlamı üretir."""
        target = recipe_name.strip().lower()
        recipe = next(
            (r for r in self.recipes if str(r.get("tarif_adi", "")).strip().lower() == target),
            None,
        )
        if not recipe:
            return None

        labels = label_recipe(recipe)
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
            f"Kategori: {recipe.get('kategori')} | Beslenme: {labels['beslenme_turu']} | "
            f"Zorluk: {recipe.get('zorluk')} | Porsiyon: {recipe.get('porsiyon')}\n"
            f"Alerjenler: {', '.join(labels['alerjenler']) or 'Yok'}\n"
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
    recs = engine.recommend(sample_inputs, min_match=3, top_k=5)
    for i, r in enumerate(recs, 1):
        print(
            f"{i}. {r['tarif_adi']} ({r['beslenme_turu']}) | "
            f"Eşleşme: {r['eslesen_malzeme_sayisi']}/{r['toplam_malzeme_sayisi']} "
            f"(%{r['eslesme_yuzdesi']}) | {r['porsiyon_basi_kalori_kcal']} kcal"
        )
