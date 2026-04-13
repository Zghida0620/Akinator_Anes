<?php
declare(strict_types=1);

require __DIR__ . '/config.php';
require __DIR__ . '/functions.php';


requireLogin();

$navigationData = navData();
$errorMessages = [];
$successMessage = null;

if (isset($_GET['logout'])) {
    session_destroy();
    header('Location: index.php');
    exit;
}


if (isset($_POST['action']) && $_POST['action'] === 'change_password') {
    $newPassword = (string)($_POST['new_password'] ?? '');

    if (!passwordStrong($newPassword)) {
        $errorMessages[] = "Le mot de passe doit contenir 8 caractères, une majuscule, une minuscule et un chiffre.";
    } else {
        $hashedPassword = password_hash($newPassword, PASSWORD_DEFAULT);

        updatePassword($pdo, (int)$_SESSION['user']['id'], $hashedPassword);
        $successMessage = "Votre mot de passe a été mis à jour avec succès.";
    }
}


if (isset($_POST['action']) && $_POST['action'] === 'delete_account') {
    $currentUserId = (int)$_SESSION['user']['id'];
    

    deleteUser($pdo, $currentUserId);
    

    session_destroy();
    header('Location: index.php');
    exit;
}


$userHistory = getHistory($pdo, (int)$_SESSION['user']['id']);

require __DIR__ . '/views/account.phtml';