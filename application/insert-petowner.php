<?php
require_once __DIR__ . '/bootstrap.php';
write_request();
$ownerFname = input($_POST, 'owner-fname', 45);
$ownerLname = input($_POST, 'owner-lname', 100);
$ownerEmail = email_field('owner-email');
$ownerPhone = phone_field('owner-phone');
$petName = input($_POST, 'pet-name', 100);
$petBirthDate = input($_POST, 'birth-date', 10);
$date = DateTimeImmutable::createFromFormat('!Y-m-d', $petBirthDate);
if (!$date || $date->format('Y-m-d') !== $petBirthDate || $date > new DateTimeImmutable('today')
    || $date->format('Y') < '1000') fail(400, 'Enter a valid birth date.');
$petSpecies = input($_POST, 'species', 50);
$petBreed = input($_POST, 'breed', 50, false);
$petNotes = input($_POST, 'notes', 5000, false);
$petVetSelect = id_field('vet-select');
if (!records('SELECT id_vet FROM vet WHERE id_vet = ?', [$petVetSelect])->fetch_assoc()) {
    fail(400, 'Select an existing veterinarian.');
}
$con = db();
$con->begin_transaction();
try {
    query('INSERT INTO owner (first_name, last_name, email, phone) VALUES (?, ?, ?, ?)',
        [$ownerFname, $ownerLname, $ownerEmail, $ownerPhone]);
    $ownerId = $con->insert_id;
    query('INSERT INTO pet (name, birth_date, species, breed, notes, id_vet, id_owner) VALUES (?, ?, ?, ?, ?, ?, ?)',
        [$petName, $petBirthDate, $petSpecies, $petBreed, $petNotes, $petVetSelect, $ownerId]);
    $con->commit();
} catch (Throwable $e) {
    $con->rollback();
    throw $e;
}
echo 'Pet and owner information added successfully! Owner ID: ' . e($ownerId);
