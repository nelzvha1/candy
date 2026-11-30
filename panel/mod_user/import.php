<?php
$pesan = null;      // ['success'|'danger', 'teks html']

if (isset($_POST['submit'])) :
    $errUpload = isset($_FILES['file']['error']) ? (int) $_FILES['file']['error'] : UPLOAD_ERR_NO_FILE;
    $file = isset($_FILES['file']['name']) ? $_FILES['file']['name'] : '';
    $temp = isset($_FILES['file']['tmp_name']) ? $_FILES['file']['tmp_name'] : '';

    if ($errUpload == UPLOAD_ERR_INI_SIZE or $errUpload == UPLOAD_ERR_FORM_SIZE) {
        $pesan = ['danger', 'File terlalu besar. Batas upload server: <strong>' . ini_get('upload_max_filesize') . '</strong>.'];
    } elseif ($errUpload == UPLOAD_ERR_NO_FILE) {
        $pesan = ['danger', 'Belum ada file yang dipilih.'];
    } elseif ($errUpload != UPLOAD_ERR_OK) {
        $pesan = ['danger', 'Upload gagal (kode error: ' . $errUpload . ').'];
    } else {
        $ext = explode('.', $file);
        $ext = strtolower(end($ext));
        if ($ext <> 'xls') {
            $pesan = ['danger', 'Format file tidak sesuai (<strong>.' . $ext . '</strong>). Gunakan Ms. Excel 97-2003 Workbook (<strong>.xls</strong>).'];
        } else {
            $data = new Spreadsheet_Excel_Reader($temp);
            $hasildata = $data->rowcount($sheet_index = 0);
            $sukses = $gagal = $duplikat = $total = $dihapus = 0;
            $batal = false;

            if (!empty($_POST['kosongkan'])) {
                $before = (int) mysqli_fetch_row(mysqli_query($koneksi, "SELECT COUNT(*) FROM pengawas WHERE level='pengawas'"))[0];
                if (mysqli_query($koneksi, "DELETE FROM pengawas WHERE level='pengawas'")) {
                    $dihapus = $before;
                } else {
                    $batal = true;
                }
            }

            if ($batal) {
                $pesan = ['danger', 'Gagal mengosongkan data pengawas lama, import dibatalkan.'];
            } else {
                for ($i = 2; $i <= $hasildata; $i++) :
                    $nip = trim($data->val($i, 2));
                    $nama = trim($data->val($i, 3));
                    $username = trim($data->val($i, 4));
                    $password = trim($data->val($i, 5));
                    $ruang = trim($data->val($i, 6));

                    // baris kosong sisa padding XLS bukan kegagalan
                    if ($nama == '' and $username == '') continue;

                    $username = str_replace("'", "", $username);
                    if ($nip == '') $nip = '-';

                    if ($nama == '' or $username == '') {
                        $gagal++;
                        $total++;
                        continue;
                    }

                    if ($password == '') $password = $username;

                    $cek = mysqli_num_rows(mysqli_query($koneksi, "SELECT id_pengawas FROM pengawas WHERE username='" . mysqli_real_escape_string($koneksi, $username) . "'"));
                    if ($cek > 0) {
                        $duplikat++;
                        $total++;
                        continue;
                    }

                    $hash = password_hash($password, PASSWORD_DEFAULT);
                    $exec = mysqli_query($koneksi, "INSERT INTO pengawas (nip,nama,username,password,level,ruang) VALUES ('" . mysqli_real_escape_string($koneksi, $nip) . "','" . mysqli_real_escape_string($koneksi, $nama) . "','" . mysqli_real_escape_string($koneksi, $username) . "','$hash','pengawas','" . mysqli_real_escape_string($koneksi, $ruang) . "')");
                    $exec ? $sukses++ : $gagal++;
                    $total++;
                endfor;

                $rinci = ['<strong>' . $sukses . '</strong> akun berhasil diimport'];
                if ($gagal > 0)    $rinci[] = '<strong>' . $gagal . '</strong> gagal (nama/username kosong)';
                if ($duplikat > 0) $rinci[] = '<strong>' . $duplikat . '</strong> dilewati, username sudah dipakai';
                if ($dihapus > 0)  $rinci[] = '<strong>' . $dihapus . '</strong> akun lama dihapus lebih dulu';
                $rinci[] = 'total <strong>' . $total . '</strong> baris diproses';

                if ($sukses > 0) {
                    $tipe = 'success';
                } elseif ($duplikat > 0 and $gagal == 0) {
                    $tipe = 'warning';   // tidak ada yang masuk, tapi bukan error
                } else {
                    $tipe = 'danger';
                }

                $pesan = [$tipe, implode(' &middot; ', $rinci)];
            }
        }
    }
endif;
?>
<div class='row'>
    <div class='col-md-3'></div>
    <div class='col-md-6'>
        <?php if ($pesan) : ?>
            <div class='alert alert-<?= $pesan[0] ?> alert-dismissable'>
                <button type='button' class='close' data-dismiss='alert' aria-hidden='true'>&times;</button>
                <h4 style='margin:0 0 6px'><i class='fa <?= $pesan[0] == 'success' ? 'fa-check-circle' : ($pesan[0] == 'warning' ? 'fa-info-circle' : 'fa-exclamation-triangle') ?>'></i> <?= $pesan[0] == 'success' ? 'Import selesai' : ($pesan[0] == 'warning' ? 'Tidak ada data baru' : 'Import gagal') ?></h4>
                <?= $pesan[1] ?>
                <?php if ($pesan[0] != 'danger') : ?>
                    <br /><a href='?pg=user' class='btn btn-sm btn-default' style='margin-top:8px'><i class='fa fa-list'></i> Lihat Data Pengawas</a>
                <?php endif; ?>
            </div>
        <?php endif; ?>
        <form action='' method='post' enctype='multipart/form-data'>
            <div class='box box-solid'>
                <div class='box-header with-border'>
                    <h3 class='box-title'>Import Pengawas</h3>
                    <div class='box-tools pull-right '>
                        <button type='submit' name='submit' class='btn btn-sm btn-flat btn-success'><i class='fa fa-check'></i> Import</button>
                        <a href='?pg=user' class='btn btn-sm btn-default' title='Batal'><i class='fa fa-times'></i></a>
                    </div>
                </div><!-- /.box-header -->
                <div class='box-body'>
                    <div class='form-group'>
                        <label>Pilih File</label>
                        <input type='file' name='file' class='form-control' accept='.xls' required='true' />
                    </div>
                    <div class='checkbox'>
                        <label>
                            <input type='checkbox' name='kosongkan' value='1' />
                            Hapus dulu semua akun pengawas yang ada sebelum import
                        </label>
                    </div>
                    <p>Sebelum meng-import pastikan file yang akan anda import sudah dalam bentuk Ms. Excel 97-2003 Workbook (.xls) dan format penulisan harus sesuai dengan yang telah ditentukan.</p>
                    <ul>
                        <li>Username yang sudah dipakai akan <strong>dilewati</strong>, tidak menimpa akun lama.</li>
                        <li>Password kosong akan diisi sama dengan username.</li>
                        <li>Kolom Ruang boleh dikosongkan.</li>
                    </ul>
                </div><!-- /.box-body -->
                <div class='box-footer'>
                    <a href='template/importdatapengawas.xls'><i class='fa fa-file-excel-o'></i> Download Format</a>
                </div>
            </div><!-- /.box -->
        </form>
    </div>
</div>
