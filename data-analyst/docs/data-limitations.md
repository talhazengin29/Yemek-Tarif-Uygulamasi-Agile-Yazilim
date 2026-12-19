# Veri Sınırlılıkları Dokümanı (8. Hafta — Data Analyst 1)

Canlı kullanımda hem teknik ekibin hem de son kullanıcıların bilmesi gereken veri seti sınırlılıkları aşağıda listelenmiştir:

1. **Yaklaşık Kalori ve Makro Değerleri:** Besin değerleri USDA/TürKomp 100g referansları ve ev ölçü birimi dönüşümleri üzerinden hesaplanır; tıbbi/klinik diyet ölçümü değildir.
2. **Nadir Malzeme Tahmini (%6.0):** 178 temel malzeme dışında kalan nadir malzemeler (29.816 satırın %6'sı) ait oldukları kategorinin ortalama kalorisiyle tahmin edilmiştir.
3. **Porsiyon Varsayımı ve Uç Değerler (76 Tarif):** Ham veride porsiyonu boş olan 3.252 tarifte varsayılan `4 Kişilik` uygulanmıştır. Bu durum 54 tepsi/pasta tatlısında `>1500 kcal`, 22 içecek/turşu tarifinde `<20 kcal` uç değer (`is_outlier=True`) üretmektedir.
4. **Alerjen Tespiti:** 8 alerjen grubu malzeme metinleri üzerinden kural tabanlı etiketlenmiştir; paketli ürünlerdeki eser miktarda çapraz bulaşma bilgisini kapsamaz.
5. **Görsel ve Fiyat Verisi:** Mevcut veri seti tarif metni, malzeme, süre, zorluk, kalori ve etiketleri içerir; tarif görselleri ve güncel market fiyatları ilk sürüm kapsamı dışındadır.
