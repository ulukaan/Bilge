<?php
declare(strict_types=1);

namespace App\Controllers;

final class DashboardController
{
    public function index(): void
    {
        $title = 'Genel Bakış';
        require dirname(__DIR__) . '/Views/dashboard/index.php';
    }
}
