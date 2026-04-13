<?php
declare(strict_types=1);


require __DIR__ . '/config.php';
require __DIR__ . '/functions.php';

// 
requireLogin(); 

$navigationData = navData();
$errorMessage = null;

// 2. Relancer al partie
if (isset($_GET['reset'])) {
    unset($_SESSION['qid']);
    header('Location: quiz.php');
    exit;
}

// 3. Traitement de la réponse envoyée par l'utilisateur
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $answerId = (int)($_POST['answer_id'] ?? 0);
    
    // On récupère les détails de la réponse choisie via PDO
    $answerDetails = getAnswer($pdo, $answerId);

    // Vérification : la réponse existe et appartient bien à la question en cours
    if ($answerDetails && (int)$answerDetails['question_id'] === (int)($_SESSION['qid'] ?? 0)) {
        
        // Cas : Le chemin mène à un personnage final
        if (!empty($answerDetails['result_id'])) {
            unset($_SESSION['qid']); 
            header('Location: result.php?id=' . (int)$answerDetails['result_id']);
            exit;
        }

        // Cas : Le chemin mène à une question suivante
        if (!empty($answerDetails['next_question_id'])) {
            $_SESSION['qid'] = (int)$answerDetails['next_question_id'];
            header('Location: quiz.php');
            exit;
        }

        $errorMessage = "Erreur : Ce chemin est vide en base de données.";
    } else {
        $errorMessage = "Action invalide ou session de jeu expirée.";
    }
}

// 4. Préparation des données pour l'affichage (Vue)

// Si aucune partie n'est lancée, on récupère la question numéro 1
if (!isset($_SESSION['qid'])) {
    $startQuestion = getStartQuestion($pdo);
    if (!$startQuestion) {
        die("Erreur : Aucune question de départ (is_start=1) n'existe.");
    }
    $_SESSION['qid'] = (int)$startQuestion['id'];
}

// On récupère les objets complets pour la question et les réponses possibles
$currentQuestionId = (int)$_SESSION['qid'];
$currentQuestion = getQuestion($pdo, $currentQuestionId);
$availableAnswers = getAnswers($pdo, $currentQuestionId);

// Sécurité : Si la question n'existe pas en BDD, on reset par sécurité
if (!$currentQuestion) {
    unset($_SESSION['qid']);
    header('Location: quiz.php');
    exit;
}

// 5. Inclusion du fichier de vue pour l'affichage HTML
require __DIR__ . '/views/quiz.phtml';