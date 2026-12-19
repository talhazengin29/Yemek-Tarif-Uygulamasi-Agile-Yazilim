# AI Öneri ve Kalori Sistemi Sınırlılıkları Dokümanı (7. Hafta — Data Analyst 2 & Proje Geneli)

Şeffaf ürün iletişimi ve Stakeholder onayı için sistemin mevcut sürümündeki bilinen sınırlılıklar aşağıda açıkça belgelenmiştir:

1. **Tıbbi / Klinik Tavsiye Değildir:** Kalori ve makro değerleri USDA/TürKomp referansları ile ev ölçü birimleri üzerinden hesaplanan **tahmini değerlerdir**; diyabet, çölyak veya klinik beslenme tedavisi yerine geçmez.
2. **Alerjen Etiketleme Kapsamı (Anahtar Kelime Bazlı):** 8 ana alerjen grubu malzeme metinlerinden kural tabanlı olarak tespit edilir. Paketli ürünlerin gizli eser miktarda alerjen (çapraz bulaşma) içerebilmesi veri setinden tespit edilemez.
3. **Nadir Malzeme Kalori Tahmini (%6.0):** 178 temel malzeme dışındaki nadir malzemelerde (29.816 satırın %6'sı) kategori ortalaması kullanılır.
4. **Tepsi Tatlıları Uç Değerleri (76 Tarif):** Ham veride porsiyonu boş olan büyük tepsi tatlıları varsayılan `4 Kişilik` bölündüğü için `>1500 kcal` çıkabilmektedir (`is_outlier=True` olarak işaretlenmiştir).
5. **Kişiselleştirilmiş Öğrenme (Collaborative Filtering) Eksikliği:** İlk sürüm içerik ve kural tabanlıdır (Content-Based + IDF); kullanıcı geçmişinden öğrenen makine öğrenmesi modeli gelecek sürümler için Product Backlog'a aktarılmıştır.
6. **Serbest Metin Yazım Hataları:** Bilinen 53 eş anlamlı ve sık yazım hatası otomatik düzeltilir; ancak tamamen bozuk kullanıcı yazımlarında Frontend otomatik tamamlama (Autocomplete) kullanılması önerilir.
