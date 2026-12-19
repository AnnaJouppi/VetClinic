<?php
require_once __DIR__ . '/bootstrap.php';
$c = config();
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    csrf();
    $password = $_POST['password'] ?? '';
    if (is_string($password) && strlen($password) <= 1024 && password_verify($password, $c['login_hash'])) {
        session_regenerate_id(true);
        $_SESSION['authenticated'] = true;
        $_SESSION['csrf'] = bin2hex(random_bytes(32));
        header('Location: index.php');
        exit;
    }
    sleep(1);
    $error = 'Invalid password.';
}
?>
<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Vet Clinic Intra – Sign in</title><link rel="stylesheet" href="css/style.css"></head>
<body><div id="header"><div id="header-title">Vet Clinic Intra</div></div>
<main class="login-panel">
<h2>Sign in to the local demo</h2>
<p><?= e($error) ?></p>
<form method="post"><?= csrf_field() ?>
<label for="password">Demo password</label>
<input id="password" name="password" type="password" required autocomplete="current-password">
<button type="submit">Sign in</button>
</form>
</main></body></html>
