USE recipe_app_db;

-- Geçici güvenli güncelleme modunu kapat (toplu standartlaştırma için)
SET SQL_SAFE_UPDATES = 0;

-- 1. Eş Anlamlı / Hatalı Yazım Eşleştirme Tablosu Oluştur
DROP TEMPORARY TABLE IF EXISTS temp_synonym_map;
CREATE TEMPORARY TABLE temp_synonym_map (
    bad_name VARCHAR(150) PRIMARY KEY,
    good_name VARCHAR(150) NOT NULL
);

INSERT INTO temp_synonym_map (bad_name, good_name) VALUES
    ('tere yağı', 'tereyağı'),
    ('tereayağı', 'tereyağı'),
    ('tereyağ', 'tereyağı'),
    ('tereğağı', 'tereyağı'),
    ('tereyağı ya da margarin', 'tereyağı'),
    ('sıvıyağ', 'sıvı yağ'),
    ('kuru soğan', 'soğan'),
    ('orta boy soğan', 'soğan'),
    ('orta boy kuru soğan', 'soğan'),
    ('küçük boy kuru soğan', 'soğan'),
    ('küçük boy soğan', 'soğan'),
    ('büyük boy kuru soğan', 'soğan'),
    ('taze yeşil soğan', 'taze soğan'),
    ('yeşil soğan', 'taze soğan'),
    ('arpacı soğan', 'arpacık soğan'),
    ('sarimsak', 'sarımsak'),
    ('sarıkmsak', 'sarımsak'),
    ('kaşar peynir', 'kaşar peyniri'),
    ('rendelenmiş kaşar peynir', 'kaşar peyniri'),
    ('rendelenmiş kaşar peyniri', 'kaşar peyniri'),
    ('lor peynir', 'lor peyniri'),
    ('rendelenmiş beyaz peynir', 'beyaz peynir'),
    ('dolusudomates salçası', 'domates salçası'),
    ('orta boy domates', 'domates'),
    ('çeri domatesi', 'çeri domates'),
    ('orta boy patates', 'patates'),
    ('orta boy havuç', 'havuç'),
    ('kültür mantarı', 'mantar'),
    ('konservemısır', 'konserve mısır'),
    ('haşlanmış nohut', 'nohut'),
    ('haşlanmış bezelye', 'bezelye'),
    ('kırmızı pulbiber', 'kırmızı pul biber'),
    ('pul biber', 'kırmızı pul biber'),
    ('pulbiber', 'kırmızı pul biber'),
    ('kırmızı kapya biber', 'kapya biber'),
    ('kuşbaşı doğranmış et', 'kuşbaşı et'),
    ('köftelik kıyma', 'kıyma'),
    ('kavrulmuş kıyma', 'kıyma'),
    ('tavuk göğsü fileto', 'tavuk göğsü'),
    ('ceviz içi', 'ceviz'),
    ('kırık ceviz', 'ceviz'),
    ('dövülmüş ceviz', 'ceviz'),
    ('ceviz kırığı', 'ceviz'),
    ('fındık kırığı', 'fındık'),
    ('dövülmüş fındık', 'fındık'),
    ('sıcak su', 'su'),
    ('ılık su', 'su'),
    ('soğuk su', 'su'),
    ('içme suyu', 'su'),
    ('ılık süt', 'süt'),
    ('soğuk süt', 'süt'),
    ('sıvı krema', 'krema'),
    ('süt kreması', 'krema'),
    ('yumurta beyazı', 'yumurta akı');

-- 2. Standart isimlerin 'ingredients' tablosunda var olduğundan emin ol
INSERT IGNORE INTO ingredients (ingredient_name, category)
SELECT DISTINCT good_name, 'Temel Gıda' FROM temp_synonym_map;

