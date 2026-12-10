# Bilge — OSINT & Intelligence Platform
**İlk geliştirme paketi — v1.0 — Aralık 2026**

Bilge; hukuka uygun açık kaynak araştırması, kaynak yönetimi, bulgu doğrulama, ilişki analizi ve raporlama için PHP + SQLite tabanlı bir başlangıç projesidir.

## Teknoloji
- PHP 8.3+
- SQLite 3 (PDO)
- HTML5, CSS3, Vanilla JavaScript
- Composer (yalnızca bağımlılık yönetimi; uygulama çekirdeği framework bağımsız)
- Linux + Apache/Nginx; geliştirme için PHP built-in server

## Paket içeriği
- `PRD.md`: Ürün gereksinimleri
- `METHODOLOGY.md`: Araştırma metodolojisi
- `DATABASE_SCHEMA.md`: Veri modeli ve veri sözlüğü
- `database/schema.sql`: Çalıştırılabilir SQLite şeması
- `SOURCE_CATALOG.md`: Türkiye ve uluslararası kaynak envanteri
- `ANALYSIS_STANDARD.md`: Doğrulama ve analiz standardı
- `REPORT_TEMPLATE.md`: Yönetici özeti ve ayrıntılı rapor şablonları
- `ROADMAP.md`: 90 günlük geliştirme planı
- `SECURITY.md`: Teknik güvenlik standardı
- `PRIVACY.md`: KVKK ve mahremiyet kontrol çerçevesi
- `PROJECT_STRUCTURE.md`: PHP başlangıç dosya yapısı
- `src/`, `public/`, `config/`, `database/`, `storage/`, `cron/`, `tests/`: başlangıç iskeleti

## Hızlı başlangıç
1. PHP 8.3+ ve PDO SQLite eklentisini kurun.
2. Projeyi web kök dizininin dışına çıkarın.
3. `config/config.example.php` dosyasını `config/config.php` olarak kopyalayın.
4. `storage/` dizinine yalnızca uygulama kullanıcısının erişebildiğini doğrulayın.
5. `php scripts/init-db.php` komutunu çalıştırın.
6. Geliştirme sunucusu: `php -S 127.0.0.1:8080 -t public`
7. Tarayıcıdan `http://127.0.0.1:8080` adresini açın.

> Üretim ortamında PHP built-in server kullanmayın. HTTPS, güvenli oturum ayarları, erişim kontrolleri, yedekleme ve güvenlik testleri tamamlanmadan gerçek kişilere ait araştırma verisi yüklemeyin.

## Bilinçli kapsam sınırları
- Bu sürüm otomatik olarak tüm interneti taramaz.
- Yalnızca izin verilen API/RSS/manuel kaynak adaptörleri eklenir.
- CAPTCHA, erişim kontrolü, robots politikası veya kullanım şartları aşılmaz.
- Özel hesaplar, özel iletişimler, hassas kişisel veriler ve izinsiz takip kapsam dışıdır.
- AI çıktısı tek başına kanıt veya doğrulama kabul edilmez.
- Şema başlangıç altyapısıdır; canlıya geçiş öncesi hukuk, güvenlik ve veri koruma incelemesi gerekir.

## Lisans ve kullanım
Bu paket özel bir başlangıç projesidir. Kaynakların kendi lisans, erişim ve yeniden kullanım koşulları ayrıca uygulanır.
