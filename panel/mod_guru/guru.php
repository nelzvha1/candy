<?php
defined('APLIKASI') or exit('Anda tidak dizinkan mengakses langsung script ini!');
$guru_total = (int) mysqli_fetch_row(mysqli_query($koneksi, "SELECT COUNT(*) FROM pengawas WHERE level='guru'"))[0];
?>
<div class='row'>
    <div class='col-md-8'>
        <div class='box box-solid'>
            <div class='box-header with-border'>
                <h3 class='box-title'>Manajemen Guru</h3>
                <div class='box-tools pull-right '>
                    <a href='?pg=importguru' class='btn btn-sm btn-flat btn-success'><i class='fa fa-upload'></i> Import Guru</a>
                    <?php if ($guru_total > 0) : ?>
                        <button type='button' id='btnhapussemuaguru' class='btn btn-sm btn-flat bg-maroon'><i class='fa fa-trash'></i> Hapus Semua</button>
                    <?php endif; ?>
                </div>
            </div><!-- /.box-header -->
            <div class='box-body'>
                <div class='table-responsive'>
                    <table id='example1' class='table table-bordered table-striped'>
                        <thead>
                            <tr>
                                <th width='5px'>#</th>
                                <th>NIP</th>
                                <th>Nama</th>
                                <th>Username</th>

                                <th>Level</th>
                                <th>Walas</th>
                                <th width=60px></th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php $guruku = mysqli_query($koneksi, "SELECT * FROM pengawas where level='guru' ORDER BY nama ASC"); ?>
                            <?php while ($pengawas = mysqli_fetch_array($guruku)) : ?>
                                <?php $no++; ?>
                                <tr>
                                    <td><?= $no ?></td>
                                    <td><?= $pengawas['nip'] ?></td>
                                    <td><?= $pengawas['nama'] ?></td>
                                    <td><small class='label bg-purple'><?= $pengawas['username'] ?></small></td>

                                    <td><?= $pengawas['level'] ?></td>
                                    <td><?= $pengawas['jabatan'] ?></td>
                                    <td style="text-align:center">
                                        <div class=''>
                                            <a href="?pg=<?= $pg ?>&ac=edit&id=<?= $pengawas['id_pengawas'] ?>"> <button class='btn btn-flat btn-xs btn-warning'><i class='fa fa-edit'></i></button></a>
                                            <a href="?pg=<?= $pg ?>&ac=hapus&id=<?= $pengawas['id_pengawas'] ?>"> <button class='btn btn-flat btn-xs bg-maroon'><i class='fa fa-trash'></i></button></a>
                                        </div>
                                    </td>
                                </tr>
                            <?php endwhile ?>
                        </tbody>
                    </table>
                </div>
            </div><!-- /.box-body -->
        </div><!-- /.box -->
    </div>
    <div class='col-md-4'>
        <?php if ($ac == '') : ?>
            <?php
            if (isset($_POST['submit'])) {
                $nip = $_POST['nip'];
                $nama = $_POST['nama'];
                $nama = str_replace("'", "&#39;", $nama);
                $username = $_POST['username'];
                $pass1 = $_POST['pass1'];
                $pass2 = $_POST['pass2'];
                $walas = $_POST['walas'];
                $cekuser = mysqli_num_rows(mysqli_query($koneksi, "SELECT * FROM pengawas WHERE username='$username'"));
                if ($cekuser > 0) {
                    $info = info("Username $username sudah ada!", "NO");
                } else {
                    if ($pass1 <> $pass2) {
                        $info = info("Password tidak cocok!", "NO");
                    } else {
                        $password = password_hash($pass1, PASSWORD_DEFAULT);
                        $exec = mysqli_query($koneksi, "INSERT INTO pengawas (nip,nama,username,password,level,jabatan) VALUES ('$nip','$nama','$username','$password','guru','$walas')");
                        (!$exec) ? $info = info("Gagal menyimpan!", "NO") : jump("?pg=$pg");
                    }
                }
            }
            ?>
            <form action='' method='post'>
                <div class='box box-solid'>
                    <div class='box-header with-border'>
                        <h3 class='box-title'>Tambah</h3>
                        <div class='box-tools pull-right '>
                            <button type='submit' name='submit' class='btn btn-sm btn-flat btn-success'><i class='fa fa-check'></i> Simpan</button>
                        </div>
                    </div><!-- /.box-header -->
                    <div class='box-body'>
                        <?= $info; ?>
                        <div class='form-group'>
                            <label>NIP</label>
                            <input type='text' name='nip' class='form-control' required='true' />
                        </div>
                        <div class='form-group'>
                            <label>Nama</label>
                            <input type='text' name='nama' class='form-control' required='true' />
                        </div>
                        <div class='form-group'>
                            <label>Username</label>
                            <input type='text' name='username' class='form-control' required='true' />
                        </div>
                        <div class="form-group">
                            <label for="walas">Walas Kelas</label>
                            <select class="form-control" name="walas" id="walas">
                                <option value="">Bukan Walas</option>
                                <?php $q = mysqli_query($koneksi, "select * from kelas");
                                while ($data = mysqli_fetch_array($q)) { ?>
                                    <option value="<?= $data['id_kelas'] ?>"><?= $data['id_kelas'] ?></option>
                                <?php } ?>
                            </select>
                        </div>
                        <div class='form-group'>
                            <div class='row'>
                                <div class='col-md-6'>
                                    <label>Password</label>
                                    <input type='password' name='pass1' class='form-control' required='true' />
                                </div>
                                <div class='col-md-6'>
                                    <label>Ulang Password</label>
                                    <input type='password' name='pass2' class='form-control' required='true' />
                                </div>
                            </div>
                        </div>
                    </div><!-- /.box-body -->
                </div><!-- /.box -->
            </form>
        <?php elseif ($ac == 'edit') : ?>
            <?php
            $id = $_GET['id'];
            $value = mysqli_fetch_array(mysqli_query($koneksi, "SELECT * FROM pengawas WHERE id_pengawas='$id'"));
            if (isset($_POST['submit'])) {
                $nip = $_POST['nip'];
                $nama = $_POST['nama'];
                $nama = str_replace("'", "&#39;", $nama);
                $username = $_POST['username'];
                $pass1 = $_POST['pass1'];
                $pass2 = $_POST['pass2'];
                $walas = $_POST['walas'];
                if ($pass1 <> '' and $pass2 <> '') {
                    if ($pass1 <> $pass2) {
                        $info = info("Password tidak cocok!", "NO");
                    } else {
                        $password = password_hash($pass1, PASSWORD_DEFAULT);
                        $exec = mysqli_query($koneksi, "UPDATE pengawas SET nip='$nip',nama='$nama',username='$username',password='$password',level='guru',jabatan='$walas' WHERE id_pengawas='$id'");
                    }
                } else {
                    $exec = mysqli_query($koneksi, "UPDATE pengawas SET nip='$nip',nama='$nama',username='$username',level='guru',jabatan='$walas' WHERE id_pengawas='$id'");
                }
                (!$exec) ? $info = info("Gagal menyimpan!", "NO") : jump("?pg=$pg");
            }
            ?>
            <form action='' method='post'>
                <div class='box box-solid'>
                    <div class='box-header with-border'>
                        <h3 class='box-title'>Edit</h3>
                        <div class='box-tools pull-right '>
                            <button type='submit' name='submit' class='btn btn-sm btn-flat btn-success'><i class='fa fa-check'></i> Simpan</button>
                            <a href='?pg=<?= $pg ?>' class='btn btn-sm bg-maroon' title='Batal'><i class='fa fa-times'></i></a>
                        </div>
                    </div><!-- /.box-header -->
                    <div class='box-body'>
                        <?= $info ?>
                        <div class='form-group'>
                            <label>NIP</label>
                            <input type='text' name='nip' value="<?= $value['nip'] ?>" class='form-control' required='true' />
                        </div>
                        <div class='form-group'>
                            <label>Nama</label>
                            <input type='text' name='nama' value="<?= $value['nama'] ?>" class='form-control' required='true' />
                        </div>
                        <div class='form-group'>
                            <label>Username</label>
                            <input type='text' name='username' value="<?= $value['username'] ?>" class='form-control' required='true' />
                        </div>
                        <div class="form-group">
                            <label for="walas">Walas Kelas</label>
                            <select class="form-control" name="walas" id="walas">
                                <option value="<?= $value['jabatan'] ?>"><?= $value['jabatan'] ?></option>
                                <option value="">Bukan Walas</option>
                                <?php $q = mysqli_query($koneksi, "select * from kelas");
                                while ($data = mysqli_fetch_array($q)) { ?>
                                    <option value="<?= $data['id_kelas'] ?>"><?= $data['id_kelas'] ?></option>
                                <?php } ?>
                            </select>
                        </div>
                        <div class='form-group'>
                            <div class='row'>
                                <div class='col-md-6'>
                                    <label>Password</label>
                                    <input type='password' name='pass1' class='form-control' />
                                </div>
                                <div class='col-md-6'>
                                    <label>Ulang Password</label>
                                    <input type='password' name='pass2' class='form-control' />
                                </div>
                            </div>
                        </div>
                    </div><!-- /.box-body -->
                </div><!-- /.box -->
            </form>
        <?php elseif ($ac == 'hapus') : ?>
            <?php
            $id = $_GET['id'];
            $info = info("Anda yakin akan menghapus pengawas ini?");
            if (isset($_POST['submit'])) {
                $exec = mysqli_query($koneksi, "DELETE FROM pengawas WHERE id_pengawas='$id'");
                (!$exec) ? $info = info("Gagal menghapus!", "NO") : jump("?pg=" . $pg);
            }
            ?>
            <form action='' method='post'>
                <div class='box box-danger'>
                    <div class='box-header with-border'>
                        <h3 class='box-title'>Hapus</h3>
                        <div class='box-tools pull-right '>
                            <button type='submit' name='submit' class='btn btn-sm bg-maroon'><i class='fa fa-trash'></i> Hapus</button>
                            <a href='?pg=<?= $pg ?>' class='btn btn-sm btn-default' title='Batal'><i class='fa fa-times'></i></a>
                        </div>
                    </div><!-- /.box-header -->
                    <div class='box-body'>
                        <?= $info ?>
                    </div><!-- /.box-body -->
                </div><!-- /.box -->
            </form>
        <?php endif ?>
    </div>
