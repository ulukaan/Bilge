<?php
declare(strict_types=1);

$config = require dirname(__DIR__) . '/config/config.php';
$dbPath = $config['database']['path'];
$dir = dirname($dbPath);

if (!is_dir($dir) && !mkdir($dir, 0700, true) && !is_dir($dir)) {
    throw new RuntimeException('Cannot create database directory.');
}

$pdo = new PDO('sqlite:' . $dbPath, null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
$pdo->exec('PRAGMA foreign_keys = ON');
$sql = file_get_contents(dirname(__DIR__) . '/database/schema.sql');
if ($sql === false) {
    throw new RuntimeException('Cannot read schema.sql');
}
$pdo->exec($sql);
echo "Database initialized: {$dbPath}\n";
