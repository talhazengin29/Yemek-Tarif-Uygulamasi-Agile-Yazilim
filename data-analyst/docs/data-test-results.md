# Ortak Veri ve Öneri Test Sonuçları (6. Hafta — Data Analyst 2 & Tester)

Data Analyst ekibi ve Software Tester için hazırlanan veri, kalori ve öneri testlerinin toplu yürütme özetidir.

| Test Grubu | Araç / Dosya | Çalıştırılan Test | Geçen | Kalan |
| :--- | :--- | :---: | :---: | :---: |
| **Öneri Motoru & Alerjen/Diyet Testleri** | `scripts/test_recommender.py` | 9 | **9** | 0 |
| **Porsiyon & Kalori Ölçekleme Testleri** | `notebooks/calorie-analysis.ipynb` | 10 tarif (`0.5x/1x/2x`) | **10** | 0 |
| **Etiketleme & Dağılım Doğrulaması** | `notebooks/initial-recommendation-analysis.ipynb` | 4 kod hücresi | **4** | 0 |
| **Veri Bütünlüğü & Tekillik Denetimi** | `data/final/recipes-final.csv` | 3.320 tarif | **3.320** | 0 |

## Kayıt Altına Alınan Hatalar
Tespit edilen ve çözülen/açık bırakılan 5 hata kaydı `data/recommendation-errors.csv` dosyasında belgelenmiştir (`4` çözüldü, `1` düşük öncelikli porsiyon iyileştirmesi 7. haftaya aktarıldı).