</div>

<?php if ($guru_total > 0) : ?>
    <div class='modal fade' id='modalhapussemuaguru' tabindex='-1' role='dialog'>
        <div class='modal-dialog' role='document'>
            <div class='modal-content'>
                <div class='modal-header bg-maroon'>
                    <button type='button' class='close' data-dismiss='modal' aria-label='Close'><span aria-hidden='true'>&times;</span></button>
                    <h4 class='modal-title'><i class='fa fa-exclamation-triangle'></i> Hapus Semua Akun Guru</h4>
                </div>
                <div class='modal-body'>
                    <p>Anda akan menghapus <strong><?= $guru_total ?> akun guru</strong> sekaligus.<br />
                        Akun dengan level <code>admin</code> dan <code>pengawas</code> <strong>tidak</strong> ikut terhapus.</p>
                    <div class='callout callout-warning' id='infohapusguru'>
                        <i class='fa fa-spinner fa-spin'></i> memeriksa data terkait&hellip;
                    </div>
                    <div class='form-group'>
                        <label>Password akun Anda</label>
                        <input type='password' id='passhapusguru' class='form-control' placeholder='Masukkan password untuk konfirmasi' autocomplete='new-password' />
                    </div>
                </div>
                <div class='modal-footer'>
                    <button type='button' class='btn btn-default' data-dismiss='modal'>Batal</button>
                    <button type='button' id='konfirmasihapussemuaguru' class='btn bg-maroon' disabled='disabled'><i class='fa fa-trash'></i> Hapus Semua</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        $(function() {
            $('#btnhapussemuaguru').click(function() {
                $('#passhapusguru').val('');
                $('#konfirmasihapussemuaguru').prop('disabled', true);
                $('#infohapusguru').html("<i class='fa fa-spinner fa-spin'></i> memeriksa data terkait&hellip;");
                $('#modalhapussemuaguru').modal('show');

                $.ajax({
                    url: 'mod_guru/crud_guru.php?pg=cek_hapus_semua',
                    dataType: 'json',
                    success: function(res) {
                        if (res.status != 'ok') {
                            $('#infohapusguru').html("<i class='fa fa-warning'></i> " + res.message);
                            return;
                        }
                        var pakai = [];
                        $.each(res.referensi, function(i, r) {
                            if (r.jumlah > 0) pakai.push(r.label + ' (' + r.jumlah + ')');
                        });
                        var html = "<i class='fa fa-info-circle'></i> ";
                        if (pakai.length == 0) {
                            html += "Tidak ada data mapel/materi/tugas/ujian yang terkait akun guru ini. Aman dihapus.";
                        } else {
                            html += "Data berikut masih terkait dan akan menjadi <strong>orphan</strong> setelah guru dihapus: " + pakai.join(', ') + ".";
                        }
                        $('#infohapusguru').html(html);
                    },
                    error: function() {
                        $('#infohapusguru').html("<i class='fa fa-warning'></i> gagal memeriksa data terkait");
                    }
                });
            });

            $('#passhapusguru').on('input', function() {
                $('#konfirmasihapussemuaguru').prop('disabled', $(this).val() == '');
            });

            $('#konfirmasihapussemuaguru').click(function() {
                var btn = $(this);
                btn.prop('disabled', true).html("<i class='fa fa-spinner fa-spin'></i> Menghapus...");
                $.ajax({
                    url: 'mod_guru/crud_guru.php?pg=hapus_semua',
                    type: 'POST',
                    dataType: 'json',
                    data: { password: $('#passhapusguru').val() },
                    success: function(res) {
                        if (res.status == 'ok') {
                            $('#modalhapussemuaguru').modal('hide');
                            swal({
                                title: 'Berhasil',
                                text: res.message,
                                type: 'success'
                            }).then(function() {
                                location.href = '?pg=guru';
                            });
                        } else {
                            btn.prop('disabled', false).html("<i class='fa fa-trash'></i> Hapus Semua");
                            iziToast.error({
                                title: 'Gagal!',
                                message: res.message,
                                position: 'topRight'
                            });
                        }
                    },
                    error: function() {
                        btn.prop('disabled', false).html("<i class='fa fa-trash'></i> Hapus Semua");
                        iziToast.error({
                            title: 'Gagal!',
                            message: 'terjadi kesalahan pada server',
                            position: 'topRight'
                        });
                    }
                });
            });
        });
    </script>
<?php endif; ?>