<?php
require_once __DIR__ . '/bootstrap.php';
write_request();
$id = id_field('owner-id');
$firstName = input($_POST, 'update-owner-fname', 45);
$lastName = input($_POST, 'update-owner-lname', 100);
$email = email_field('update-owner-email');
$phone = phone_field('update-owner-phone');
$stmt = query('UPDATE owner SET first_name = ?, last_name = ?, email = ?, phone = ? WHERE id_owner = ?',
    [$firstName, $lastName, $email, $phone, $id]);
if ($stmt->affected_rows === 0) {
    if (!records('SELECT id_owner FROM owner WHERE id_owner = ?', [$id])->fetch_assoc()) fail(404, 'Owner not found.');
    echo 'No changes were needed.';
} else {
    echo 'Owner information updated successfully!';
}
