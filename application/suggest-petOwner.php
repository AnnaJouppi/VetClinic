<?php
require_once __DIR__ . '/bootstrap.php';
require_login();

$petOwner = search("petOwnerList");

$petOwnerquery = "select first_name, last_name, email, phone, pet.name
from owner
inner join pet on pet.id_owner = owner.id_owner
where first_name like ? or last_name like ? or pet.name like ? or concat(first_name, ' ', last_name) like ?";

$result = records($petOwnerquery, [$petOwner, $petOwner, $petOwner, $petOwner]);

while($row = mysqli_fetch_assoc($result)) {
    echo "<option value='".e($row['first_name'])." ".e($row['last_name'])."'></option>";
}

