# Cron / zamanlanmış işler

Otomatik takip modülü henüz adaptör iskeleti aşamasındadır. Canlıya geçince:
- Yalnızca `automation_allowed=1` olan kaynaklar çalıştırılır.
- Kaynak şartları ve istek hız sınırları uygulanır.
- Her içerik `monitoring_items` tablosuna `pending` olarak eklenir.
- Otomatik içerik doğrudan doğrulanmış bulguya dönüşmez.
- Her görev çalışması loglanır.
- Hata halinde tekrar deneme ve backoff uygulanır.

Örnek cron planı (uygulama tamamlandıktan sonra uyarlanacak):
`*/30 * * * * php /path/to/project/bin/monitor.php`
