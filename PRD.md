# PRD — Ürün Gereksinimleri Dokümanı
**Ürün:** OSINT & Intelligence Platform  
**Sürüm:** 1.0  
**Tarih:** 11.12.2026  
**Durum:** İlk geliştirme kapsamı

## 1. Ürün özeti
Platform; kişi, kurum, şirket, siyasi kurum, ekonomi ve medya konularında hukuka uygun açık kaynak araştırmalarını tek bir denetlenebilir çalışma alanında yönetir. Kaynak belgeleri, bulguları, analist değerlendirmelerini, ilişkileri, olayları ve raporları birbirine bağlar.

Ürün bir “kişi hakkında sınırsız veri toplama” aracı değildir. Her araştırma meşru ve belirli bir amaçla açılır; veri minimizasyonu, kaynak izlenebilirliği, insan kontrolü ve denetlenebilirlik zorunludur.

## 2. Ürün hedefleri
1. Her araştırmayı benzersiz dosya numarasıyla yönetmek.
2. Kişi/kurum/şirket kayıtlarını tekilleştirmek.
3. Kaynakları ve belgeleri URL, yayın tarihi, erişim tarihi ve kaynak türüyle arşivlemek.
4. Bulguları kaynaklarla ilişkilendirmek.
5. Doğrulama durumunu ve belirsizliği açıkça göstermek.
6. Belgelenmiş ilişkileri zaman aralığı ve kanıtlarıyla modellemek.
7. Haber/duyuru takiplerini izinli RSS/API/manuel giriş üzerinden yürütmek.
8. Yönetici özeti, ayrıntılı PDF ve Excel dışa aktarımı sağlamak.
9. Tüm kritik işlemleri audit log ile izlemek.
10. KVKK ve güvenlik gerekliliklerini tasarıma dahil etmek.

## 3. Kapsam
### 3.1 MVP kapsamı
- Kimlik doğrulama ve rol bazlı yetkilendirme
- Araştırma dosyaları
- Kişi, kurum ve şirket varlık kayıtları
- Alternatif adlar/unvanlar
- Kaynak envanteri
- Belge/haber kayıtları
- Bulgu ve bulgu-kaynak bağlantıları
- İlişki kayıtları
- Olay/kronoloji kayıtları
- Analist notları
- Temel arama ve filtreleme
- CSV dışa aktarımı; Excel uyumlu veri
- Yazdırılabilir HTML rapor ve PDF üretimine hazır rapor servisi
- Audit log ve yedekleme prosedürü

### 3.2 Sonraki sürümlere bırakılanlar
- Gelişmiş ilişki grafiği
- İzinli kaynaklardan otomatik RSS/API alımı
- Yapay zekâ ile taslak özet ve konu sınıflandırma
- Otomatik değişiklik tespiti
- Gelişmiş PDF tasarımı
- Çok dilli arayüz
- PostgreSQL'e geçiş seçeneği
- Çok kurumlu/tenant mimarisi

### 3.3 Kapsam dışı
- Özel hesaplara veya kapalı sistemlere erişim
- Parola kırma, güvenlik kontrolü aşma, gizli veri toplama
- Özel mesaj/iletişim izleme
- Hassas kişisel veri profillemesi
- Yüz tanıma, biyometrik kimlik tespiti veya kişi konum takibi
- Kaynağı belirsiz iddiaları gerçek gibi sunma
- Otomatik hukuki suçluluk/tehlikelilik puanı üretme

## 4. Kullanıcı rolleri
| Rol | Yetkiler |
|---|---|
| Administrator | Kullanıcı/rol, sistem ayarları, tüm kayıtlar |
| Research Director | Araştırma açma, atama, onay, rapor yayımlama |
| Researcher | Araştırma, varlık, kaynak ve belge girişi |
| Analyst | Bulguları değerlendirme, ilişki ve analiz oluşturma |
| Reviewer | Kaynak/bulgu kontrolü, düzeltme talebi |
| Viewer | Yetkili olduğu dosyaları salt okunur görüntüleme |

En az ayrıcalık ilkesi uygulanır. Araştırmacı kendi bulgusunun nihai onayını tek başına veremez.

## 5. Temel kullanıcı akışları
### Akış A — Yeni araştırma
1. Kullanıcı “Yeni araştırma” açar.
2. Amaç, kapsam, konu tipi, araştırma soruları ve saklama gerekçesi girilir.
3. Sistem `RES-YYYY-NNNNN` numarası üretir.
4. Araştırma sorumlusu atanır.
5. Kaynak ve varlık kayıtları eklenir.
6. Bulgular oluşturulur ve kaynaklarla bağlanır.
7. Reviewer kontrol eder.
8. Onaylanan bulgular rapora alınır.

### Akış B — Kaynak ve bulgu
1. Kaynak kaydı oluşturulur.
2. Belge kaydı URL ve yayın/erişim tarihiyle eklenir.
3. Belgeden alınan olgu/iddia, nötr bir ifadeyle bulgu olarak yazılır.
4. Bulguya destekleyen ve çelişen kaynaklar bağlanır.
5. Doğrulama durumu atanır.
6. Analist yorumunu ayrı kayıtta tutar.

