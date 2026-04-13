<?php
declare(strict_types=1);


require __DIR__ . '/config.php';
require __DIR__ . '/functions.php';

requireLogin();

$navigationData = navData();


$resultId = (int)($_GET['id'] ?? 0);


$characterFound = $resultId > 0 ? getGameResult($pdo, $resultId) : null;


if (!$characterFound) {
    header('Location: quiz.php?reset=1');
    exit;
}


$currentUserId = (int)$_SESSION['user']['id'];
$foundCharacterId = (int)$characterFound['id'];

saveGame($pdo, $currentUserId, $foundCharacterId);


require __DIR__ . '/views/result.phtml';