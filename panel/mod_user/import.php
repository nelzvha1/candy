<?php
if (isset($_POST['submit'])) :
    $file = $_FILES['file']['name'];
    $temp = $_FILES['file']['tmp_name'];
    $ext = explode('.', $file);
    $ext = strtolower(end($ext));
    if ($ext <> 'xls') {
        $info = info('Gunakan file Ms. Excel 93-2007 Workbook (.xls)', 'NO');
    } else {
        $data = new Spreadsheet_Excel_Reader($temp);
        $hasildata = $data->rowcount($sheet_index = 0);
        $sukses = $gagal = $duplikat = 0;
        $total = 0;

        if (!empty($_POST['kosongkan'])) {
            mysqli_query($koneksi, "DELETE FROM pengawas WHERE level='pengawas'");
        }

        for ($i = 2; $i <= $hasildata; $i++) :
            $nip = trim($data->val($i, 2));
            $nama = trim($data->val($i, 3));
            $username = trim($data->val($i, 4));
            $password = trim($data->val($i, 5));
            $ruang = trim($data->val($i, 6));

            // baris kosong di akhir sheet bukan kegagalan
            if ($nama == '' and $username == '') {
                continue;
            }

            $username = str_replace("'", "", $username);
            if ($nip == '') {
                $nip = '-';
            }

            if ($nama == '' or $username == '') {
                $gagal++;
                $total++;
                continue;
            }

            // password kosong -> pakai default agar akun tetap bisa login
            if ($password == '') {
                $password = $username;
            }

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

        $pesan = "Berhasil: $sukses | Gagal: $gagal";
        if ($duplikat > 0) {
            $pesan .= " | Dilewati (username sudah ada): $duplikat";
        }
        $pesan .= " | Total baris diproses: $total";
        $info = info($pesan, ($gagal == 0) ? 'OK' : 'NO');
    }
endif;
?>
<div class='row'>
    <div class='col-md-3'></div>
    <div class='col-md-6'>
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
                    <?= $info ?>
                    <div class='form-group'>
                        <label>Pilih File</label>
                        <input type='file' name='file' class='form-control' required='true' />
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