### Akış C — İlişki
1. Kaynak ve hedef varlık seçilir.
2. İlişki türü ve geçerlilik tarihleri girilir.
3. İlişkiyi destekleyen bulgu bağlanır.
4. İlişki durumu “iddia / doğrulandı / çelişkili / sona erdi” olarak belirlenir.
5. Grafik ekranında ilişki türü ve kanıt durumu ayrı gösterilir.

### Akış D — Rapor
1. Araştırma dosyası seçilir.
2. Rapor tipi seçilir.
3. Yalnızca yayıma uygun ve kaynaklı bulgular dahil edilir.
4. Belirsizlikler ve kapsam sınırlamaları eklenir.
5. Reviewer ve Director onayı alınır.
6. PDF/HTML ve CSV/XLSX uyumlu çıktı üretilir.

## 6. Fonksiyonel gereksinimler
| ID | Gereksinim | Öncelik | Kabul ölçütü |
|---|---|---|---|
| FR-001 | Kullanıcı girişi | P0 | Parola güvenli hash ile doğrulanır |
| FR-002 | Rol bazlı erişim | P0 | Her istekte sunucu tarafında yetki kontrolü |
| FR-003 | Araştırma CRUD | P0 | Dosya açma, düzenleme, durum değiştirme |
| FR-004 | Varlık CRUD | P0 | Kişi/kurum/şirket türü desteklenir |
| FR-005 | Kaynak kataloğu | P0 | URL, tür, yayıncı, erişim tarihi saklanır |
| FR-006 | Belge kaydı | P0 | Kaynak ve araştırmayla ilişkilendirilir |
| FR-007 | Bulgu yönetimi | P0 | Bulgu kaynak olmadan “doğrulandı” yapılamaz |
| FR-008 | Destek/çelişki bağlantısı | P0 | Kaynak-bulgu ilişkisi türü tutulur |
| FR-009 | İlişki yönetimi | P1 | İki varlık ve dayanak bulgu bağlanır |
| FR-010 | Kronoloji | P1 | Olay tarihi ve kaynak ilişkisi tutulur |
| FR-011 | Analist notu | P1 | Olgu ile yorum ayrılır |
| FR-012 | Arama/filtre | P1 | Araştırma, varlık, kaynak ve durum filtresi |
| FR-013 | CSV dışa aktarım | P1 | Yetki kontrolü ve audit kaydı |
| FR-014 | Rapor üretimi | P1 | Kaynakça ve kapsam sınırlaması dahil |
| FR-015 | RSS/API takip | P2 | İzinli kaynak adaptörü ve tekrar kontrolü |
| FR-016 | AI taslak özeti | P2 | Kaynak referanslarıyla taslak üretir; insan onayı zorunlu |
| FR-017 | Bildirim | P2 | Yeni içerik inceleme kuyruğuna düşer |
| FR-018 | Audit log | P0 | Kritik CRUD ve dışa aktarma kaydedilir |

## 7. Veri ve kalite gereksinimleri
- Her bulgu en az bir kaynak kaydına bağlanmalıdır.
- Her kaynakta erişim tarihi bulunmalıdır.
- Kaynak yayın tarihi bilinmiyorsa `NULL` bırakılır; tahmin edilmez.
- Kişi eşleştirmesi yalnızca isim benzerliğine dayandırılmaz.
- Aynı haberin kopyaları bağımsız kaynak sayılmaz.
- İlişki kaydı için dayanak bulgu zorunludur.
- AI metni `analyst_notes` veya taslak alanında tutulur; doğrudan kanıt olarak kullanılamaz.
- Düzeltme ve durum değişiklikleri audit log'a yazılır.

## 8. Niteliksel gereksinimler
- Responsive arayüz; masaüstü öncelikli, mobil uyumlu.
- Türkçe karakter ve UTF-8 desteği.
- PDO prepared statements.
- CSRF koruması.
- Çıktı kaçışlama (XSS koruması).
- Güvenli oturum cookie ayarları.
- Yedekleme ve geri yükleme prosedürü.
- Uygulama dosyaları web root dışında.
- Hata mesajlarında stack trace veya sır gösterilmemesi.
- Raporların üretim sürümü, tarih ve araştırma ID'si taşıması.

## 9. Başarı ölçütleri
- Raporlanan olguların %100'ünde kaynak bağlantısı.
- “Doğrulandı” durumundaki bulguların %100'ünde reviewer kontrolü.
- Kaynaksız iddia oranı: %0.
- Yinelenen belge oranı: hedef <%2.
- Kritik işlemlerin %100'ünde audit kaydı.
- Yedekleme geri yükleme testinin aylık başarılı olması.
- Otomatik haber alımında her kayıt için kaynak URL ve alınma zamanı tutulması.

## 10. Varsayımlar ve bağımlılıklar
- Kaynakların API/RSS/erişim şartları değişebilir.
- Her kaynak otomasyona uygun değildir.
- PDF/Excel üretimi için sürüme uygun, bakımı yapılan kütüphane seçimi gerekir.
- AI servisi isteğe bağlıdır; sistem AI olmadan da temel araştırma yapabilmelidir.
- Hukuki uygunluk, veri sorumlusu rolü ve saklama süreleri canlı öncesi uzman tarafından onaylanır.

## 11. Yayın kriteri
MVP; P0 gereksinimleri, güvenlik kontrol listesi, yedekleme testi, temel kullanıcı kabul testleri ve örnek araştırma dosyasının uçtan uca raporlanması tamamlanmadan üretime alınmaz.
