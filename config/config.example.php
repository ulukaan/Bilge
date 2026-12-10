<?php
declare(strict_types=1);

return [
    'app' => [
        'name' => 'Bilge',
        'env' => 'development',
        'debug' => false,
        'timezone' => 'Europe/Istanbul',
        'base_url' => 'http://127.0.0.1:8080',
    ],
    'database' => [
        'driver' => 'sqlite',
        'path' => dirname(__DIR__) . '/storage/database/bilge.sqlite',
    ],
    'security' => [
        'session_name' => 'bilge_session',
        'session_idle_timeout' => 1800,
        'https_only' => false, // Üretimde true olmalı.
    ],
];
