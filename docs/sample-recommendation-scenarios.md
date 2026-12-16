# Örnek Öneri Senaryoları ve Beklenen Çıktılar (7. Hafta — Data Analyst 1)

Stakeholder demosu, Kullanıcı Kabul Testi (UAT) ve Backend entegrasyonu için doğrulanan örnek öneri senaryolarıdır (`scripts/test_recommender.py` üzerinde 9/9 geçmiştir):

| Senaryo | Kullanıcı Tercihleri | Girilen Malzemeler | Doğrulanan Örnek Sonuç |
| :--- | :--- | :--- | :--- |
| **SC-01 (Kahvaltı)** | Kısıtsız, `min_match=4` | `yumurta, domates, soğan, tereyağı, tuz` | *Yumurtalı Börülce Kavurması*, *Soğanlı Domatesli Yumurta* (5/5) |
| **SC-02 (Yazım Toleransı)** | Kısıtsız | `yumurta, domates, kuru soğan, tere yağı, tuz` | SC-01 ile birebir aynı sonuç (otomatik standartlaştırma) |
| **SC-03 (Hızlı Ana Yemek)** | `ana yemek`, `kolay`, `<=30 dk` | `domates, soğan, zeytinyağı, sarımsak` | *Zeytinyağlı Girit Kabağı* vb. 10 kolay tarif |
| **SC-04 (Düşük Kalori)** | `max_calories=350` | `domates, salatalık, limon suyu, zeytinyağı` | *Kıvırcık Marul Salatası* vb. `<=350 kcal` tarifler |
| **SC-05 (Alerji Güvenliği)** | `sut` ve `gluten` hariç, `<=500 kcal` | `domates, patates, soğan, zeytinyağı` | *Fırında Kıymalı Patates Yemeği* vb. (0 süt/gluten ihlali) |
| **SC-06 (Vegan)** | `diet_type=vegan` | `domates, biber, soğan, zeytinyağı, sarımsak` | *Zeytinyağlı Girit Kabağı* vb. %100 vegan tarifler |
| **SC-07 (Sıfır Sonuç)** | Kısıtsız | `ejder meyvesi, trüf mantarı` veya `[]` | Hata vermeden `[]` (yedek kurala hazır) |
