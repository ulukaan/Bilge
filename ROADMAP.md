# ROADMAP — 90 Günlük Uygulama Planı
**Başlangıç varsayımı:** Proje onayından sonraki ilk iş günü  
**Sürüm:** 1.0

## Faz 0 — Hazırlık (Gün 1–5)
- Geliştirme ortamı ve repository
- PHP 8.3+, PDO SQLite doğrulaması
- Kod standardı ve branch politikası
- Gereksinim gözden geçirme
- KVKK/hukuk ön inceleme
**Çıktı:** Çalışan boş uygulama, karar kayıtları

## Faz 1 — Tasarım ve veri modeli (Gün 6–15)
- Kullanıcı akışları
- Wireframe ve responsive tasarım
- Veri sözlüğü
- ERD
- SQL migration
- Rol/izin matrisi
- Tehdit modelleme oturumu
**Çıktı:** Onaylı PRD, şema ve tasarım

## Faz 2 — Çekirdek uygulama (Gün 16–30)
- Router ve controller yapısı
- PDO bağlantısı
- Login/logout
- CSRF ve session güvenliği
- Kullanıcı/rol yönetimi
- Araştırma dosyası CRUD
- Audit log servisi
**Kabul:** Yetkisiz kullanıcı kayıt okuyamaz/değiştiremez.

## Faz 3 — Araştırma kayıtları (Gün 31–45)
- Entity ve alias yönetimi
- Source katalogu
- Source document kayıtları
- Claim ve claim-source yönetimi
- Olay/kronoloji
- İlişki kayıtları
- Arama ve filtreleme
- CSV dışa aktarımı
**Kabul:** Bir örnek araştırma dosyası kaynaklı bulgularla tamamlanır.

## Faz 4 — Analiz ve rapor (Gün 46–60)
- Reviewer iş akışı
- Doğrulama statüleri
- Analist notları
- İlişki görselleştirmesi
- Yönetici özeti HTML
- PDF üretim entegrasyonu
- Rapor sürümleme
**Kabul:** Kaynakça ve kapsam notu içeren onaylı örnek rapor.

## Faz 5 — İzleme ve AI (Gün 61–75)
- İzinli RSS/API adaptör arayüzü
- Tekrarlı içerik tespiti
- İzleme kuyruğu
- P1–P4 bildirim sınıfları
- AI özet taslağı (feature flag arkasında)
- AI kaynak referansı zorunluluğu
**Kabul:** Yeni içerik otomatik alınır ama insan onayı olmadan bulguya dönüşmez.

## Faz 6 — Güvenlik, test ve yayın (Gün 76–90)
- Unit/integration test
- Yetki testleri
- CSRF/XSS/SQLi kontrolleri
- Dosya yükleme testleri
- Yedekleme ve geri yükleme testi
- Log ve hata yönetimi
- KVKK etki/uyum incelemesi
- UAT
- Canlıya geçiş kontrolü
**Kabul:** P0 gereksinimleri ve yayın kontrol listesi tamamlanır.

## Önceliklendirme
- P0: Güvenlik, kimlik doğrulama, araştırma, kaynak, bulgu, audit
- P1: İlişki, kronoloji, analiz, rapor, export
- P2: Otomatik izleme, AI, gelişmiş grafikler

## Riskler
| Risk | Etki | Önlem |
|---|---|---|
| Kaynak erişim koşulları değişir | Otomasyon aksar | Manuel fallback ve adaptör tasarımı |
| Yanlış kişi eşleştirme | İtibar/hukuk riski | İnsan onayı, çoklu ayırt edici unsur |
| AI halüsinasyonu | Yanlış rapor | Kaynak zorunluluğu, AI taslak statüsü |
| SQLite yazma kilidi | Performans | Kısa transaction, queue, gerekirse PostgreSQL |
| Veri sızıntısı | Çok yüksek | En az ayrıcalık, şifreleme, audit, yedek |
| Telif/şart ihlali | Hukuki risk | Link-first, şart inceleme, sınırlı saklama |

## Haftalık yönetim ritmi
- Haftalık sprint planlama
- Haftalık demo
- Açık hata ve risk listesi
- İki haftada bir güvenlik/mahremiyet kontrolü
- Her faz sonunda kabul testi
