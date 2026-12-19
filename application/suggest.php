<?php
require_once __DIR__ . '/bootstrap.php';
require_login();

$staff = search("staffList");

$staffquery = "select first_name, last_name from vet where first_name like ? or last_name like ?
union
select first_name, last_name from vet_tech where first_name like ? or last_name like ? order by last_name";

$result = records($staffquery, [$staff, $staff, $staff, $staff]);

while($row = mysqli_fetch_assoc($result)) {
    echo "<option value='".e($row['first_name'])." ".e($row['last_name'])."'></option>";
}

