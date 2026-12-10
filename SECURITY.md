# SECURITY — Teknik Güvenlik Standardı
**Sürüm:** 1.0

## 1. Güvenlik hedefi
Araştırma kayıtlarının gizliliği, bütünlüğü ve erişilebilirliği korunur. Güvenlik kontrolleri uygulama, sunucu, dosya depolama ve operasyon katmanlarında uygulanır.

## 2. Kimlik doğrulama
- Parolalar `password_hash()` ile `PASSWORD_DEFAULT` kullanılarak hash'lenir.
- Girişte `password_verify()` kullanılır.
- Başarılı girişten sonra session ID yenilenir.
- Hatalı girişler için hız sınırlaması ve geçici kilitleme uygulanır.
- Varsayılan kullanıcı/parola üretim ortamında bulunmaz.
- MFA sonraki sürümde zorunlu hedef olarak eklenir.

## 3. Yetkilendirme
- Her endpoint sunucu tarafında rol ve kaynak kapsamı kontrolü yapar.
- UI'da buton gizlemek yetkilendirme değildir.
- Viewer salt okunurdur.
- Researcher nihai raporu onaylayamaz.
- Reviewer kendi oluşturduğu bulguyu tek başına nihai onaylayamaz.
- Yönetici işlemleri audit log'a yazılır.

## 4. Oturum ve HTTP
- HTTPS zorunludur.
- Cookie: Secure, HttpOnly, SameSite=Lax/Strict.
- Session cookie-only; URL session ID kapalı.
- Session timeout ve logout invalidation uygulanır.
- HSTS, uygun CSP, X-Content-Type-Options, Referrer-Policy ve frame koruması yapılandırılır.
- Üretimde ayrıntılı hata gösterimi kapatılır.

## 5. Uygulama güvenliği
- PDO prepared statements zorunlu.
- HTML çıktısı bağlama uygun escape edilir.
- CSRF token tüm state-changing formlarda kontrol edilir.
- Dosya yüklemeleri tür, boyut, uzantı ve MIME ile doğrulanır.
- Yüklenen dosyalar web root dışında tutulur.
- Kullanıcı girdisi shell komutuna veya SQL'e birleştirilmez.
- URL alımı yapılacaksa SSRF koruması uygulanır; localhost, private IP, link-local ve metadata adresleri engellenir.
- Harici URL yönlendirmeleri allowlist ve güvenli yönlendirme kontrolünden geçer.

## 6. SQLite ve dosya güvenliği
- Veritabanı web root dışında tutulur.
- Dosya izinleri en az ayrıcalık prensibine göre ayarlanır.
- `PRAGMA foreign_keys=ON` her bağlantıda çalıştırılır.
- WAL dosyaları ve yedekler de veritabanı kadar hassas kabul edilir.
- Üretim yedeği şifreli saklanır.
- Yedek geri yükleme düzenli test edilir.
- SQLite dosyasına doğrudan kullanıcı indirme yolu verilmez.

## 7. Gizli anahtarlar
- API anahtarları config dosyasına veya Git'e yazılmaz.
- Ortam değişkeni veya secret manager kullanılır.
- `config/config.php`, `.env`, log, backup ve storage web üzerinden erişilemez.
- Anahtar rotasyonu prosedürü tutulur.

## 8. Audit ve izleme
Aşağıdaki olaylar kaydedilir:
- Giriş/çıkış
- Başarısız giriş
- Kullanıcı/rol değişikliği
- Araştırma ve bulgu oluşturma/düzenleme/arşivleme
- Kaynak/ilişki değişikliği
- Rapor oluşturma/onaylama/dışa aktarma
- Yetki reddi
- Yedekleme ve geri yükleme

Audit kaydında parola, token, API anahtarı, özel veri veya gereksiz tam IP tutulmaz. IP gerekiyorsa hukuki gerekçe ve saklama süresi değerlendirilerek pseudonymization uygulanır.

## 9. Yedekleme ve kurtarma
- Günlük şifreli yedek
- Ayrı fiziksel/hesapsal ortamda kopya
- Yedek bütünlük hash'i
- Aylık geri yükleme testi
- RPO/RTO hedefleri iş sahibi tarafından belirlenir
- Yedekler için saklama ve imha süresi tanımlanır

## 10. Güvenlik yayın kontrolü
- [ ] HTTPS ve güvenli cookie
- [ ] Varsayılan parola yok
- [ ] Rol/izin testleri
- [ ] CSRF testleri
- [ ] XSS çıktı kaçışlama
- [ ] SQL injection testleri
- [ ] Dosya yükleme kısıtları
- [ ] SSRF koruması (harici fetch varsa)
- [ ] Hata detayları kapalı
- [ ] Secret taraması
- [ ] Yedekleme/restore testi
- [ ] Audit log testi
- [ ] Bağımlılık güncelliği kontrolü
