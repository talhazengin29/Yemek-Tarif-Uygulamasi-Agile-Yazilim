"""
Tariflere Kalori ve Besin Değeri Ekleme Scripti
-----------------------------------------------
Girdi : data/recipes_cleaned_final.json  (tarif verisi - JSON)
        data/nutrition_reference.csv     (malzeme besin değerleri - CSV)
Çıktı : data/recipes_with_calories.json  (kalori eklenmiş nihai veri seti)
        data/calorie_outliers.csv        (kontrol edilmesi gereken uç değerler)

Çalıştırma (proje ana klasöründen):
    python scripts/add_calories.py
"""

import csv
import json
from collections import Counter

from nutrition import calculate_recipe_nutrition, load_reference

INPUT_JSON = "data/recipes_cleaned_final.json"
OUTPUT_JSON = "data/recipes_with_calories.json"
OUTLIER_CSV = "data/calorie_outliers.csv"

# Porsiyon başı bu aralığın dışında kalan tarifler raporda işaretlenir
MIN_KCAL_PER_SERVING = 20
MAX_KCAL_PER_SERVING = 1500


def main():
    ref = load_reference()
    with open(INPUT_JSON, "r", encoding="utf-8") as f:
        recipes = json.load(f)

    outliers = []
    method_counter = Counter()
    unmatched_counter = Counter()
    total_rows = matched_rows = 0

    for recipe in recipes:
        result = calculate_recipe_nutrition(recipe.get("malzemeler"), recipe.get("porsiyon"), ref)
        details = result.pop("malzeme_detaylari")

        # Her malzemeye tahmini gram ve kalori bilgisini ekle
        for malz, det in zip([m for m in recipe.get("malzemeler", []) if isinstance(m, dict) and str(m.get("isim", "")).strip()], details):
            malz["tahmini_gram"] = det["tahmini_gram"]
            malz["kalori_kcal"] = det["kalori_kcal"]
            method_counter[det["hesaplama_yontemi"]] += 1
            total_rows += 1
            if det["kaynak"] == "referans":
                matched_rows += 1
            else:
                unmatched_counter[det["isim"]] += 1

        recipe.update(result)

        kcal = result["porsiyon_basi_kalori_kcal"]
        if kcal < MIN_KCAL_PER_SERVING or kcal > MAX_KCAL_PER_SERVING:
            outliers.append({
                "tarif_adi": recipe.get("tarif_adi"),
                "kategori": recipe.get("kategori"),
                "porsiyon_basi_kalori_kcal": kcal,
                "toplam_kalori_kcal": result["toplam_kalori_kcal"],
                "kalori_kapsama_orani": result["kalori_kapsama_orani"],
            })

    with open(OUTPUT_JSON, "w", encoding="utf-8") as f:
        json.dump(recipes, f, ensure_ascii=False, indent=2)

    with open(OUTLIER_CSV, "w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=["tarif_adi", "kategori", "porsiyon_basi_kalori_kcal",
                                               "toplam_kalori_kcal", "kalori_kapsama_orani"])
        writer.writeheader()
        writer.writerows(outliers)

    # ---------------- Özet Rapor ----------------
    per_serving = sorted(r["porsiyon_basi_kalori_kcal"] for r in recipes)
    median = per_serving[len(per_serving) // 2]
    print("=== KALORİ HESAPLAMA TAMAMLANDI ===")
    print(f"Toplam tarif                     : {len(recipes)}")
    print(f"Referans tablosundaki malzeme    : {len(ref)}")
    print(f"Malzeme satırı kapsama oranı     : %{matched_rows * 100 / total_rows:.1f} ({matched_rows}/{total_rows})")
    print(f"Porsiyon başı kalori (medyan)    : {median} kcal")
    print(f"Uç değer (<{MIN_KCAL_PER_SERVING} veya >{MAX_KCAL_PER_SERVING} kcal) : {len(outliers)} tarif -> {OUTLIER_CSV}")

    print("\nKategori bazında ortalama porsiyon kalorisi:")
    by_cat = {}
    for r in recipes:
        by_cat.setdefault(r.get("kategori"), []).append(r["porsiyon_basi_kalori_kcal"])
    for cat, values in sorted(by_cat.items(), key=lambda x: -len(x[1])):
        print(f"  - {cat:<14}: {sum(values) / len(values):6.0f} kcal  ({len(values)} tarif)")

    print("\nHesaplama yöntemi dağılımı:", dict(method_counter.most_common()))
    print("\nReferansta olmayan en sık 15 malzeme (kategori ortalaması kullanıldı):")
    for name, cnt in unmatched_counter.most_common(15):
        print(f"  - {name}: {cnt}")
    print(f"\nKaydedildi -> {OUTPUT_JSON}")


if __name__ == "__main__":
    main()
