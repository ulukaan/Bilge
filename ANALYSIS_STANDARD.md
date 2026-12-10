# ANALYSIS_STANDARD — Doğrulama ve Analiz Standardı
**Sürüm:** 1.0

## 1. Amaç
Bu belge, araştırma dosyalarında kullanılan bulgu, kaynak, ilişki ve analist değerlendirmelerinin tutarlı biçimde sınıflandırılmasını sağlar.

## 2. Olgu, iddia ve yorum
- **Belge olgusu:** Belgenin yayımlandığı, belirli bir ifadeyi içerdiği gibi doğrudan gözlemlenebilir durum.
- **İddia:** Bir kaynak veya kişi tarafından ileri sürülen, henüz bağımsız biçimde kanıtlanmamış önerme.
- **Doğrulanmış olgu:** Uygun kanıt ve inceleme ile desteklenmiş önerme.
- **Analist değerlendirmesi:** Bulgulardan çıkarılan, yorum olduğu açıkça belirtilen sonuç.
- **Hipotez:** Test edilmesi gereken olası açıklama; gerçek olarak raporlanamaz.

## 3. Kaynak sınıfı
| Sınıf | Tanım |
|---|---|
| A | Birincil resmî kayıt, özgün belge veya doğrudan kayıt |
| B | Güvenilir editoryal denetime sahip yayın/kurumsal rapor |
| C | Uzman açıklaması veya konuya yakın kurumsal kaynak |
| D | Tekil ikincil kaynak; teyit ihtiyacı yüksek |
| E | Anonim, kökeni belirsiz veya doğrulanamayan içerik |

Kaynak sınıfı kaynağın niteliğini gösterir. Belge içindeki her cümleyi doğrulamaz.

## 4. Bulgu doğrulama durumları
- `unverified`: İnceleme tamamlanmadı.
- `single_source`: Tek kaynak var.
- `partially_verified`: Önermenin yalnızca bir kısmı destekleniyor.
- `verified`: Uygun dayanak ve reviewer kontrolü tamamlandı.
- `contradicted`: Güvenilir kaynaklar arasında çözümlenmemiş çelişki var.
- `disproved`: Güvenilir karşı kanıt önermeyi geçersiz kılıyor.
- `unclear`: Mevcut kanıtla sonuç çıkarılamıyor.

## 5. Doğrulama kontrol listesi
Her bulgu için:
1. Kaynak orijinal mi?
2. Yayıncı ve belge tarihi belli mi?
3. Kaynak iddiayı doğrudan mı destekliyor?
4. İsim/kurum eşleştirmesi doğru mu?
5. Zaman aralığı doğru mu?
6. Bağımsız teyit var mı?
7. Teyit kaynakları gerçekten bağımsız mı?
8. Karşıt veya düzeltici kaynak var mı?
9. İfade kanıtın taşıdığından daha güçlü mü?
10. Mahremiyet ve amaç sınırlılığına uygun mu?

## 6. Güven değerlendirmesi
Sistemde mekanik “kaynak sayısı = güven” puanı kullanılmaz. Analist aşağıdaki boyutları nitel olarak değerlendirir:
- Kaynak otoritesi
- Birincillik/doğrudanlık
- Belge özgünlüğü
- Bağımsız teyit
- Zaman ve bağlam uyumu
- Karşı kanıtın varlığı
- Kimlik eşleştirme kesinliği

Nihai güven etiketi: düşük / orta / yüksek / değerlendirilemedi. Gerekçe metin olarak zorunludur.

## 7. Bağımsızlık ve kopya haberler
Aynı ajans metnini, basın bültenini veya tek bir haberi yeniden yayımlayan siteler ayrı teyit sayılmaz. `source_independence_group` alanı aynı kök kaynağı işaretlemek için kullanılır.

## 8. İlişki analizi
İlişki kaydı şu bilgileri içermelidir:
- Kaynak varlık
- Hedef varlık
- İlişki türü
- Başlangıç/bitiş tarihi
- Dayanak bulgu
- Durum
- Açıklama

İlişki türleri örnekleri: resmî yönetici, yönetim kurulu üyesi, kurucu, kamuya açıklanmış ortak, çalışan, kurumsal iş birliği, üyelik, proje ilişkisi.

Bir toplantıda birlikte bulunmak, fotoğrafta yan yana görünmek veya aynı etkinliğe katılmak tek başına ticari/siyasi ortaklık kanıtı değildir. Dolaylı ilişki grafiği, ara bağlantıları açıkça gösterir. Hipotez ilişkileri doğrulanmış ilişkilerle aynı çizgi/renkte gösterilmez.

## 9. Zaman ve güncellik
- Görevler ve ilişkiler tarih aralığıyla tutulur.
- Yayın tarihi ile olay tarihi ayrıdır.
- “Güncel” ifadesi, kontrol tarihi ve kaynak tarihiyle desteklenmelidir.
- Eski bilgi, güncelmiş gibi sunulmaz.
- Tarih bilinmiyorsa tahmin yapılmaz.

## 10. Analist notları
Analist notu şu tiplerden biri olmalıdır:
- Analysis
- Hypothesis
- Limitation
- Question
- Recommendation

Notun yazarı ve tarihi tutulur. Analist görüşü kaynak belgesi gibi gösterilemez.

## 11. Çelişki yönetimi
Çelişki tespitinde:
1. İki ifade de ayrı kayıt edilir.
2. Kaynakların tarihleri ve bağlamları karşılaştırılır.
3. Olası unvan değişimi, isim benzerliği veya dönem farkı incelenir.
4. Çözülemiyorsa `contradicted` veya `unclear` kalır.
5. Yönetici özetinde önemli çelişki açıkça belirtilir.

## 12. Risk analizi
Risk değerlendirmesi, kişiyi “suçlu”, “tehlikeli” veya “güvenilmez” olarak etiketleyen otomatik skor üretmez. Kurumsal araştırmalarda riskler; operasyonel, finansal, düzenleyici, itibar ve veri kalitesi başlıklarında, kanıt ve etki açıklamasıyla değerlendirilir.

## 13. AI kullanım standardı
AI yalnızca:
- Metin taslağı özetleme
- Konu/kategori önerisi
- Yinelenen içerik adayı tespiti
- Kaynaklar arası olası çelişki işaretleme
- Rapor dilini sadeleştirme
işlerinde yardımcı olabilir.

AI:
- Kaynak üretmez veya var olmayan URL uyduramaz.
- Doğrulama statüsünü tek başına “verified” yapamaz.
- Kişi kimliğini yalnızca isim benzerliğiyle eşleştiremez.
- İddia veya suçlamayı gerçek olarak yazamaz.
- İnsan onayı olmadan rapor yayımlayamaz.

AI çıktısında kullanılan belge ID'leri ve model/işlem zamanı saklanır. AI servisine gönderilen veri, kişisel veri ve gizlilik bakımından ayrıca değerlendirilir.

## 14. Rapor öncesi kalite kontrol
- [ ] Her olgu kaynaklı
- [ ] Kaynak URL'si çalışıyor veya erişim sorunu not edilmiş
- [ ] Yayın ve erişim tarihleri ayrılmış
- [ ] Kimlik eşleştirmesi kontrol edilmiş
- [ ] Çelişkiler açıklanmış
- [ ] İddia ve olgu ayrılmış
- [ ] Analist yorumu etiketlenmiş
- [ ] Hassas/amaç dışı veri çıkarılmış
- [ ] Reviewer onayı alınmış
- [ ] Rapor sürümü ve tarih eklenmiş
