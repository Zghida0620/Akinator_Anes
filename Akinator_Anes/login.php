<?php
declare(strict_types=1);

require __DIR__ . '/config.php';
require __DIR__ . '/functions.php';

$navigationData = navData();
$errorMessages = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
 
    $userEmail = trim((string)($_POST['email'] ?? ''));
    $plainPassword = (string)($_POST['password'] ?? '');

  
    $userData = ($userEmail !== '') ? getUserByEmail($pdo, $userEmail) : null;

 
    if (!$userData || !password_verify($plainPassword, (string)$userData['password'])) {
        $errorMessages[] = "Email ou mot de passe incorrect.";
    } else {
      
        if (session_status() === PHP_SESSION_NONE) { session_start(); }
        
        $_SESSION['user'] = [
            'id' => (int)$userData['id'],
            'username' => (string)$userData['username'],
            'email' => (string)$userData['email'],
        ];

        header('Location: account.php');
        exit;
    }
}

require __DIR__ . '/views/login.phtml';