<?php
declare(strict_types=1);

session_start();

$DB_HOST = 'db.3wa.io';
$DB_NAME = 'anesbensassi_sprint_akinator';
$DB_USER = 'anesbensassi';
$DB_PASS = '908b27f3b5803cd952aa921de18602de';

$dsn = "mysql:host={$DB_HOST};dbname={$DB_NAME};charset=utf8mb4";

$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
];

try {
    $pdo = new PDO($dsn, $DB_USER, $DB_PASS, $options);
} catch (PDOException $e) {
    exit('Erreur DB : ' . $e->getMessage());
}
