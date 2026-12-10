# PROJECT_STRUCTURE — PHP Başlangıç Proje Yapısı

```text
osint-platform/
├── app/
│   ├── Core/
│   │   ├── App.php
│   │   ├── Router.php
│   │   ├── Database.php
│   │   ├── Auth.php
│   │   ├── Csrf.php
│   │   ├── Response.php
│   │   └── Validator.php
│   ├── Controllers/
│   │   ├── AuthController.php
│   │   ├── DashboardController.php
│   │   ├── ResearchCaseController.php
│   │   ├── EntityController.php
│   │   ├── SourceController.php
│   │   ├── ClaimController.php
│   │   ├── RelationshipController.php
│   │   └── ReportController.php
│   ├── Models/
│   ├── Services/
│   │   ├── AuditService.php
│   │   ├── ClaimVerificationService.php
│   │   ├── ExportService.php
│   │   └── ReportService.php
│   ├── Collectors/
│   │   ├── CollectorInterface.php
│   │   └── ManualCollector.php
│   ├── Middleware/
│   │   ├── AuthMiddleware.php
│   │   ├── RoleMiddleware.php
│   │   └── CsrfMiddleware.php
│   └── Views/
│       ├── layouts/
│       ├── auth/
│       ├── dashboard/
│       ├── research/
│       ├── entities/
│       └── reports/
├── config/
│   ├── config.example.php
│   └── config.php             # Git dışında
├── database/
│   ├── schema.sql
│   └── migrations/
├── public/
│   ├── index.php
│   ├── .htaccess
│   └── assets/
│       ├── css/app.css
│       └── js/app.js
├── scripts/
│   └── init-db.php
├── storage/
│   ├── database/
│   ├── documents/
│   ├── reports/
│   ├── exports/
│   ├── logs/
│   └── backups/
├── cron/
│   └── README.md
├── tests/
│   └── README.md
├── docs/
├── .gitignore
├── README.md
└── composer.json
```

## Başlangıç ilkeleri
- Web server document root yalnızca `public/` olmalıdır.
- `storage/`, `config/` ve `app/` doğrudan web'den erişilemez.
- Controller iş mantığı taşımaz; servisleri çağırır.
- SQL erişimi yalnızca PDO prepared statements ile yapılır.
- HTML çıktısı escape edilir.
- Tüm yazma işlemleri CSRF kontrolünden geçer.
- Her kayıt için sunucu tarafında yetki kontrolü yapılır.
