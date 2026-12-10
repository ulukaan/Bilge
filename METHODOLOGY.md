# METHODOLOGY — Araştırma Metodolojisi
**Sürüm:** 1.0

## 1. Amaç ve ilkeler
Bu metodoloji, hukuka uygun açık kaynaklardan elde edilen bilgilerin sistematik biçimde toplanması, doğrulanması, analiz edilmesi ve raporlanmasını tanımlar.

Temel ilkeler:
1. Amaç sınırlılığı: Her araştırma belirli, meşru ve yazılı bir amaçla açılır.
2. Veri minimizasyonu: Amaç için gerekli olmayan veri toplanmaz.
3. Kaynak izlenebilirliği: Her olgu kaynağına geri götürülebilir.
4. Olgu-iddia-yorum ayrımı: Bu üç kategori karıştırılmaz.
5. Bağımsız doğrulama: Kopya haberler ayrı teyit sayılmaz.
6. Zaman bağlamı: Her görev ve ilişki için geçerlilik tarihleri tutulur.
7. Karşı kanıt: Destekleyici kaynak kadar çelişen kaynak da kaydedilir.
8. İnsan denetimi: AI taslak üretir; nihai değerlendirme yetkili analisttedir.
9. Mahremiyet: Özel hayat, özel iletişim ve hassas kişisel veri kapsam dışıdır.
10. Düzeltilebilirlik: Hatalı kayıt silinerek iz kaybettirilmez; düzeltme geçmişi korunur.

## 2. Araştırma yaşam döngüsü
### Aşama 1 — Talep ve kapsam
Araştırma kaydı açılır. Şunlar zorunludur:
- Araştırma amacı
- Araştırma konusu ve türü
- Araştırma soruları
- Kapsam ve kapsam dışı konular
- Hukuki/işleme gerekçesi değerlendirmesi
- Sorumlu araştırmacı
- Planlanan gözden geçirme tarihi
- Saklama ve imha değerlendirmesi

### Aşama 2 — Varlık tanımlama
Kişi, kurum veya şirket kaydı açılır. Aynı isimli kayıtlar yalnızca ad benzerliğine göre birleştirilmez. Eşleştirme için birden fazla ayırt edici, kamuya açık ve amaca uygun unsur aranır. Gereksiz doğum tarihi, adres veya aile verisi toplanmaz.

### Aşama 3 — Kaynak keşfi
Kaynak kataloğundaki resmî kayıtlar, kurum siteleri, güvenilir yayınlar, açık veri portalları ve izinli RSS/API kaynakları kullanılır. Kaynağın:
- Yayıncısı
- Kaynak türü
- Birincil/ikincil niteliği
- Yayın tarihi
- Erişim tarihi
- Kullanım/yeniden kullanım koşulları
kaydedilir.

### Aşama 4 — Belge kaydı
Her belge için başlık, URL, yayıncı, yayın tarihi (biliniyorsa), erişim tarihi, içerik türü, dil, ilgili araştırma ve kaynak kaydı saklanır. Tam metin veya dosya saklanacaksa telif, erişim ve saklama şartları kontrol edilir. Gerekmedikçe tam içerik kopyalanmaz; kaynak bağlantısı ve kısa araştırma notu tercih edilir.

### Aşama 5 — Bulgu çıkarımı
Bulgu, belgedeki olguyu/iddianın ne olduğunu nötr ve ölçülü şekilde ifade eder.
- “Şirketin 2024 faaliyet raporunda X açıklanmıştır.” — belge içeriğine dair olgu.
- “Şirket X'i kesin olarak yaptı.” — ancak bağımsız kanıt varsa yazılabilir.
- “Kişi Y ile bağlantılıdır.” — ilişki türü ve kanıtı açıklanmadan kullanılmaz.

Her bulgu:
- Tek bir ana önermeyi içermeli
- Kaynakla bağlantılı olmalı
- Tarih ve kapsamı belirtmeli
- Destek/çelişki durumunu içermeli
- Doğrulama statüsü almalı

### Aşama 6 — Doğrulama
Kaynak niteliği, belge özgünlüğü, doğrudanlık, bağımsız teyit, tarih tutarlılığı ve karşı kanıt incelenir. Kaynak adedi tek başına güven ölçütü değildir. Aynı ajans haberini kopyalayan yayınlar tek kaynak ailesi olarak ele alınır.

### Aşama 7 — Analiz
Analiz, doğrulanmış olgulara dayanır. Analist yorumu ayrı kaydedilir ve “değerlendirme” olarak etiketlenir. İlişki haritalarında doğrudan, dolaylı ve hipotez ilişkileri görsel olarak ayrılır.

### Aşama 8 — İnceleme ve rapor
Reviewer; kaynak, ifade, tarih, kimlik eşleştirmesi, çelişki, mahremiyet ve rapor dilini kontrol eder. Rapor yayımlama yetkisi Research Director rolündedir.

### Aşama 9 — İzleme ve güncelleme
Yeni haber/duyuru ilk olarak inceleme kuyruğuna düşer. Otomatik eşleşme kesin kişi kimliği kabul edilmez. Analist ilgili varlığı doğrular, yeni bulgu oluşturur ve önceki rapora etkisini değerlendirir.

## 3. Araştırma kategorileri
- Kişi: kamuya açık mesleki biyografi, görevler, yayımlanmış çalışmalar ve resmî açıklamalar.
- Kurum: kuruluş, amaç, yönetim, faaliyet, resmî duyurular.
- Şirket: tescil ilanları, kamuya açık yönetim, faaliyet raporu, KAP bildirimi, marka/patent.
- Siyaset: seçilmiş/görevlendirilmiş kamu rolleri, parlamento kayıtları, parti/kurum açıklamaları.
- Ekonomi: resmî istatistikler, finansal açıklamalar, sektör verileri.
- Medya: haber, röportaj, açıklama ve düzeltmeler.
- Hukuk: erişime açık mevzuat ve kararlar; hukuki tavsiye veya suçluluk hükmü üretilmez.

## 4. Zaman standardı
- Tarihler ISO 8601 biçiminde saklanır.
- Veritabanında UTC tercih edilir; arayüzde `Europe/Istanbul` gösterilir.
- `published_at`, `accessed_at`, `valid_from`, `valid_to` birbirinden farklıdır.
- Bilinmeyen tarih tahmin edilmez.
- Görev/ilişki değişikliklerinde geçmiş kayıt korunur.

## 5. Kaynak arşivleme
- URL ve erişim zamanı saklanır.
- İçerik özeti ve başlık saklanabilir.
- Tam metin, ekran görüntüsü veya PDF yalnızca yasal ve lisans koşulları izin veriyorsa saklanır.
- Dosya saklanıyorsa SHA-256 hash ve MIME tipi kaydedilir.
- Kaynak değişirse önceki kayıt üzerine yazılmaz; yeni sürüm veya yeni belge kaydı açılır.

## 6. Araştırma kapanışı
Dosya kapatılmadan önce:
- Araştırma soruları yanıtlanmış veya açık kalanlar işaretlenmiş olmalı.
- Tüm raporlanan olgular kaynaklı olmalı.
- Karşı kanıtlar değerlendirilmiş olmalı.
- Kimlik belirsizlikleri açıklanmalı.
- Rapor onayı kaydedilmeli.
- Saklama süresi ve sonraki gözden geçirme tarihi belirlenmeli.
