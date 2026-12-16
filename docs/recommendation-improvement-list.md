# Öneri Sistemi İyileştirme Listesi (6. Hafta — Data Analyst 2)

6. hafta testleri ve hata analizi (`data/recommendation-errors.csv`) sonrasında 7. hafta sprinti için belirlenen öncelikli veri ve öneri iyileştirmeleri:

1. **Tepsi Tatlıları Porsiyon Düzeltmesi (Öncelik: Orta):** `calories-final.csv` içinde `>1500 kcal` çıkan 54 tarifin porsiyon bilgisini gözden geçirip tepsi/pasta tariflerine uygun porsiyon (`8–12 Kişilik`) atamak.
2. **İstenmeyen Malzeme & Alerjen Test Senaryolarını Genişletmek (Öncelik: Orta):** `kuruyemis`, `susam` ve `deniz_urunu` alerjenleri için ek otomatik test senaryoları eklemek.
3. **Kademeli Yedek (Fallback) Öneri Fonksiyonunu Koda Eklemek (Öncelik: Yüksek):** `docs/no-result-scenarios.md` içinde tanımlanan 3 kademeli yedek öneri mantığını (alerjen ve diyet kısıtını asla gevşetmeden) `scripts/recommender.py` içine opsiyonel `fallback=True` parametresi olarak eklemek.
4. **Tarif Çeşitliliği Artırma (Öncelik: Düşük):** Aynı kategoriden arka arkaya çok benzer omlet/salata tariflerinin gelmesini azaltmak için çeşitlilik (diversity) faktörü değerlendirmek.
