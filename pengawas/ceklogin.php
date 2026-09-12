<?php
require("../config/config.default.php");
require("../config/config.function.php");
require("../config/config.candy.php");

$username = mysqli_escape_string($koneksi, $_POST['username']);
$password = mysqli_escape_string($koneksi, $_POST['password']);
$ruang = mysqli_escape_string($koneksi, $_POST['ruang']);
$query = mysqli_query($koneksi, "SELECT * FROM pengawas WHERE username='$username'");
$cek = mysqli_num_rows($query);
$user = mysqli_fetch_array($query);
if ($cek <> 0) {
    if ($user['level'] == 'pengawas') {
        if (!password_verify($password, $user['password'])) {
            echo "nopass";
        } else {
            $_SESSION['id_pengawas'] = $user['id_pengawas'];
            $_SESSION['level'] = 'pengawas';
            $_SESSION['ruang'] = $ruang;
            echo "ok";
        }
    } else {
        echo "noaccess";
    }
} elseif ($cek == 0) {
    echo "td";
}
