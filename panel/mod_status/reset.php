<?php $info = ''; ?>
<div class='row'>
    <div class='col-md-12'>
        <div class='box box-solid'>
            <div class='box-header with-border'>
                <h3 class='box-title'>Reset Ujian Peserta</h3>
                <div class='box-tools pull-right '>
                    <button id='btnresetlogin2' class='btn  btn-flat btn-success'><i class='fa fa-check'></i> Reset Ujian</button>
                </div>
            </div><!-- /.box-header -->
            <div class='box-body'>
                <?= $info ?>
                <div id='tablereset' class='table-responsive'>
                    <table id='example1' class='table table-bordered table-striped'>
                        <thead>
                            <tr>
                                <th width='5px'><input type='checkbox' id='ceksemua'></th>
                                <th width='5px'>#</th>
                                <th>No Peserta</th>
                                <th>Nama Peserta</th>
                                <th>Mulai Ujian</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php
                            if ($pengawas['level'] == 'pengawas' && $pengawas['ruang'] != '') {
                                $where = "AND s.ruang = '$pengawas[ruang]'";
                            } else {
                                $where = "";
                            }
                            $loginQ = mysqli_query($koneksi, "SELECT nt.*, s.no_peserta, s.nama FROM nilai_temp nt JOIN siswa s ON nt.id_siswa = s.id_siswa WHERE nt.online='1' AND nt.ujian_selesai IS NULL $where ORDER BY nt.ujian_mulai DESC");
                            ?>
                            <?php while ($login = mysqli_fetch_array($loginQ)) : ?>
                                <?php $no++; ?>
                                <tr>
                                    <td><input type='checkbox' name='cekpilih[]' class='cekpilih' id='cekpilih-<?= $no ?>' value="<?= $login['id_nilai'] ?>"></td>
                                    <td><?= $no ?></td>
                                    <td><?= $login['no_peserta'] ?></td>
                                    <td><?= $login['nama'] ?></td>
                                    <td><?= $login['ujian_mulai'] ?></td>
                                </tr>
                            <?php endwhile; ?>
                        </tbody>
                    </table>
                </div>
            </div><!-- /.box-body -->
        </div><!-- /.box -->
    </div>
</div>
<script>
    $(function() {
        $("#btnresetlogin2").click(function() {
            id_array = new Array();
            i = 0;
            $("input.cekpilih:checked").each(function() {
                id_array[i] = $(this).val();
                i++;
            });
            $.ajax({
                url: "mod_status/ajax_status.php?pg=resetlogin",
                data: "kode=" + id_array,
                type: "POST",
                success: function(respon) {
                    if (respon == 1) {
                        $("input.cekpilih:checked").each(function() {
                            $(this).parent().parent().remove('.cekpilih').animate({
                                opacity: "hide"
                            }, "slow");
                        })
                    }
                }
            });
            return false;
        })
    });
</script>