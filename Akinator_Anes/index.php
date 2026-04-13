<?php
declare(strict_types=1);

require __DIR__ . '/config.php';
require __DIR__ . '/functions.php';


$navigationData = navData(); 

require __DIR__ . '/views/index.phtml';