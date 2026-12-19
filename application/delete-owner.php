<?php
require_once __DIR__ . '/bootstrap.php';
write_request();
$id = id_field('owner-id');
$stmt = query('DELETE FROM owner WHERE id_owner = ?', [$id]);
if ($stmt->affected_rows !== 1) fail(404, 'Owner not found.');
echo 'Owner information deleted successfully. Pet records were retained.';
