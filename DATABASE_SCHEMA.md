# DATABASE_SCHEMA — Veri Modeli ve Sözlük
**Veritabanı:** SQLite 3  
**Şema dosyası:** `database/schema.sql`

## 1. Tasarım kararları
- Tekil varlık tablosu: kişi, kurum, şirket, kamu kurumu ve medya kuruluşu aynı `entities` tablosunda tür alanıyla tutulur.
- Kaynak, belge ve bulgu farklı tablolardır.
- Bulgu-kaynak bağlantısı çoktan çoğa `claim_sources` tablosuyla kurulur.
- İlişki kaydı bir bulguya dayanır.
- Geçmiş ve denetim izleri korunur.
- Hassas kişisel veriler için alan tasarlanmaz; gereksiz veri toplanmaz.
- SQLite foreign key desteği bağlantı açılırken etkinleştirilmelidir.

## 2. Ana tablolar
| Tablo | Açıklama |
|---|---|
| users | Kullanıcılar |
| roles | Roller |
| user_roles | Kullanıcı-rol eşleştirmesi |
| research_cases | Araştırma dosyaları |
| entities | Kişi/kurum/şirket varlıkları |
| entity_aliases | Alternatif isimler |
| sources | Kaynak katalogu |
| source_documents | Kaynaktan alınan belge/haber metadata'sı |
| claims | Bulgular/önermeler |
| claim_sources | Bulgu-kaynak desteği/çelişkisi |
| relationships | Varlıklar arası belgelenmiş ilişki |
| events | Kronoloji olayları |
| analyst_notes | Analist yorumları |
| monitoring_rules | Takip kuralları |
| monitoring_items | Alınan içerikler ve inceleme kuyruğu |
| reports | Üretilen raporlar |
| audit_logs | Kritik işlem geçmişi |

## 3. Kimlik standardı
- Araştırma: `RES-YYYY-NNNNN`
- Kişi: `PER-NNNNNN`
- Kurum: `ORG-NNNNNN`
- Şirket: `COM-NNNNNN`
- Kaynak: `SRC-NNNNNN`
- Belge: `DOC-NNNNNN`
- Bulgu: `CLM-NNNNNN`
- Olay: `EVT-NNNNNN`
- Rapor: `RPT-NNNNNN`

ID alanı veritabanında integer primary key olabilir; dışarı gösterilen kod uygulama katmanında üretilir. Kodlar tahmin edilebilir olsa da erişim kontrolü her istekte uygulanır.

## 4. Bulgu statüleri
`unverified`, `single_source`, `partially_verified`, `verified`, `contradicted`, `disproved`, `unclear`.

## 5. İlişki statüleri
`alleged`, `documented`, `disputed`, `ended`, `unknown`.

## 6. Önemli veri kuralları
- `verified` bulgu için en az bir `supports` kaynak bağlantısı ve reviewer onayı zorunludur.
- `relationships.claim_id` boş bırakılamaz.
- `source_documents.source_id` zorunludur.
- `published_at` bilinmiyorsa NULL bırakılır.
- `accessed_at` kaynak erişiminde uygulama tarafından doldurulur.
- Silme yerine mümkün olduğunda `archived_at`/durum değişimi kullanılır.
- Audit log üzerinde uygulama kullanıcısına UPDATE/DELETE yetkisi verilmez; gerçek kurcalamaya dayanıklılık için loglar ayrıca harici güvenli ortama aktarılmalıdır.

## 7. İndeksler
Araştırma durumu, varlık adı, kaynak URL, belge tarihi, bulgu durumu ve ilişki uçları için indeksler şemada tanımlıdır.

## 8. Geçiş notu
SQLite tek sunucu ve düşük/orta yazma yoğunluğu için uygundur. Yüksek eşzamanlı yazma, çoklu uygulama sunucusu veya kurumsal tenant ihtiyacında PostgreSQL geçişi değerlendirilir.
