<?php

//konfigurasi server database
$host = '127.0.0.1';
$port = 3307; // Laragon MySQL listen di 3307 (bukan 3306)
$user = 'root';
$pass = '';
$debe = 'cbt';


$koneksi = mysqli_connect($host, $user, $pass, "", $port);
if ($koneksi) {
	$pilihdb = mysqli_select_db($koneksi, $debe);
	if ($pilihdb) {
		$query = mysqli_query($koneksi, "SELECT * FROM setting WHERE id_setting='1'");
		if ($query) {
			$setting = mysqli_fetch_array($query);
			mysqli_set_charset($koneksi, 'utf8');
			$sess = mysqli_fetch_array(mysqli_query($koneksi, "SELECT * FROM session WHERE id='1'"));
			date_default_timezone_set($setting['waktu']);
		}
	}
}
