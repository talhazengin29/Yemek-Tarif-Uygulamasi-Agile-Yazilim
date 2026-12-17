# Tarif Veri Kurallari

## 1. Zorunlu Alanlar
- Her tarifin basligi (title), hazirlama adimlari (instructions) ve porsiyon sayisi (servings) bos olamaz.
- Porsiyon sayisi en az 1 olmalidir.

## 2. Malzeme ve Olcu Birimleri
- Malzeme isimleri kucuk harfle ve tekil olarak standartlastirilir (orn. domates, zeytinyagi).
- Kullanilabilecek standart olcu birimleri: g, ml, adet, yemek_kasigi, cay_kasigi, su_bardagi.

## 3. Eksik veya Hatali Veri Yonetimi
- Kalori degeri negatif olamaz.
- Malzeme listesi bos olan tarifler veritabanina aktarilmaz, isaretlenip Data Analyst ekibine bildirilir.
- Ayni malzeme ayni tarif icinde birden fazla kez eklenemez (UNIQUE kisiti ile engellenir).