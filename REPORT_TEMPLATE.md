# REPORT_TEMPLATE — Raporlama Standardı
**Sürüm:** 1.0

## 1. Rapor türleri
1. Yönetici özeti: 2–3 sayfa hedef.
2. Ayrıntılı araştırma raporu: kapsamına göre 10–40 sayfa.
3. Güncelleme raporu: önceki rapordan bu yana değişenler.
4. Kaynak envanteri: kullanılan kaynak ve belge listesi.

## 2. Kapak şablonu
**OSINT & INTELLIGENCE PLATFORM**  
**ARAŞTIRMA RAPORU**

- Rapor başlığı: `[Konu]`
- Araştırma kodu: `[RES-YYYY-NNNNN]`
- Rapor kodu/sürümü: `[RPT-NNNNNN / v1]`
- Hazırlanma tarihi: `[GG.AA.YYYY]`
- Son kaynak kontrol tarihi: `[GG.AA.YYYY]`
- Hazırlayan: `[Yetkili rol/ekip]`
- Durum: `[Taslak / İncelemede / Onaylı]`
- Sınıflandırma: `[Kurum içi / Müşteri gizli / Kamuya açık]`

## 3. Yönetici özeti
### Araştırma amacı
`[Araştırmanın neden yapıldığı ve hangi sorulara yanıt aradığı.]`

### Kapsam ve yöntem
`[İncelenen dönem, kaynak türleri, kapsam dışı bırakılan alanlar.]`

### Öne çıkan bulgular
1. `[Bulgu — CLM kodu — doğrulama durumu]`
2. `[Bulgu — CLM kodu — doğrulama durumu]`
3. `[Bulgu — CLM kodu — doğrulama durumu]`

### Genel değerlendirme
`[Kanıta dayalı, ölçülü analist değerlendirmesi. Olgu ve yorum açıkça ayrılır.]`

### Belirsizlikler ve sınırlamalar
`[Eksik veri, erişilemeyen kayıt, çelişki, kimlik belirsizliği.]`

## 4. Ayrıntılı rapor içindekiler
1. Kapak
2. Yönetici özeti
3. Araştırma amacı ve soruları
4. Kapsam ve sınırlamalar
5. Metodoloji
6. Genel profil
7. Kronolojik geçmiş
8. Kurumsal/şirket kayıtları
9. Belgelenmiş ilişkiler
10. Medya ve kamuya açık açıklamalar
11. Finansal/ekonomik veriler (uygunsa)
12. Bulgular ve doğrulama tablosu
13. Çelişkiler ve açık sorular
14. Analist değerlendirmesi
15. Sonuç
16. Kaynakça
17. Ekler

## 5. Bulgu tablosu
| Bulgu ID | Bulgu | Durum | Dayanak | Tarih |
|---|---|---|---|---|
| CLM-000001 | `[Nötr ifade]` | verified | DOC-000001 | `[tarih]` |

## 6. İlişki tablosu
| Kaynak varlık | İlişki | Hedef varlık | Dönem | Durum | Dayanak |
|---|---|---|---|---|---|
| `[Varlık A]` | `[Yönetici]` | `[Şirket B]` | `[dönem]` | documented | CLM-... |

## 7. Kaynakça standardı
Her kaynak için:
- Kaynak ID
- Yayıncı/kaynak adı
- Belge başlığı
- URL
- Yayın tarihi (bilinmiyorsa “belirtilmemiş”)
- Erişim tarihi
- Kaynak sınıfı
- İlgili bulgu ID'leri

## 8. Zorunlu rapor notu
“Bu rapor, belirtilen tarih aralığında erişilebilen ve raporda listelenen kaynaklarla sınırlı açık kaynak araştırmasına dayanır. Bulgular, belirtilen doğrulama statülerine göre değerlendirilmiştir. Kaynaklarda yer almayan bilgiler hakkında sonuç çıkarılmamış; doğrulanmamış iddialar kesin olgu olarak sunulmamıştır. Rapor hukuki görüş, adli tespit veya resmî sicil belgesinin yerine geçmez.”

## 9. PDF üretim standardı
- UTF-8 ve Türkçe karakter desteği
- Başlık/altbilgi ve sayfa numarası
- Rapor kodu ve sürümü
- Kaynakça linkleri tıklanabilir
- Tablolar sayfa dışına taşmamalı
- Her sayfada rapor sınıflandırması
- PDF metadata'sında başlık, tarih ve sürüm
- Yayımlanan PDF'nin SHA-256 özeti saklanmalı

## 10. Rapor sürümleme
- v0.x: Taslak
- v1.0: İlk onaylı sürüm
- v1.1: Küçük güncelleme
- v2.0: Kapsamlı revizyon
Eski raporlar üzerine yazılmaz. Yeni sürüm üretilir ve önceki sürüme referans verilir.
