<?php
declare(strict_types=1);

$config = require dirname(__DIR__) . '/config/config.php';
date_default_timezone_set($config['app']['timezone'] ?? 'Europe/Istanbul');

require dirname(__DIR__) . '/app/Core/Auth.php';
require dirname(__DIR__) . '/app/Core/Database.php';
require dirname(__DIR__) . '/app/Controllers/DashboardController.php';

\App\Core\Auth::startSession($config);

// Basit başlangıç router'ı. Gerçek modüllerde her route için Auth + RBAC middleware zorunludur.
$path = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH) ?: '/';
$method = $_SERVER['REQUEST_METHOD'] ?? 'GET';

if ($method === 'GET' && $path === '/') {
    (new \App\Controllers\DashboardController())->index();
    exit;
}

http_response_code(404);
echo 'Not found';
