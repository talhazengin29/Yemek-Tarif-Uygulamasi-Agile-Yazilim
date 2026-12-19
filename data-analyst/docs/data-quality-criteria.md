# Veri Kalitesi Değerlendirme Ölçütleri (1. Hafta — Data Analyst 1)

Tarif, malzeme ve kalori verilerinin uygulamaya aktarılabilmesi için belirlenen 6 temel kalite ölçütü aşağıdadır:

| Ölçüt | Hedef Kriter | Mevcut Durum (3.320 Tarif) |
| :--- | :--- | :--- |
| **1. Tamlık (Completeness)** | 6 filtre alanında, malzeme listesinde ve yapılış adımlarında `0` boş/NaN kayıt | ✅ **%100 Tam** (0 boş malzeme, 0 boş adım, 0 NaN) |
| **2. Tutarlılık (Consistency)** | Aynı malzemenin tek standart isimle yazılması (küçük harf, yazım hatasız) | ✅ **53 kural** ile 2.666 satır standartlaştırıldı (`1.276 → 1.223` tekil malzeme) |
| **3. Doğruluk (Accuracy)** | Kalori referans kapsama oranı `>= %90`, porsiyon kalorilerinin gerçekçi aralıkta (`20–1500 kcal`) olması | ✅ **%94.0 kapsama**, medyan **359 kcal**, 76 uç değer (`data/calorie_outliers.csv`) raporlandı |
| **4. Tekillik (Uniqueness)** | `ingredients.ingredient_name` ve `user_favorites(user_id, recipe_id)` alanlarında mükerrer kayıt olmaması | ✅ MySQL `UNIQUE KEY` kısıtlamalarıyla güvence altında |
| **5. İlişkisel Bütünlük (Integrity)** | Tüm `recipe_ingredients` kayıtlarının geçerli `recipe_id` ve `ingredient_id` referansına sahip olması | ✅ `FOREIGN KEY ... ON DELETE CASCADE` ile doğrulandı |
| **6. İzlenebilirlik (Traceability)** | Ham veriden nihai veriye tüm dönüşümlerin tekrar çalıştırılabilir Python scriptleriyle yapılması | ✅ `clean_data.py`, `add_calories.py`, `labeling.py`, `import_to_mysql.py` |
