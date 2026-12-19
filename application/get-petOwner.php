<?php
require_once __DIR__ . '/bootstrap.php';
require_login();

$petOwnerData = search("petOwnerData");

$petOwnerQuery = "select owner.id_owner, first_name, last_name, email, phone, pet.name, pet.birth_date as birth_date, pet.species as pet_species, pet.breed as pet_breed, pet.notes as notes
from owner
inner join pet on pet.id_owner = owner.id_owner
where first_name like ? or last_name like ? or pet.name like ? or concat(first_name, ' ', last_name) like ?";

$petOwnerResult = records($petOwnerQuery, [$petOwnerData, $petOwnerData, $petOwnerData, $petOwnerData]);

while ($row = mysqli_fetch_assoc($petOwnerResult)) {
    echo "<div class='item-card'>";
    echo "<div class='name'>Owner name: ".e($row["first_name"])." ".e($row["last_name"])."</div>";
    echo "<div>Owner ID: ".e($row["id_owner"])."</div>";
    echo "<div class='email'>Email: ".e($row["email"])."</div>";
    echo "<div class='phone'>Phone: ".e($row["phone"])."</div>";
    echo "<div class='pet'>Pet name: ".e($row["name"])."</div>";
    echo "<div class='pet'>Pet birth date: ".e($row["birth_date"])."</div>";
    echo "<div class='pet'>Pet species: ".e($row["pet_species"])."</div>";
    echo "<div class='pet'>Pet breed: ".e($row["pet_breed"])."</div>";
    echo "<div class='pet'>Pet notes: ".e($row["notes"])."</div>";
    echo "</div>";
}
