# Veri Etiketleme ve Sınıflandırma Kuralları (2. Hafta — Data Analyst 2)

3.320 tarifin tamamı `scripts/labeling.py` modülü kullanılarak deterministik kurallarla etiketlenmiş ve `data/recipe-tags.csv`, `data/allergen-tags.csv` ile `data/difficulty-levels.csv` dosyalarına aktarılmıştır.

## 1. Alerjen Etiketleme Kuralları (`data/allergen-tags.csv`)
8 ana alerjen grubu malzeme listesindeki anahtar kelimelerle taranır:
* **Gluten (`1.967` tarif):** `un` (mısır, pirinç, badem, nohut, patates unu hariç), `bulgur`, `irmik`, `makarna`, `şehriye`, `yufka`, `ekmek`, `galeta`, `bisküvi`, `buğday`, `tarhana`, `milföy`, `soya sosu`.
* **Süt / Laktoz (`2.246` tarif):** `süt` (bitkisel sütler hariç), `yoğurt`, `peynir`, `tereyağı`, `krema`, `kaymak`, `labne`, `lor`, `kaşar`, `krem şanti`, `margarin`.
* **Yumurta (`1.385` tarif):** `yumurta`, `yumurta sarısı`, `yumurta akı`, `mayonez`.
* **Kabuklu Yemiş (`555` tarif):** `ceviz`, `fındık`, `fıstık`, `badem`, `kaju`, `nutella`.
* **Susam (`215` tarif):** `susam`, `tahin`.
* **Balık / Deniz Ürünü (`33` tarif):** `balık`, `hamsi`, `ton balığı`, `somon`, `levrek`, `karides`, `midye`.
* **Soya (`16` tarif):** `soya`, `soya sosu`.
* **Hardal (`11` tarif):** `hardal`.

## 2. Beslenme Türü Sınıflandırması (`data/recipe-tags.csv`)
1. **`etli` (`762` tarif):** Kırmızı et, tavuk, hindi, şarküteri (`sucuk`, `sosis`, `pastırma`), et/kemik suyu içerir. *(İstisna: `kuzu kulağı`, `köftelik bulgur` et sayılmaz.)*
2. **`pesketaryen` (`33` tarif):** Et içermez, balık/deniz ürünü içerir.
3. **`vejetaryen` (`1.935` tarif):** Et ve balık içermez; süt, yumurta veya bal içerir.
4. **`vegan` (`590` tarif):** Hiçbir hayvansal ürün içermez.

## 3. Öğün, Kalori ve Süre Sınıfları
* **Öğün Türü (`ogun_turu`):** `kahvaltı` → `kahvalti` (`285`); `çorba`, `ana yemek`, `salata`, `turşu` → `ogle_aksam` (`1.903`); `atıştırmalık`, `tatlı`, `içecek` → `ara_ogun` (`1.132`).
* **Kalori Aralığı (`kalori_araligi`):** `< 300 kcal` → `dusuk`, `300–600 kcal` → `orta`, `> 600 kcal` → `yuksek`.
* **Süre Sınıfı (`sure_sinifi`):** Toplam süre (`hazırlık + pişirme`) `<= 30 dk` → `hizli`, `31–60 dk` → `orta`, `> 60 dk` → `uzun`.
