<?php

// Credentials come from the environment when set (server deployments pass them
// via fastcgi_param); otherwise fall back to local XAMPP defaults.
$db_server = getenv('DB_HOST') ?: "localhost";
$db_user = getenv('DB_USER') ?: "root";
$db_password = getenv('DB_PASS') !== false ? getenv('DB_PASS') : "";
$db_name = getenv('DB_NAME') ?: "student_discipline_db_new";




try {
    $db = mysqli_connect($db_server, $db_user, $db_password, $db_name);

} catch (Exception) {
    echo "Connection Failed - Exception Occured <br>";
}

if (!$db) {
    echo "Db-Connection Failed !!";
}
?>
