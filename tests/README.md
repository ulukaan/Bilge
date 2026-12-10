# Test planı başlangıcı

Asgari test grupları:
- Auth: login, logout, session fixation, timeout
- RBAC: her rol için izin matrisi
- CSRF: state-changing endpoint
- SQL: prepared statement ve injection denemeleri
- XSS: tüm kullanıcı kontrollü alanların çıktı kaçışlaması
- Claims: kaynak olmadan verified yapılamaması
- Relationships: dayanak claim olmadan ilişki oluşturulamaması
- Reports: kaynakça, sürüm ve kapsam notu
- Export: rol kontrolü ve audit log
- Backup: SQLite yedeği geri yükleme
