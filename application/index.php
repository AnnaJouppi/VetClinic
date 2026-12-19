<?php
require_once __DIR__ . '/bootstrap.php';
if (($_SESSION['authenticated'] ?? false) !== true) {
    header('Location: login.php');
    exit;
}
$owners = records('SELECT id_owner, first_name, last_name FROM owner ORDER BY last_name, first_name, id_owner')->fetch_all(MYSQLI_ASSOC);
$vets = records('SELECT id_vet, first_name, last_name FROM vet ORDER BY id_vet')->fetch_all(MYSQLI_ASSOC);
function owner_options(array $owners): void {
    foreach ($owners as $owner) {
        echo '<option value="' . e($owner['id_owner']) . '">' . e($owner['first_name'] . ' ' . $owner['last_name']) . ' (#' . e($owner['id_owner']) . ')</option>';
    }
}
?>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Vet Clinic Intra</title>
    <link rel="stylesheet" href="css/style.css" />
    <script src="app.js" defer></script>
  </head>
  <body>
    <div id="header">
      <div id="header-title">Vet Clinic Intra</div>
      <form method="post" action="logout.php" class="logout-form"><?= csrf_field() ?><button type="submit">Sign out</button></form>
    </div>
    <div id="div-search-form">
      <form id="search-form">
        <!-- Staff search -->
        <div class="section">
          <h3>Staff Search</h3>
          <h4>
            Search by entering a vet or vet technician's first or last name
          </h4>
          <input id="staff-search" list="listStaff" type="text" />
          <datalist id="listStaff"></datalist>
          <input id="get-staff" type="button" value="Search" />
          <!-- Pet and owner search -->
          <h3>Pet and Owner Search</h3>
          <h4>
            Search by entering a pet's name, or the owner's first or last name
          </h4>
          <input id="petOwner-search" list="listPetOwner" type="text" />
          <datalist id="listPetOwner"></datalist>
          <input id="get-petOwner" type="button" value="Search" />
        </div>
        <div class="section">
          <!-- Medical History search -->
          <h3>Pet's Medical History Search</h3>
          <h4>Search by entering a pet's name</h4>
          <input id="medHistory-search" list="listMedHistory" type="text" />
          <datalist id="listMedHistory"></datalist>
          <input id="get-medHistory" type="button" value="Search" />
          <!-- Appointment History search -->
          <h3>Pet's Appointment History Search</h3>
          <h4>Search by entering a pet's name</h4>
          <input id="appHistory-search" list="listAppHistory" type="text" />
          <datalist id="listAppHistory"></datalist>
          <input id="get-appHistory" type="button" value="Search" />
        </div>
      </form>
      <form id="delete-owner-form" action="delete-owner.php" method="post">
        <!-- Delete an owner -->
        <div class="section">
          <h3>Delete an owner</h3>
          <h4>Select the exact owner:</h4>
          <label for="delete-owner-id">Owner:</label>
          <select id="delete-owner-id" name="owner-id" required><option value="">Select owner</option><?php owner_options($owners); ?></select>
          <?= csrf_field() ?>
          <input id="delete-owner" type="submit" value="Delete"/>
        </div>
      </form>
    </div>
    <div id="container">
    <div id="div-ownerpet-form">
      <form id="ownerpet-form" action="insert-petowner.php" method="post">
          <?= csrf_field() ?>
          <!-- Inserting a new pet and owner -->
          <h3>Add a new pet and owner</h3>
          <h4>Owner information:</h4>
          <label for="owner-fname">Owner First Name:</label>
          <input type="text" name="owner-fname" id="owner-fname" required maxlength="45">
          <label for="owner-lname">Owner Last Name:</label>
          <input type="text" name="owner-lname" id="owner-lname" required maxlength="100">
          <label for="owner-email">Email:</label>
          <input type="email" name="owner-email" id="owner-email" maxlength="45">
          <label for="owner-phone">Phone Number:</label>
          <input type="tel" name="owner-phone" pattern="[0-9]{3}-[0-9]{4}" id="owner-phone">
          <h4>Animal information:</h4>
          <label for="pet-name">Animal name:</label>
          <input id="pet-name" required maxlength="100" type="text" name="pet-name">
          <label for="birth-date">Birth Date:</label>
          <input type="date" name="birth-date" id="birth-date" required>
          <label for="species">Species:</label>
          <input type="text" name="species" id="species" required maxlength="50">
          <label for="breed">Breed:</label>
          <input type="text" name="breed" id="breed" maxlength="50">
          <label for="notes">Additional notes:</label>
          <textarea name="notes" id="notes" maxlength="5000"></textarea>
          <label for="vet-select">Select Vet:</label>
          <select id="vet-select" name="vet-select" required>
            <option value="">Select vet</option>
            <?php foreach ($vets as $vet): ?>
              <option value="<?= e($vet['id_vet']) ?>"><?= e($vet['first_name'] . ' ' . $vet['last_name']) ?></option>
            <?php endforeach; ?>
          </select>
          <input id="insert-petowner" type="submit" value="Confirm">
        </form>
        </div>
      <!-- Updating owner data -->
          <div id="div-update-ownerpet-form">
            <form id="update-ownerpet-form" action="update-petowner.php" method="post">
                <h3>Edit Owner information</h3>
                <h4>Select the exact owner:</h4>
                <label for="update-owner-id">Owner:</label>
                <select id="update-owner-id" name="owner-id" required><option value="">Select owner</option><?php owner_options($owners); ?></select>
                <?= csrf_field() ?>
                <label for="update-owner-fname">New Owner First Name:</label>
                <input id="update-owner-fname" required maxlength="45" type="text" name="update-owner-fname">
                <label for="update-owner-lname">New Owner Last Name:</label>
                <input id="update-owner-lname" required maxlength="100" type="text" name="update-owner-lname">
                <label for="update-owner-email">New Email:</label>
                <input id="update-owner-email" maxlength="45" type="email" name="update-owner-email">
                <label for="update-owner-phone">New Phone Number:</label>
                <input id="update-owner-phone" type="tel" pattern="[0-9]{3}-[0-9]{4}" name="update-owner-phone">
                <small>Phone number in format: 123-4567</small>
                <input id="update-petowner" type="submit" value="Update">
     </form>
    </div>
    <div id="result-area" role="status" aria-live="polite"></div>
    </div>
  </body>
</html>
