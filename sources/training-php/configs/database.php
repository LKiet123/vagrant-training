<?php
// Load environment variables from .env file
function loadEnv($path = null) {
    if ($path === null) {
        $path = __DIR__ . '/../.env';
    }

    if (!file_exists($path)) {
        return;
    }

    $lines = file($path, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
    foreach ($lines as $line) {
        $line = trim($line);
        if (empty($line) || strpos($line, '#') === 0) {
            continue;
        }

        if (strpos($line, '=') !== false) {
            list($key, $value) = explode('=', $line, 2);
            $key = trim($key);
            $value = trim($value);
            putenv("$key=$value");
            $_ENV[$key] = $value;
        }
    }
}

loadEnv();

define('DB_HOST', getenv('DB_HOST') ?: 'web-mysql');
define('DB_USER', getenv('DB_USERNAME') ?: 'user');
define('DB_PASSWORD', getenv('DB_PASSWORD') ?: 'pass');
define('DB_PORT', getenv('DB_PORT') ?: 3306);
define('DB_NAME', getenv('DB_DATABASE') ?: 'database');
