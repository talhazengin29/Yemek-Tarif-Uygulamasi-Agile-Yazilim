"""
Öneri Algoritması Otomatik Test Scripti
---------------------------------------
data/recommender_test_cases.json içindeki senaryoları RecipeRecommender
üzerinde çalıştırır ve doğruluk sonuçlarını raporlar.

Çalıştırma:
    python scripts/test_recommender.py
"""

import json
import sys

from recommender import RecipeRecommender


def run_tests():
    engine = RecipeRecommender()
    with open("data/recommender_test_cases.json", "r", encoding="utf-8") as f:
        cases = json.load(f)

    passed = 0
    failed = 0

    print("=== TARİF ÖNERİ ALGORİTMASI TEST SONUÇLARI ===\n")
    for tc in cases:
        recs = engine.recommend(**tc["inputs"])
        exp = tc["expected"]
        errors = []

        if "exact_results" in exp and len(recs) != exp["exact_results"]:
            errors.append(f"Beklenen kayıt: {exp['exact_results']}, Gelen: {len(recs)}")
        if "min_results" in exp and len(recs) < exp["min_results"]:
            errors.append(f"En az {exp['min_results']} sonuç bekleniyordu, {len(recs)} geldi.")
        if "must_include_recipe" in exp:
            target = next((r for r in recs if r["tarif_adi"] == exp["must_include_recipe"]), None)
            if not target:
                errors.append(f"'{exp['must_include_recipe']}' sonuçlarda bulunamadı.")
            elif "min_matched_for_target" in exp and target["eslesen_malzeme_sayisi"] < exp["min_matched_for_target"]:
                errors.append(
                    f"'{exp['must_include_recipe']}' için eşleşme {target['eslesen_malzeme_sayisi']}, "
                    f"beklenen >= {exp['min_matched_for_target']}"
                )
        if "all_category" in exp and any(r["kategori"] != exp["all_category"] for r in recs):
            errors.append("Kategori filtresi ihlal edildi.")
        if "all_difficulty" in exp and any(r["zorluk"] != exp["all_difficulty"] for r in recs):
            errors.append("Zorluk filtresi ihlal edildi.")
        if "max_cook_time" in exp and any(r["pisirme_suresi_dk"] > exp["max_cook_time"] for r in recs):
            errors.append("Maksimum pişirme süresi filtresi ihlal edildi.")
        if "max_calories" in exp and any(r["porsiyon_basi_kalori_kcal"] > exp["max_calories"] for r in recs):
            errors.append("Maksimum kalori filtresi ihlal edildi.")
        if "forbidden_allergens" in exp:
            forbidden = set(exp["forbidden_allergens"])
            if any(set(r.get("alerjenler", [])) & forbidden for r in recs):
                errors.append("Alerjen eleme filtresi ihlal edildi.")
        if "all_diet_type" in exp and any(r.get("beslenme_turu") != exp["all_diet_type"] for r in recs):
            errors.append("Beslenme türü filtresi ihlal edildi.")

        if errors:
            failed += 1
            print(f"[FAIL] {tc['id']} - {tc['name']}")
            for err in errors:
                print(f"       -> {err}")
        else:
            passed += 1
            top_name = recs[0]["tarif_adi"] if recs else "Boş Liste"
            print(f"[PASS] {tc['id']} - {tc['name']} (Sonuç: {len(recs)}, İlk Öneri: {top_name})")

    # Ek Kontrol: AI sohbet bağlamı üretimi
    ctx = engine.build_ai_context("Soğanlı Domatesli Yumurta")
    if ctx and "Porsiyon Başı Besin Değeri" in ctx and "Yapılış Adımları" in ctx:
        passed += 1
        print("[PASS] TS-09 - AI Sohbet Asistanı Bağlam (Context) Üretimi")
    else:
        failed += 1
        print("[FAIL] TS-09 - AI Sohbet Asistanı Bağlam (Context) Üretimi")

    print(f"\nÖZET: {passed} geçti, {failed} kaldı.")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    run_tests()
