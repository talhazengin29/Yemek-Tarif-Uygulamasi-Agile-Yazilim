# Veri Gereksinimleri Dokümanı (1. Hafta — Data Analyst 1)

Bu doküman, uygulamanın tarif listeleme, malzeme bazlı arama, kalori hesaplama ve AI öneri modülleri için gereken zorunlu ve isteğe bağlı veri alanlarını tanımlar.

## 1. Tarif Verisi Gereksinimleri
| Alan | Zorunlu mu? | Tip | Açıklama |
| :--- | :---: | :--- | :--- |
| `tarif_adi` | Evet | Metin | Tarifin benzersiz başlığı |
| `kategori` | Evet | Kategorik | 8 ana kategori (`ana yemek`, `tatlı`, `salata`, `çorba`, `kahvaltı`, `atıştırmalık`, `içecek`, `turşu`) |
| `porsiyon` | Evet | Metin / Sayı | Varsayılan `4 Kişilik` (porsiyon başı kalori hesabı için sayıya ayrıştırılır) |
| `hazirlik_suresi_dk` | Evet | Tam Sayı | Dakika cinsinden hazırlık süresi (eksikse varsayılan `15`) |
| `pisirme_suresi_dk` | Evet | Tam Sayı | Dakika cinsinden pişirme süresi (eksikse varsayılan `25`) |
| `zorluk` | Evet | Kategorik | `kolay`, `orta`, `zor` |
| `pisirme_yontemi` | Evet | Metin | `fırın`, `ocak`, `tencere`, `tava` vb. |
| `malzemeler` | Evet | Liste | Her eleman: `isim`, `miktar`, `birim`, `malzeme_kategorisi`, `tahmini_gram`, `kalori_kcal` |
| `yapilis_adimlari` | Evet | Liste | Sıralı hazırlama adımları |

## 2. Kalori ve Besin Değeri Gereksinimleri
* `toplam_kalori_kcal`: Tarifin tamamının toplam enerjisi (kcal).
* `porsiyon_basi_kalori_kcal`: `toplam_kalori_kcal / porsiyon_sayisi` (tam sayıya yuvarlanır).
* `porsiyon_basi_protein_g`, `porsiyon_basi_karbonhidrat_g`, `porsiyon_basi_yag_g`: Porsiyon başı makro besin değerleri (gram, 1 ondalık).
* `kalori_kapsama_orani`: Referans tablosundan birebir hesaplanan malzeme satırı yüzdesi.

## 3. Backend ile Paylaşılan Veritabanı Eşlemesi
Veri alanları Backend ekibinin kullandığı `database/create_tables.sql` (6 tablo: `recipes`, `ingredients`, `ingredient_nutrition`, `recipe_ingredients`, `users`, `user_favorites`) ile birebir eşleştirilmiştir.
