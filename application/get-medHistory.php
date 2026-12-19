<?php
require_once __DIR__ . '/bootstrap.php';
require_login();

$medHistoryData = search("medHistoryData");

$medHistoryQuery = "select name, medical_history.allergies, diagnosis.diagnosis_name, diagnosis.date as diagnosis_date, laboratory_tests.test_name, laboratory_tests.date as lab_test_date,
vaccinations.vaccination_name, vaccinations.date as vaccination_date, surgeries.surgery_name, surgeries.date as surgery_date, surgeries.notes
from pet
inner join medical_history on pet.id_medical_history = medical_history.id_medical_history
left join diagnosis on medical_history.id_medical_history = diagnosis.id_medical_history
left join laboratory_tests on medical_history.id_medical_history = laboratory_tests.id_medical_history
left join vaccinations on medical_history.id_medical_history = vaccinations.id_medical_history
left join surgeries on medical_history.id_medical_history = surgeries.id_medical_history
where pet.name like ?";

$medHistoryResult = records($medHistoryQuery, [$medHistoryData]);

echo "<div>";
    echo "<table class='history-table'>";
    echo "<tr>";
        echo "<th>Animal name</th>";
        echo "<th>Allergies</th>";
        echo "<th>Diagnosis Name</th>";
        echo "<th>Diagnosis Date</th>";
        echo "<th>Lab Test Name</th>";
        echo "<th>Lab Test Date</th>";
        echo "<th>Vaccination Name</th>";
        echo "<th>Vaccination Date</th>";
        echo "<th>Surgery Name</th>";
        echo "<th>Surgery Date</th>";
        echo "<th>Surgery Notes</th>";
    echo "</tr>";

while ($row = mysqli_fetch_assoc($medHistoryResult)) {
    
    echo "<tr>";
        echo "<td>".e($row["name"])."</td>";
        echo "<td>".e($row["allergies"])."</td>";
        echo "<td>".e($row["diagnosis_name"])."</td>";
        echo "<td>".e($row["diagnosis_date"])."</td>";
        echo "<td>".e($row["test_name"])."</td>";
        echo "<td>".e($row["lab_test_date"])."</td>";
        echo "<td>".e($row["vaccination_name"])."</td>";
        echo "<td>".e($row["vaccination_date"])."</td>";
        echo "<td>".e($row["surgery_name"])."</td>";
        echo "<td>".e($row["surgery_date"])."</td>";
        echo "<td>".e($row["notes"])."</td>";
    echo "</tr>";
    
}
echo "</table>";
echo "</div>";