-- 3. 'recipe_ingredients' tablosundaki eski malzeme ID'lerini standart malzeme ID'leriyle güncelle
UPDATE recipe_ingredients ri
JOIN ingredients i_bad ON ri.ingredient_id = i_bad.ingredient_id
JOIN temp_synonym_map m ON i_bad.ingredient_name = m.bad_name
JOIN ingredients i_good ON m.good_name = i_good.ingredient_name
SET ri.ingredient_id = i_good.ingredient_id;

-- 4. Artık boşa çıkan hatalı/farklı yazımlı malzemeleri 'ingredients' tablosundan sil
DELETE i_bad
FROM ingredients i_bad
JOIN temp_synonym_map m ON i_bad.ingredient_name = m.bad_name;

-- 5. Malzeme Kategorilerini Atama (1. ve 3. Hafta Görevi)
UPDATE ingredients
SET category = CASE
    WHEN ingredient_name REGEXP 'et|kıyma|tavuk|sucuk|sosis|pastırma|jambon|balık|hindi' THEN 'Et & Şarküteri'
    WHEN ingredient_name REGEXP 'süt|yoğurt|peynir|tereyağ|krema|kaymak|kefir|ayran|margarin' THEN 'Süt Ürünleri'
    WHEN ingredient_name REGEXP 'domates|soğan|sarımsak|biber|patates|havuç|maydanoz|dereotu|salatalık|kabak|patlıcan|ıspanak|mantar|limon|pırasa|karnabahar|brokoli|kereviz|semizotu|lahana|pazı|fesleğen|roka|marul|elma|muz|çilek|portakal|vişne|şeftali|pancar' THEN 'Sebze & Meyve'
    WHEN ingredient_name REGEXP 'tuz|karabiber|pul biber|toz biber|kekik|kimyon|nane|tarçın|köri|zerdeçal|sumak|mahlep|karanfil|yenibahar|vanilya|kabartma tozu|karbonat|susam|çörek otu|haşhaş' THEN 'Baharat & Katkı'
    WHEN ingredient_name REGEXP 'un|pirinç|bulgur|makarna|şehriye|erişte|mercimek|nohut|fasulye|bezelye|nişasta|irmik|buğday|yufka|ekmek|bisküvi|galeta|mısır' THEN 'Bakliyat & Tahıl'
    WHEN ingredient_name REGEXP 'yağ|salça|sirke|nar ekşisi|sos|mayonez|ketçap|hardal|tahin|pekmez|bal' THEN 'Yağ & Sos'
    WHEN ingredient_name REGEXP 'şeker|çikolata|kakao|krem şanti|ceviz|fındık|fıstık|badem|hindistan cevizi|üzüm' THEN 'Tatlı & Kuruyemiş'
    ELSE 'Temel Gıda'
END;

SET SQL_SAFE_UPDATES = 1;

-- 6. KONTROL TESTİ: 'Soğanlı Domatesli Yumurta' artık 4 değil 5 malzeme ile eşleşiyor mu?
SELECT 
    r.recipe_id,
    r.recipe_name,
    r.category,
    COUNT(DISTINCT CASE WHEN i.ingredient_name IN ('yumurta', 'domates', 'soğan', 'tereyağı', 'tuz') THEN i.ingredient_id END) AS eslesen_malzeme_sayisi,
    COUNT(DISTINCT ri.ingredient_id) AS toplam_gereken_malzeme,
    ROUND(
        COUNT(DISTINCT CASE WHEN i.ingredient_name IN ('yumurta', 'domates', 'soğan', 'tereyağı', 'tuz') THEN i.ingredient_id END) * 100.0 
        / COUNT(DISTINCT ri.ingredient_id), 1
    ) AS eslesme_yuzdesi
FROM recipes r
JOIN recipe_ingredients ri ON r.recipe_id = ri.recipe_id
JOIN ingredients i ON ri.ingredient_id = i.ingredient_id
GROUP BY r.recipe_id, r.recipe_name, r.category
HAVING eslesen_malzeme_sayisi >= 4
ORDER BY eslesen_malzeme_sayisi DESC, eslesme_yuzdesi DESC
LIMIT 15;
