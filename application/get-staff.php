<?php
require_once __DIR__ . '/bootstrap.php';
require_login();

$staffData = search("staffData");

$staffQuery = "SELECT license, profession, first_name, last_name, phone, email, specializations, (SELECT GROUP_CONCAT(p.name ORDER BY p.name SEPARATOR ', ') FROM pet p WHERE p.id_vet = vet.id_vet) AS assigned_pet FROM vet
WHERE first_name LIKE ? OR last_name LIKE ? OR CONCAT(first_name, ' ', last_name) LIKE ?
UNION ALL
SELECT license, profession, first_name, last_name, phone, email, specializations, NULL FROM vet_tech WHERE first_name LIKE ? OR last_name LIKE ? OR CONCAT(first_name, ' ', last_name) LIKE ?";

$staffResult = records($staffQuery, [$staffData, $staffData, $staffData, $staffData, $staffData, $staffData]);

while ($row = mysqli_fetch_assoc($staffResult)) {
    echo "<div class='item-card'>";
    echo "<div class='name'>".e($row["first_name"])." ".e($row["last_name"]).", ".e($row["profession"])."</div>";
    echo "<div class='name'>License number: ".e($row["license"])."</div>";
    echo "<div class='phone'>Phone: ".e($row["phone"])."</div>";
    echo "<div class='email'>Email: ".e($row["email"])."</div>";
    echo "<div class='specializations'>Specializations: ".e($row["specializations"])."</div>";

    if ($row["profession"] === "Veterinarian") {
    echo "<div class='assigned-pet'>Assigned Pet(s): ".e($row["assigned_pet"])."</div>";
    }

    echo "</div>";
}

