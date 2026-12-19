<?php
require_once __DIR__ . '/bootstrap.php';
require_login();

$appHistoryData = search("appHistoryData");

$appHistoryQuery = "select name, appointment_history.date as date, appointment_history.purpose as purpose, appointment_history.notes as notes, vet.first_name as vet_first_name, vet.last_name as vet_last_name
from pet
join appointment_history on pet.id_appointment_history = appointment_history.id_appointment_history
join vet on appointment_history.id_vet = vet.id_vet
where name like ? ;";

$appHistoryResult = records($appHistoryQuery, [$appHistoryData]);

echo "<div>";
    echo "<table class='history-table'>";
    echo "<tr>";
        echo "<th>Animal name</th>";
        echo "<th>Date and time</th>";
        echo "<th>Purpose of Visit</th>";
        echo "<th>Additional Notes</th>";
        echo "<th>Vet First Name</th>";
        echo "<th>Vet Last Name</th>";
    echo "</tr>";

while ($row = mysqli_fetch_assoc($appHistoryResult)) {
    echo "<tr>";
        echo "<td>".e($row["name"])."</td>";
        echo "<td>".e($row["date"])."</td>";
        echo "<td>".e($row["purpose"])."</td>";
        echo "<td>".e($row["notes"])."</td>";
        echo "<td>".e($row["vet_first_name"])."</td>";
        echo "<td>".e($row["vet_last_name"])."</td>";
    echo "</tr>";
}
echo "</table>";
    echo "</div>";

