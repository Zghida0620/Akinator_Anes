<?php
declare(strict_types=1);


function e(string $valeur): string {
    return htmlspecialchars($valeur, ENT_QUOTES, 'UTF-8');
}


function isLoggedIn(): bool {
    return isset($_SESSION['user']['id']);
}


function requireLogin(): void {
    if (session_status() === PHP_SESSION_NONE) {
        session_start();
    }
    if (!isLoggedIn()) {
        header('Location: login.php');
        exit;
    }
}


function passwordStrong(string $motDePasse): bool {
    if (strlen($motDePasse) < 8) return false;
    if (!preg_match('/[a-z]/', $motDePasse)) return false;
    if (!preg_match('/[A-Z]/', $motDePasse)) return false;
    if (!preg_match('/\d/', $motDePasse)) return false;
    return true;
}


function navData(): array {
    return [
        'logged' => isLoggedIn(),
        'username' => isLoggedIn() ? (string)($_SESSION['user']['username'] ?? '') : '',
    ];
}


function getStartQuestion(PDO $pdo): ?array {
    $requete = $pdo->query("SELECT id, content FROM question WHERE is_start = 1 LIMIT 1");
    $ligne = $requete->fetch();
    return $ligne ?: null;
}


function getQuestion(PDO $pdo, int $questionId): ?array {
    $requete = $pdo->prepare("SELECT id, content FROM question WHERE id = ? LIMIT 1");
    $requete->execute([$questionId]);
    $ligne = $requete->fetch();
    return $ligne ?: null;
}

function getAnswers(PDO $pdo, int $questionId): array {
    $requete = $pdo->prepare("
        SELECT id, content, next_question_id, result_id
        FROM answer
        WHERE question_id = ?
        ORDER BY id ASC
    ");
    $requete->execute([$questionId]);
    return $requete->fetchAll();
}


function getAnswer(PDO $pdo, int $answerId): ?array {
    $requete = $pdo->prepare("
        SELECT id, content, question_id, next_question_id, result_id
        FROM answer
        WHERE id = ?
        LIMIT 1
    ");
    $requete->execute([$answerId]);
    $ligne = $requete->fetch();
    return $ligne ?: null;
}


function getGameResult(PDO $pdo, int $resultId): ?array {
    $requete = $pdo->prepare("SELECT id, name, description, image FROM result WHERE id = ? LIMIT 1");
    $requete->execute([$resultId]);
    $ligne = $requete->fetch();
    return $ligne ?: null;
}



function getUserByEmail(PDO $pdo, string $email): ?array {
    $requete = $pdo->prepare("SELECT id, username, email, password FROM user WHERE email = ? LIMIT 1");
    $requete->execute([$email]);
    $ligne = $requete->fetch();
    return $ligne ?: null;
}

function createUser(PDO $pdo, string $pseudo, string $email, string $motDePasseHache): int {
    $requete = $pdo->prepare("INSERT INTO user (username, email, password) VALUES (?, ?, ?)");
    $requete->execute([$pseudo, $email, $motDePasseHache]);
    return (int)$pdo->lastInsertId();
}

function updatePassword(PDO $pdo, int $utilisateurId, string $nouveauHash): void {
    $requete = $pdo->prepare("UPDATE user SET password = ? WHERE id = ?");
    $requete->execute([$nouveauHash, $utilisateurId]);
}

function deleteUser(PDO $pdo, int $utilisateurId): void {
    $requete = $pdo->prepare("DELETE FROM user WHERE id = ?");
    $requete->execute([$utilisateurId]);
}

function saveGame(PDO $pdo, int $utilisateurId, int $resultatId): void {
    $requete = $pdo->prepare("INSERT INTO game (`date`, user_id, result_id) VALUES (NOW(), ?, ?)");
    $requete->execute([$utilisateurId, $resultatId]);
}

function getHistory(PDO $pdo, int $utilisateurId): array {
    $requete = $pdo->prepare("
        SELECT g.date, r.name, r.image
        FROM game g
        JOIN result r ON r.id = g.result_id
        WHERE g.user_id = ?
        ORDER BY g.id DESC
        LIMIT 50
    ");
    $requete->execute([$utilisateurId]);
    return $requete->fetchAll();
}
