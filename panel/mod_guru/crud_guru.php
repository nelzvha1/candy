<?php
require("../../config/config.default.php");
require("../../config/config.function.php");
require("../../config/functions.crud.php");
cek_session_admin();

header('Content-Type: application/json');

(isset($_GET['pg'])) ? $pg = $_GET['pg'] : $pg = '';
$admin = mysqli_fetch_array(mysqli_query($koneksi, "SELECT * FROM pengawas WHERE id_pengawas='$_SESSION[id_pengawas]'"));

// tabel yang menyimpan id guru
$referensi = [
    ['table' => 'mapel',  'column' => 'idguru',   'label' => 'Mata Pelajaran'],
    ['table' => 'materi', 'column' => 'id_guru',  'label' => 'Materi'],
    ['table' => 'tugas',  'column' => 'id_guru',  'label' => 'Tugas'],
    ['table' => 'ujian',  'column' => 'id_guru',  'label' => 'Jadwal Ujian'],
];

function guruIds($koneksi)
{
    $ids = [];
    $q = mysqli_query($koneksi, "SELECT id_pengawas FROM pengawas WHERE level='guru'");
    while ($r = mysqli_fetch_row($q)) {
        $ids[] = (int) $r[0];
    }
    return $ids;
}

if ($pg == 'cek_hapus_semua') {
    $ids = guruIds($koneksi);
    $ref = [];
    foreach ($referensi as $r) {
        if (!$ids) {
            $n = 0;
        } else {
            $in = implode(',', $ids);
            $n = (int) mysqli_fetch_row(mysqli_query($koneksi, "SELECT COUNT(*) FROM `$r[table]` WHERE `$r[column]` IN ($in)"))[0];
        }
        $ref[] = ['label' => $r['label'], 'jumlah' => $n];
    }
    echo json_encode([
        'status'     => 'ok',
        'jumlah'     => count($ids),
        'referensi'  => $ref,
        'punya_data' => array_sum(array_column($ref, 'jumlah')),
    ]);
    exit;
}

if ($pg == 'hapus_semua') {
    $password = isset($_POST['password']) ? $_POST['password'] : '';
    if ($password == '') {
        echo json_encode(['status' => 'error', 'message' => 'Password wajib diisi']);
        exit;
    }
    if (!password_verify($password, $admin['password'])) {
        echo json_encode(['status' => 'error', 'message' => 'Password salah']);
        exit;
    }

    $ids = guruIds($koneksi);
    if (!$ids) {
        echo json_encode(['status' => 'error', 'message' => 'Tidak ada akun guru untuk dihapus']);
        exit;
    }

    $in = implode(',', $ids);
    $q = mysqli_query($koneksi, "DELETE FROM pengawas WHERE level='guru' AND id_pengawas IN ($in)");
    if (!$q) {
        echo json_encode(['status' => 'error', 'message' => 'Gagal menghapus: ' . mysqli_error($koneksi)]);
        exit;
    }

    $hapus = mysqli_affected_rows($koneksi);
    $orphan = [];
    foreach ($referensi as $r) {
        $n = (int) mysqli_fetch_row(mysqli_query($koneksi, "SELECT COUNT(*) FROM `$r[table]` WHERE `$r[column]` IN ($in)"))[0];
        if ($n > 0) {
            $orphan[] = $r['label'] . ' (' . $n . ')';
        }
    }

    echo json_encode([
        'status'  => 'ok',
        'hapus'   => $hapus,
        'orphan'  => $orphan,
        'message' => $hapus . ' akun guru dihapus' . ($orphan ? '. Data terkait masih ada di: ' . implode(', ', $orphan) : ''),
    ]);
    exit;
}

echo json_encode(['status' => 'error', 'message' => 'Aksi tidak dikenal']);
