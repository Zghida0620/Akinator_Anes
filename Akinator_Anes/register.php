<?php
declare(strict_types=1);

require __DIR__ . '/config.php';
require __DIR__ . '/functions.php';

$navigationData = navData();
$errorMessages = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $userName = trim((string)($_POST['username'] ?? ''));
    $userEmail = trim((string)($_POST['email'] ?? ''));
    $plainPassword = (string)($_POST['password'] ?? '');

    if (strlen($userName) < 3) {
        $errorMessages[] = "Le pseudo doit contenir au moins 3 caractères.";
    }
    if (!filter_var($userEmail, FILTER_VALIDATE_EMAIL)) {
        $errorMessages[] = "L'adresse email n'est pas valide.";
    }
    if (!passwordStrong($plainPassword)) {
        $errorMessages[] = "Le mot de passe doit contenir 8 caractères, une majuscule, une minuscule et un chiffre.";
    }

    if (empty($errorMessages)) {
       
        $existingUser = getUserByEmail($pdo, $userEmail);
        
        if ($existingUser) {
            $errorMessages[] = "Cet email est déjà utilisé par un autre compte.";
        } else {
            $hashedPassword = password_hash($plainPassword, PASSWORD_DEFAULT);
            
            try {
                
                $newUserId = createUser($pdo, $userName, $userEmail, $hashedPassword);
                
             
                if (session_status() === PHP_SESSION_NONE) { session_start(); }
                $_SESSION['user'] = [
                    'id' => $newUserId, 
                    'username' => $userName, 
                    'email' => $userEmail
                ];
                
                header('Location: account.php');
                exit;
            } catch (PDOException $exception) {
                $errorMessages[] = "Une erreur technique est survenue lors de l'inscription.";
            }
        }
    }
}

require __DIR__ . '/views/register.phtml';