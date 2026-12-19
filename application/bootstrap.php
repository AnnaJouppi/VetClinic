<?php
declare(strict_types=1);
// This educational demo is only intended for direct loopback access.
ini_set('display_errors', '0');
ini_set('log_errors', '1');
header('Content-Type: text/html; charset=UTF-8');
header('Cache-Control: no-store');
header('X-Content-Type-Options: nosniff');
header('Referrer-Policy: no-referrer');
header("Content-Security-Policy: default-src 'self'; script-src 'self'; style-src 'self'; img-src 'self'; base-uri 'none'; form-action 'self'; frame-ancestors 'none'");
function fail(int $status, string $message): never {
    http_response_code($status);
    echo htmlspecialchars($message, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    exit;
}
set_exception_handler(function (Throwable $e): void {
    error_log('VetClinic error: ' . get_class($e) . ' (code ' . $e->getCode() . ')');
    fail(500, 'Something went wrong. Check the local PHP error log.');
});
if (!in_array($_SERVER['REMOTE_ADDR'] ?? '', ['127.0.0.1', '::1'], true)
    || !preg_match('/^(localhost|127\.0\.0\.1|\[::1\])(?::[0-9]{1,5})?$/iD', $_SERVER['HTTP_HOST'] ?? '')) {
    fail(403, 'Local access only.');
}
session_name('VetClinicSession');
session_start([
    'use_strict_mode' => 1,
    'cookie_httponly' => true,
    'cookie_samesite' => 'Strict',
    'cookie_secure' => (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off'),
]);
$_SESSION['csrf'] ??= bin2hex(random_bytes(32));
function e(mixed $value): string {
    return htmlspecialchars((string)($value ?? ''), ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
}
function config(): array {
    static $config = null;
    if ($config !== null) return $config;
    $root = realpath($_SERVER['DOCUMENT_ROOT'] ?? '');
    $path = getenv('VETCLINIC_CONFIG') ?: dirname((string)$root) . DIRECTORY_SEPARATOR . 'vetclinic-config.php';
    $real = realpath($path);
    if (!$root || !$real || !is_file($real) || !is_readable($real)) {
        fail(503, 'Local configuration missing. Follow README setup instructions.');
    }
    $normalize = static fn(string $p): string => str_replace('\\', '/', $p);
    $root = rtrim($normalize($root), '/') . '/';
    $normalized = $normalize($real);
    if (DIRECTORY_SEPARATOR === '\\') {
        $root = strtolower($root);
        $normalized = strtolower($normalized);
    }
    if (str_starts_with($normalized, $root)) fail(503, 'Configuration must be outside the web root.');
    $config = require $real;
    if (!is_array($config) || empty($config['db_user']) || strtolower($config['db_user']) === 'root'
        || empty($config['db_password']) || empty($config['login_hash'])
        || empty(password_get_info($config['login_hash'])['algo'])) {
        fail(503, 'Configure a restricted database user and a password hash.');
    }
    return $config;
}
function require_login(): void {
    if (($_SESSION['authenticated'] ?? false) !== true) fail(401, 'Please sign in first.');
}
function method(string $expected): void {
    if (($_SERVER['REQUEST_METHOD'] ?? '') !== $expected) {
        header('Allow: ' . $expected);
        fail(405, 'Method not allowed.');
    }
}
function csrf(): void {
    $provided = $_POST['csrf'] ?? '';
    if (!is_string($provided) || !hash_equals($_SESSION['csrf'], $provided)) fail(403, 'Invalid request token.');
}
function input(array $source, string $key, int $max, bool $required = true): ?string {
    $value = $source[$key] ?? '';
    if (!is_string($value) || !preg_match('//u', $value)) fail(400, 'Invalid input.');
    $value = trim($value);
    $length = function_exists('mb_strlen') ? mb_strlen($value, 'UTF-8') : strlen($value);
    if ($length > $max || ($required && $value === '')) fail(400, 'Invalid or missing field: ' . $key);
    return $value === '' ? null : $value;
}
function search(string $key): string {
    method('GET');
    return '%' . (input($_GET, $key, 100, false) ?? '') . '%';
}
function id_field(string $key): int {
    $id = filter_var($_POST[$key] ?? '', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
    if ($id === false) fail(400, 'Select a valid record.');
    return $id;
}
function email_field(string $key): ?string {
    $value = input($_POST, $key, 45, false);
    if ($value !== null && !filter_var($value, FILTER_VALIDATE_EMAIL)) fail(400, 'Invalid email.');
    return $value;
}
function phone_field(string $key): ?string {
    $value = input($_POST, $key, 8, false);
    if ($value !== null && !preg_match('/^[0-9]{3}-[0-9]{4}$/D', $value)) fail(400, 'Use phone format 123-4567.');
    return $value;
}
function db(): mysqli {
    static $db = null;
    if ($db !== null) return $db;
    $c = config();
    mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
    $db = new mysqli($c['db_host'], $c['db_user'], $c['db_password'], $c['db_name'], $c['db_port'] ?? 3306);
    $db->set_charset('utf8mb4');
    return $db;
}
function query(string $sql, array $params = []): mysqli_stmt {
    $stmt = db()->prepare($sql);
    $stmt->execute($params);
    return $stmt;
}
function records(string $sql, array $params = []): mysqli_result {
    return query($sql, $params)->get_result();
}
function write_request(): void {
    require_login();
    method('POST');
    csrf();
}
function csrf_field(): string {
    return '<input type="hidden" name="csrf" value="' . e($_SESSION['csrf']) . '">';
}
