<?php
require_once __DIR__ . '/bootstrap.php';
require_login();

$history = search("historyList");

$historyquery = "select name from pet where name like ? order by name";

$result = records($historyquery, [$history]);

while($row = mysqli_fetch_assoc($result)) {
    echo "<option value='".e($row['name'])."'></option>";
}

