/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.14-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: candy
-- ------------------------------------------------------
-- Server version	10.11.14-MariaDB-0ubuntu0.24.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `berita`
--

DROP TABLE IF EXISTS `berita`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `berita` (
  `id_berita` int(10) NOT NULL AUTO_INCREMENT,
  `id_mapel` int(10) NOT NULL,
  `sesi` varchar(10) NOT NULL,
  `ruang` varchar(20) NOT NULL,
  `jenis` varchar(30) NOT NULL,
  `ikut` varchar(10) DEFAULT NULL,
  `susulan` varchar(10) DEFAULT NULL,
  `no_susulan` text DEFAULT NULL,
  `mulai` varchar(10) DEFAULT NULL,
  `selesai` varchar(10) DEFAULT NULL,
  `nama_proktor` varchar(50) DEFAULT NULL,
  `nip_proktor` varchar(50) DEFAULT NULL,
  `nama_pengawas` varchar(50) DEFAULT NULL,
  `nip_pengawas` varchar(50) DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `tgl_ujian` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_berita`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `berita`
--

LOCK TABLES `berita` WRITE;
/*!40000 ALTER TABLE `berita` DISABLE KEYS */;
/*!40000 ALTER TABLE `berita` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `file_pendukung`
--

DROP TABLE IF EXISTS `file_pendukung`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `file_pendukung` (
  `id_file` int(11) NOT NULL AUTO_INCREMENT,
  `id_mapel` int(11) DEFAULT 0,
  `nama_file` varchar(50) DEFAULT NULL,
  `status_file` int(1) DEFAULT NULL,
  PRIMARY KEY (`id_file`)
) ENGINE=InnoDB AUTO_INCREMENT=363 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `file_pendukung`
--

LOCK TABLES `file_pendukung` WRITE;
/*!40000 ALTER TABLE `file_pendukung` DISABLE KEYS */;
INSERT INTO `file_pendukung` VALUES
(356,1,'file1.jpg',NULL),
(357,1,'file2.jpg',NULL),
(358,1,'fileA.jpg',NULL),
(359,1,'fileB.jpg',NULL),
(360,1,'fileC.jpg',NULL),
(361,1,'fileD.jpg',NULL),
(362,1,'fileE.jpg',NULL);
/*!40000 ALTER TABLE `file_pendukung` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jawaban`
--

DROP TABLE IF EXISTS `jawaban`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jawaban` (
  `id_jawaban` int(11) NOT NULL AUTO_INCREMENT,
  `id_siswa` int(11) NOT NULL,
  `id_mapel` int(11) NOT NULL,
  `id_soal` int(11) NOT NULL,
  `id_ujian` int(11) NOT NULL,
  `jawaban` char(1) DEFAULT NULL,
  `jawabx` char(1) DEFAULT NULL,
  `jenis` int(1) NOT NULL,
  `esai` text DEFAULT NULL,
  `nilai_esai` int(5) NOT NULL DEFAULT 0,
  `ragu` int(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_jawaban`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jawaban`
--

LOCK TABLES `jawaban` WRITE;
/*!40000 ALTER TABLE `jawaban` DISABLE KEYS */;
/*!40000 ALTER TABLE `jawaban` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jawaban_tugas`
--

DROP TABLE IF EXISTS `jawaban_tugas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jawaban_tugas` (
  `id_jawaban` int(11) NOT NULL AUTO_INCREMENT,
  `id_siswa` int(11) DEFAULT NULL,
  `id_tugas` int(11) DEFAULT NULL,
  `jawaban` longtext DEFAULT NULL,
  `file` varchar(255) DEFAULT NULL,
  `tgl_dikerjakan` datetime DEFAULT NULL,
  `tgl_update` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `nilai` varchar(5) DEFAULT NULL,
  `status` int(1) DEFAULT NULL,
  PRIMARY KEY (`id_jawaban`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jawaban_tugas`
--

LOCK TABLES `jawaban_tugas` WRITE;
/*!40000 ALTER TABLE `jawaban_tugas` DISABLE KEYS */;
/*!40000 ALTER TABLE `jawaban_tugas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jenis`
--

DROP TABLE IF EXISTS `jenis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jenis` (
  `id_jenis` varchar(30) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_jenis`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jenis`
--

LOCK TABLES `jenis` WRITE;
/*!40000 ALTER TABLE `jenis` DISABLE KEYS */;
INSERT INTO `jenis` VALUES
('ASAS','ASSESMENT SUMATIF AKHIR SEMESTER','aktif'),
('PTS','ASSESMEN SUMATIF AKHIR SEMESTER','tidak'),
('USBK','Ujian Sekolah','tidak');
/*!40000 ALTER TABLE `jenis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jurusan`
--

DROP TABLE IF EXISTS `jurusan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jurusan` (
  `jurusan_id` varchar(25) NOT NULL,
  `nama_jurusan_sp` varchar(100) DEFAULT NULL,
  `kurikulum` varchar(120) DEFAULT NULL,
  `jurusan_sp_id` varchar(50) DEFAULT NULL,
  `kurikulum_id` varchar(20) DEFAULT NULL,
  `sekolah_id` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`jurusan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jurusan`
--

LOCK TABLES `jurusan` WRITE;
/*!40000 ALTER TABLE `jurusan` DISABLE KEYS */;
/*!40000 ALTER TABLE `jurusan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kelas`
--

DROP TABLE IF EXISTS `kelas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kelas` (
  `id_kelas` varchar(11) NOT NULL,
  `level` varchar(20) NOT NULL,
  `nama` varchar(30) NOT NULL,
  `rombongan_belajar_id` varchar(50) DEFAULT NULL,
  `semester_id` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id_kelas`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kelas`
--

LOCK TABLES `kelas` WRITE;
/*!40000 ALTER TABLE `kelas` DISABLE KEYS */;
INSERT INTO `kelas` VALUES
('IXA','IX','IXA',NULL,NULL),
('IXB','IX','IXB',NULL,NULL),
('VIIA','VII','VIIA',NULL,NULL),
('VIIB','VII','VIIB',NULL,NULL),
('VIIIA','VIII','VIIIA',NULL,NULL),
('VIIIB','VIII','VIIIB',NULL,NULL);
/*!40000 ALTER TABLE `kelas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `level`
--

DROP TABLE IF EXISTS `level`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `level` (
  `kode_level` varchar(5) NOT NULL,
  `keterangan` varchar(50) NOT NULL,
  `rombongan_belajar_id` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`kode_level`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `level`
--

LOCK TABLES `level` WRITE;
/*!40000 ALTER TABLE `level` DISABLE KEYS */;
INSERT INTO `level` VALUES
('IX','IX',NULL),
('VII','VII',NULL),
('VIII','VIII',NULL);
/*!40000 ALTER TABLE `level` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `log`
--

DROP TABLE IF EXISTS `log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `log` (
  `id_log` int(11) NOT NULL AUTO_INCREMENT,
  `id_siswa` int(11) NOT NULL,
  `type` varchar(20) NOT NULL,
  `text` varchar(20) NOT NULL,
  `date` varchar(20) NOT NULL,
  PRIMARY KEY (`id_log`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `log`
--

LOCK TABLES `log` WRITE;
/*!40000 ALTER TABLE `log` DISABLE KEYS */;
INSERT INTO `log` VALUES
(1,6,'testongoing','sedang ujian','2022-12-10 21:07:40'),
(2,6,'login','Selesai Ujian','2022-12-10 21:09:52'),
(3,6,'testongoing','sedang ujian','2022-12-10 21:14:12'),
(4,6,'login','Selesai Ujian','2022-12-10 21:14:58'),
(5,6,'testongoing','sedang ujian','2022-12-10 21:15:53'),
(6,6,'login','Selesai Ujian','2022-12-10 21:24:11'),
(7,6,'testongoing','sedang ujian','2022-12-10 21:27:11'),
(8,6,'login','Selesai Ujian','2022-12-10 21:32:20'),
(9,6,'testongoing','sedang ujian','2022-12-10 21:35:00'),
(10,6,'login','Selesai Ujian','2022-12-10 21:38:34'),
(11,6,'testongoing','sedang ujian','2022-12-10 21:50:10'),
(12,6,'login','Selesai Ujian','2022-12-10 21:51:57'),
(13,6,'testongoing','sedang ujian','2022-12-10 21:55:18'),
(14,6,'login','Selesai Ujian','2022-12-10 21:56:00'),
(15,6,'testongoing','sedang ujian','2022-12-10 21:57:38'),
(16,6,'login','Selesai Ujian','2022-12-10 21:58:01'),
(17,1,'login','masuk','2026-12-05 13:14:27');
/*!40000 ALTER TABLE `log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mapel`
--

DROP TABLE IF EXISTS `mapel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `mapel` (
  `id_mapel` int(11) NOT NULL AUTO_INCREMENT,
  `kode` varchar(255) NOT NULL DEFAULT '0',
  `idpk` varchar(255) NOT NULL,
  `idguru` varchar(3) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `jml_soal` int(5) NOT NULL,
  `jml_esai` int(5) NOT NULL DEFAULT 0,
  `tampil_pg` int(5) NOT NULL,
  `tampil_esai` int(5) NOT NULL DEFAULT 0,
  `bobot_pg` int(5) NOT NULL,
  `bobot_esai` int(5) NOT NULL DEFAULT 0,
  `level` varchar(5) NOT NULL,
  `opsi` int(1) NOT NULL,
  `kelas` varchar(255) NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` varchar(2) NOT NULL,
  `kkm` int(3) DEFAULT NULL,
  `soal_agama` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_mapel`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mapel`
--

LOCK TABLES `mapel` WRITE;
/*!40000 ALTER TABLE `mapel` DISABLE KEYS */;
INSERT INTO `mapel` VALUES
(1,'PKN','a:1:{i:0;s:5:\"semua\";}','315','PKN',50,0,50,0,100,0,'IX',5,'a:2:{i:0;s:3:\"IXA\";i:1;s:3:\"IXB\";}','2026-12-05 06:39:30','1',75,''),
(2,'indoVII','a:1:{i:0;s:5:\"semua\";}','309','BINDO',35,5,35,5,90,10,'VII',4,'a:2:{i:0;s:4:\"VIIA\";i:1;s:4:\"VIIB\";}','2026-12-05 06:46:35','1',65,'');
/*!40000 ALTER TABLE `mapel` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mata_pelajaran`
--

DROP TABLE IF EXISTS `mata_pelajaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `mata_pelajaran` (
  `kode_mapel` varchar(20) NOT NULL,
  `nama_mapel` varchar(50) NOT NULL,
  `mata_pelajaran_id` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`kode_mapel`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mata_pelajaran`
--

LOCK TABLES `mata_pelajaran` WRITE;
/*!40000 ALTER TABLE `mata_pelajaran` DISABLE KEYS */;
INSERT INTO `mata_pelajaran` VALUES
('AKIDAH','AKIDAH AHLAK',NULL),
('ARAB','BAHASA ARAB',NULL),
('BINDO','BAHASA INDONESIA',NULL),
('BING','BAHASA INGGRIS',NULL),
('BTQ','BTQ',NULL),
('FIQIH','FIQIH',NULL),
('IPA','ILMU PENGETAHUAN ALAM',NULL),
('IPS','ILMU PENGETAHUAN SOSIAL',NULL),
('MTK','MATEMATIKA',NULL),
('PJOK','PENJASKES',NULL),
('PKN','PENDIDIKAN KEWARGANEGARAAN',NULL),
('PRAKARYA','PRAKARYA',NULL),
('QURDIS','QURAN HADIST',NULL),
('SENBUD','SENI BUDAYA',NULL),
('SKI','SKI',NULL),
('SUNDA','BAHASA SUNDA',NULL);
/*!40000 ALTER TABLE `mata_pelajaran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `materi`
--

DROP TABLE IF EXISTS `materi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `materi` (
  `id_materi` int(255) NOT NULL AUTO_INCREMENT,
  `id_guru` int(255) NOT NULL DEFAULT 0,
  `kelas` text NOT NULL,
  `mapel` varchar(255) NOT NULL,
  `judul` varchar(50) NOT NULL,
  `materi` longtext DEFAULT NULL,
  `file` varchar(255) DEFAULT NULL,
  `tgl_mulai` datetime NOT NULL,
  `youtube` varchar(255) DEFAULT NULL,
  `tgl` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_materi`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `materi`
--

LOCK TABLES `materi` WRITE;
/*!40000 ALTER TABLE `materi` DISABLE KEYS */;
INSERT INTO `materi` VALUES
(12,1,'a:1:{i:0;s:5:\"semua\";}','COVID','COVID SUDAH USAI','<p>CONTOH MATERI</p>',NULL,'2020-07-05 21:00:00','https://www.youtube.com/watch?v=0-mwwfaSD44','2020-07-05 21:10:16',NULL),
(13,1,'a:1:{i:0;s:5:\"semua\";}','COVID','CONTOH LAGI','<p><iframe src=\"https://www.youtube.com/embed/0-mwwfaSD44\" width=\"560\" height=\"315\" frameborder=\"0\" allowfullscreen=\"allowfullscreen\"></iframe></p>\r\n<p><a href=\"https://www.youtube.com/watch?v=0-mwwfaSD44\" target=\"_blank\" rel=\"noopener\">TONTON VIDEO</a></p>',NULL,'2020-07-05 21:00:00','','2020-07-05 21:14:56',NULL);
/*!40000 ALTER TABLE `materi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nilai`
--

DROP TABLE IF EXISTS `nilai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `nilai` (
  `id_nilai` int(11) NOT NULL AUTO_INCREMENT,
  `id_ujian` int(11) NOT NULL,
  `id_mapel` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `kode_ujian` varchar(30) NOT NULL,
  `ujian_mulai` varchar(20) NOT NULL,
  `ujian_berlangsung` varchar(20) DEFAULT NULL,
  `ujian_selesai` varchar(20) DEFAULT NULL,
  `jml_benar` int(10) DEFAULT NULL,
  `jml_salah` int(10) DEFAULT NULL,
  `nilai_esai` varchar(10) DEFAULT NULL,
  `skor` varchar(200) DEFAULT NULL,
  `total` varchar(10) DEFAULT NULL,
  `status` int(1) DEFAULT NULL,
  `ipaddress` varchar(20) DEFAULT NULL,
  `hasil` int(2) NOT NULL,
  `jawaban` text DEFAULT NULL,
  `jawaban_esai` longtext DEFAULT NULL,
  `nilai_esai2` text DEFAULT NULL,
  `online` int(1) NOT NULL DEFAULT 0,
  `id_soal` longtext DEFAULT NULL,
  `id_opsi` longtext DEFAULT NULL,
  `id_esai` text DEFAULT NULL,
  `blok` int(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_nilai`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nilai`
--

LOCK TABLES `nilai` WRITE;
/*!40000 ALTER TABLE `nilai` DISABLE KEYS */;
/*!40000 ALTER TABLE `nilai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nilai_temp`
--

DROP TABLE IF EXISTS `nilai_temp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `nilai_temp` (
  `id_nilai` int(11) NOT NULL AUTO_INCREMENT,
  `id_ujian` int(11) NOT NULL,
  `id_mapel` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `kode_ujian` varchar(30) NOT NULL,
  `ujian_mulai` varchar(20) NOT NULL,
  `ujian_berlangsung` varchar(20) DEFAULT NULL,
  `ujian_selesai` varchar(20) DEFAULT NULL,
  `jml_benar` int(10) DEFAULT NULL,
  `jml_salah` int(10) DEFAULT NULL,
  `nilai_esai` varchar(10) DEFAULT NULL,
  `skor` varchar(200) DEFAULT NULL,
  `total` varchar(10) DEFAULT NULL,
  `status` int(1) DEFAULT NULL,
  `ipaddress` varchar(20) DEFAULT NULL,
  `hasil` int(2) NOT NULL,
  `jawaban` text DEFAULT NULL,
  `jawaban_esai` longtext DEFAULT NULL,
  `nilai_esai2` text DEFAULT NULL,
  `online` int(1) NOT NULL DEFAULT 0,
  `id_soal` longtext DEFAULT NULL,
  `id_opsi` longtext DEFAULT NULL,
  `id_esai` text DEFAULT NULL,
  `blok` int(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_nilai`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nilai_temp`
--

LOCK TABLES `nilai_temp` WRITE;
/*!40000 ALTER TABLE `nilai_temp` DISABLE KEYS */;
/*!40000 ALTER TABLE `nilai_temp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengawas`
--

DROP TABLE IF EXISTS `pengawas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengawas` (
  `id_pengawas` int(11) NOT NULL AUTO_INCREMENT,
  `nip` varchar(50) DEFAULT NULL,
  `nama` varchar(50) DEFAULT NULL,
  `jabatan` varchar(50) DEFAULT NULL,
  `username` varchar(30) DEFAULT NULL,
  `password` text DEFAULT NULL,
  `level` varchar(10) DEFAULT NULL,
  `no_ktp` varchar(16) DEFAULT NULL,
  `tempat_lahir` varchar(30) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `jenis_kelamin` varchar(10) DEFAULT NULL,
  `agama` varchar(10) DEFAULT NULL,
  `no_hp` varchar(13) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `alamat_jalan` varchar(255) DEFAULT NULL,
  `rt_rw` varchar(8) DEFAULT NULL,
  `dusun` varchar(50) DEFAULT NULL,
  `kelurahan` varchar(50) DEFAULT NULL,
  `kecamatan` varchar(30) DEFAULT NULL,
  `kode_pos` int(6) DEFAULT NULL,
  `nuptk` varchar(20) DEFAULT NULL,
  `bidang_studi` varchar(50) DEFAULT NULL,
  `jenis_ptk` varchar(50) DEFAULT NULL,
  `tgs_tambahan` varchar(50) DEFAULT NULL,
  `status_pegawai` varchar(50) DEFAULT NULL,
  `status_aktif` varchar(20) DEFAULT NULL,
  `status_nikah` varchar(20) DEFAULT NULL,
  `sumber_gaji` varchar(30) DEFAULT NULL,
  `ahli_lab` varchar(10) DEFAULT NULL,
  `nama_ibu` varchar(40) DEFAULT NULL,
  `nama_suami` varchar(50) DEFAULT NULL,
  `nik_suami` varchar(20) DEFAULT NULL,
  `pekerjaan` varchar(20) DEFAULT NULL,
  `tmt` date DEFAULT NULL,
  `keahlian_isyarat` varchar(10) DEFAULT NULL,
  `kewarganegaraan` varchar(10) DEFAULT NULL,
  `npwp` varchar(16) DEFAULT NULL,
  `foto` varchar(50) DEFAULT NULL,
  `ptk_id` varchar(50) DEFAULT NULL,
  `password2` text DEFAULT NULL,
  `ruang` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_pengawas`)
) ENGINE=InnoDB AUTO_INCREMENT=335 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengawas`
--

LOCK TABLES `pengawas` WRITE;
/*!40000 ALTER TABLE `pengawas` DISABLE KEYS */;
INSERT INTO `pengawas` VALUES
(1,'-','administrator','','admin','$2y$10$aqqJa1lZr6zMBRAFqhoph.B2ZLq8tRnwXJFbZGwa.NFvvU8aAk1ou','admin','','','0000-00-00','','','','','','','','','',0,'','','','','','','','','','','','','','0000-00-00','','','','',NULL,'$2y$10$aqqJa1lZr6zMBRAFqhoph.B2ZLq8tRnwXJFbZGwa.NFvvU8aAk1ou',NULL),
(306,'-','TITIN SUTARSIH','','titinsutarsih','$2y$10$q./h4ClNNnszpbVhD0Hw1uxwPnbjrf.qP2w0CRPYW5tvGwXv0xt3.','guru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(307,'-','UTIH','VIIIB','utih','$2y$10$QizDBvjNm4T1H9PYr7R0dOjtXJtoxINOrkoOryB0lbPp7ofNLgat6','guru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(308,'-','MUJIANTO','','mujianto','$2y$10$gpjOTcd/FKhQptbDlrzfCOLOQv9F2CQw6XJ1Twx8HpJ7b.uwSFAC.','guru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(309,'-','EUIS MUNAWAROH','IXA','euis munawaroh','$2y$10$pduq.OWliUahuN30HnkjqOJtjv1fQeruLLmO88dddLlHzrwIfg8FK','guru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(310,'-','MULYONO','','mulyono','$2y$10$hRI/k.oOwnTgZ1ImS4w1yeHk8ZODcMfvWyHaJrGGcoXcyGRzlccf.','guru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(311,'-','HENI NOVIANTI','VIIB','heni novianti','$2y$10$gvgXxlz6uxNyW1KIf9RFuOW/xK9YjjXY7iFXKILtYq4gvZMgMRpwK','guru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(312,'-','RISMAWATI','VIIA','rismawati','$2y$10$3t7seFG3.bTLUla8A3xsK.fRFEnjKTTR6CfymEtjctY3f1jUcuI8y','guru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(313,'-','SUTISNA','VIIIA','sutisna','$2y$10$G8ygbVlrGeUInc7VM/Qm.eqly5CztJI1UV5RZXxiVnKKMJr6myLn6','guru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(314,'-','HAIKAL ABDUL KHALIK','IXB','haikal abdul khalik','$2y$10$AeM5RfTTKQeRMopDuPWw5OOxD8wsjoW7mJ11IqKUN6jck/z2eAXV.','guru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(315,'-','ASEP RUSLAN','','asep ruslan','$2y$10$9xQLAbgooG6fzhDRW4tsFuGbSUzKoc//FN6skkXD1HE4ntkSnVtNy','guru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(316,'-','ABDULAH','','abdulah','$2y$10$oH02GgCnu8URlgOycwny5.QeQ9r9c2PjFYmevsElDaTO49kb7KlV2','guru',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(323,'-','TITIN SUTARSIH',NULL,'titin','$2y$10$hAtIbJ3AH6pc9s8ilMISyuRJa3hoB6f2XHVaUa0unGfXO7DIA8WHG','pengawas',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,''),
(324,'-','UTIH',NULL,'utihh','$2y$10$GbZYQbFSafCLk3vUDqi9l.G7rdM1XDh5N.qAsL4ctL52Tn6AyPgp6','pengawas',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,''),
(325,'-','MUJIANTO',NULL,'mujiantoo','$2y$10$B4AWSx8AQOFCLlYrbCE6LeOdQhAqmSHtZm9Rg9N3g/NqRK/B/vqaW','pengawas',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,''),
(326,'-','EUIS MUNAWAROH',NULL,'euismunawarohh','$2y$10$PhjrkBiO4OzlPVF43kyt4uso9nvUQz0l/pwpjoOxJbLJFBijB5ul2','pengawas',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,''),
(327,'-','MULYONO',NULL,'mulyonoo','$2y$10$bmW1.vMn9GgKc6lF0tRpI.ecQJToIw1kRG1Ok1mZx6ZW0VPJrqLzq','pengawas',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,''),
(328,'-','HENI NOVIANTI',NULL,'heninoviantii','$2y$10$014YgqvrJmmDm9nGIai8TOX0dwMmHE/ilXoreBxAu0j05BS4LRcxe','pengawas',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,''),
(329,'-','RISMAWATI',NULL,'rismawatii','$2y$10$n4MjG4Cc1sWC7oewOQEPfu0LJkT4T9phWNY60KpB2vWw.x1Up8Vam','pengawas',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,''),
(330,'-','SUTISNA',NULL,'sutisnaa','$2y$10$qx0GNvcCmHQllx7GScqcUO6ip5WYKzsLJL0JL4szUllUvwTrhaD1i','pengawas',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,''),
(331,'-','HAIKAL ABDUL KHALIK',NULL,'haikall','$2y$10$DV3sCDhqhgq.qKfKbau1k.nFkMPTI2.oeM5cyx75I2VrdFOmJjv4u','pengawas',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,''),
(332,'-','ASEP RUSLAN',NULL,'asepruslan','$2y$10$1AvgyxCb2xKd4vzAvpe7Ne8LrmxBmh6evNq4eYlMyc/uK4oYIvu76','pengawas',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,''),
(333,'-','ABDULAH',NULL,'abdulahh','$2y$10$UmEpMBtrrYpUmMr.kqhUG.jcPwtTcpGMFcIYfujQ9Mf7n.NxQAPny','pengawas',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'');
/*!40000 ALTER TABLE `pengawas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengumuman`
--

DROP TABLE IF EXISTS `pengumuman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengumuman` (
  `id_pengumuman` int(5) NOT NULL AUTO_INCREMENT,
  `type` varchar(30) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `user` int(3) NOT NULL,
  `text` longtext NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_pengumuman`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengumuman`
--

LOCK TABLES `pengumuman` WRITE;
/*!40000 ALTER TABLE `pengumuman` DISABLE KEYS */;
INSERT INTO `pengumuman` VALUES
(8,'eksternal','INFO JADWAL UJIAN',1,'<p>Untuk ujian sekolah dilakukan secara daring atau online menggunakan Hp Android, PC, Laptop. Aplikasi ujian diakses dengan browser Google Chrome.</p>','2020-04-04 22:23:29');
/*!40000 ALTER TABLE `pengumuman` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pk`
--

DROP TABLE IF EXISTS `pk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pk` (
  `id_pk` varchar(10) NOT NULL,
  `program_keahlian` varchar(50) NOT NULL,
  `jurusan_id` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id_pk`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pk`
--

LOCK TABLES `pk` WRITE;
/*!40000 ALTER TABLE `pk` DISABLE KEYS */;
/*!40000 ALTER TABLE `pk` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `referensi_jurusan`
--

DROP TABLE IF EXISTS `referensi_jurusan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `referensi_jurusan` (
  `jurusan_id` varchar(10) NOT NULL,
  `nama_jurusan` varchar(100) DEFAULT NULL,
  `untuk_sma` int(1) NOT NULL,
  `untuk_smk` int(1) NOT NULL,
  `jenjang_pendidikan_id` int(1) DEFAULT NULL,
  PRIMARY KEY (`jurusan_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `referensi_jurusan`
--

LOCK TABLES `referensi_jurusan` WRITE;
/*!40000 ALTER TABLE `referensi_jurusan` DISABLE KEYS */;
/*!40000 ALTER TABLE `referensi_jurusan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ruang`
--

DROP TABLE IF EXISTS `ruang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ruang` (
  `kode_ruang` varchar(10) NOT NULL,
  `keterangan` varchar(30) NOT NULL,
  PRIMARY KEY (`kode_ruang`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ruang`
--

LOCK TABLES `ruang` WRITE;
/*!40000 ALTER TABLE `ruang` DISABLE KEYS */;
INSERT INTO `ruang` VALUES
('R1','R1'),
('R2','R2'),
('R3','R3'),
('R4','R4'),
('R5','R5');
/*!40000 ALTER TABLE `ruang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `savsoft_options`
--

DROP TABLE IF EXISTS `savsoft_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `savsoft_options` (
  `oid` int(11) NOT NULL AUTO_INCREMENT,
  `qid` int(11) NOT NULL,
  `q_option` text NOT NULL,
  `q_option_match` varchar(1000) DEFAULT NULL,
  `score` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`oid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `savsoft_options`
--

LOCK TABLES `savsoft_options` WRITE;
/*!40000 ALTER TABLE `savsoft_options` DISABLE KEYS */;
/*!40000 ALTER TABLE `savsoft_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `savsoft_qbank`
--

DROP TABLE IF EXISTS `savsoft_qbank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `savsoft_qbank` (
  `qid` int(11) NOT NULL AUTO_INCREMENT,
  `question_type` varchar(100) NOT NULL DEFAULT 'Multiple Choice Single Answer',
  `question` text NOT NULL,
  `description` text NOT NULL,
  `cid` int(11) NOT NULL,
  `lid` int(11) NOT NULL,
  `no_time_served` int(11) NOT NULL DEFAULT 0,
  `no_time_corrected` int(11) NOT NULL DEFAULT 0,
  `no_time_incorrected` int(11) NOT NULL DEFAULT 0,
  `no_time_unattempted` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`qid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `savsoft_qbank`
--

LOCK TABLES `savsoft_qbank` WRITE;
/*!40000 ALTER TABLE `savsoft_qbank` DISABLE KEYS */;
/*!40000 ALTER TABLE `savsoft_qbank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `semester`
--

DROP TABLE IF EXISTS `semester`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `semester` (
  `semester_id` varchar(5) NOT NULL,
  `tahun_ajaran_id` varchar(4) NOT NULL,
  `nama_semester` varchar(50) NOT NULL,
  `semester` int(1) NOT NULL,
  `periode_aktif` enum('1','0') NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  PRIMARY KEY (`semester_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `semester`
--

LOCK TABLES `semester` WRITE;
/*!40000 ALTER TABLE `semester` DISABLE KEYS */;
/*!40000 ALTER TABLE `semester` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `server`
--

DROP TABLE IF EXISTS `server`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `server` (
  `kode_server` varchar(20) NOT NULL,
  `nama_server` varchar(30) NOT NULL,
  `status` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `server`
--

LOCK TABLES `server` WRITE;
/*!40000 ALTER TABLE `server` DISABLE KEYS */;
INSERT INTO `server` VALUES
('ONLINE','ONLINE','aktif'),
('SR01','SR01','aktif'),
('ONLINE','ONLINE','aktif'),
('SR01','SR01','aktif');
/*!40000 ALTER TABLE `server` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sesi`
--

DROP TABLE IF EXISTS `sesi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sesi` (
  `kode_sesi` varchar(10) NOT NULL,
  `nama_sesi` varchar(30) NOT NULL,
  PRIMARY KEY (`kode_sesi`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sesi`
--

LOCK TABLES `sesi` WRITE;
/*!40000 ALTER TABLE `sesi` DISABLE KEYS */;
INSERT INTO `sesi` VALUES
('1','1');
/*!40000 ALTER TABLE `sesi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `session`
--

DROP TABLE IF EXISTS `session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `session` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `session_time` varchar(10) NOT NULL,
  `session_hash` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `session`
--

LOCK TABLES `session` WRITE;
/*!40000 ALTER TABLE `session` DISABLE KEYS */;
INSERT INTO `session` VALUES
(1,'','');
/*!40000 ALTER TABLE `session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `setting`
--

DROP TABLE IF EXISTS `setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `setting` (
  `id_setting` int(11) NOT NULL AUTO_INCREMENT,
  `aplikasi` varchar(100) DEFAULT NULL,
  `kode_sekolah` varchar(10) DEFAULT NULL,
  `sekolah` varchar(50) DEFAULT NULL,
  `jenjang` varchar(5) DEFAULT NULL,
  `kepsek` varchar(50) DEFAULT NULL,
  `nip` varchar(30) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `kecamatan` varchar(50) DEFAULT NULL,
  `kota` varchar(30) DEFAULT NULL,
  `telp` varchar(20) DEFAULT NULL,
  `fax` varchar(20) DEFAULT NULL,
  `web` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `logo` text DEFAULT NULL,
  `header` text DEFAULT NULL,
  `header_kartu` text DEFAULT NULL,
  `nama_ujian` text DEFAULT NULL,
  `versi` varchar(10) DEFAULT NULL,
  `ip_server` varchar(100) DEFAULT NULL,
  `waktu` varchar(50) DEFAULT NULL,
  `server` varchar(50) DEFAULT NULL,
  `id_server` varchar(50) DEFAULT NULL,
  `url_host` varchar(50) DEFAULT NULL,
  `token_api` varchar(50) DEFAULT NULL,
  `sekolah_id` varchar(50) DEFAULT NULL,
  `npsn` varchar(10) DEFAULT NULL,
  `db_versi` varchar(10) DEFAULT NULL,
  `bc` varchar(50) NOT NULL,
  PRIMARY KEY (`id_setting`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `setting`
--

LOCK TABLES `setting` WRITE;
/*!40000 ALTER TABLE `setting` DISABLE KEYS */;
INSERT INTO `setting` VALUES
(1,'CANDY SCHOOL','K0248','MTS ASSAHILIYAH','SMP','TITIN SUTARSIH S.Pd.I','-','Kp. cibarengkok<br />\r\n','cidadap                                        ','sukabumi','085862946152','021 95878050','smkhsagung.com','candycbt@gmail.com','dist/img/logo47.png','ASESMEN SUMATIF AKHIR SEMESTER<br />\r\nTAHUN PELAJARAN 2026/2027','KARTU PESERTA CBT\naaaaaa','ASSESMENT SUMATIF AKHIR SEMESTER','2.9','http://192.168.0.200/candycbt','Asia/Jakarta','pusat','SR01','http://pts.smkhsagung.sch.id/','HO3FIrBYcFUMp0','8cce47df-aae7-4274-83cb-5af3093eab56','69787351','2.9.4','dist/img/bc.jpg');
/*!40000 ALTER TABLE `setting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sinkron`
--

DROP TABLE IF EXISTS `sinkron`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sinkron` (
  `nama_data` varchar(50) NOT NULL,
  `data` varchar(50) DEFAULT NULL,
  `jumlah` varchar(50) DEFAULT NULL,
  `tanggal` varchar(50) DEFAULT NULL,
  `status_sinkron` int(11) DEFAULT NULL,
  PRIMARY KEY (`nama_data`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sinkron`
--

LOCK TABLES `sinkron` WRITE;
/*!40000 ALTER TABLE `sinkron` DISABLE KEYS */;
INSERT INTO `sinkron` VALUES
('DATA1','siswa','','',0),
('DATA2','bank soal','','',0),
('DATA3','soal','','',0),
('DATA4','jadwal','','',0);
/*!40000 ALTER TABLE `sinkron` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `siswa`
--

DROP TABLE IF EXISTS `siswa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `siswa` (
  `id_siswa` int(11) NOT NULL AUTO_INCREMENT,
  `id_kelas` varchar(11) DEFAULT NULL,
  `idpk` varchar(10) DEFAULT NULL,
  `nis` varchar(30) DEFAULT NULL,
  `no_peserta` varchar(30) DEFAULT NULL,
  `nama` varchar(50) DEFAULT NULL,
  `level` varchar(5) DEFAULT NULL,
  `ruang` varchar(10) DEFAULT NULL,
  `sesi` int(2) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `server` varchar(255) DEFAULT NULL,
  `jenis_kelamin` varchar(30) DEFAULT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `agama` varchar(10) DEFAULT NULL,
  `kebutuhan_khusus` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `rt` varchar(5) DEFAULT NULL,
  `rw` varchar(5) DEFAULT NULL,
  `dusun` varchar(100) DEFAULT NULL,
  `kelurahan` varchar(100) DEFAULT NULL,
  `kecamatan` varchar(100) DEFAULT NULL,
  `kode_pos` int(10) DEFAULT NULL,
  `jenis_tinggal` varchar(100) DEFAULT NULL,
  `alat_transportasi` varchar(100) DEFAULT NULL,
  `hp` varchar(15) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `skhun` int(11) DEFAULT NULL,
  `no_kps` varchar(50) DEFAULT NULL,
  `nama_ayah` varchar(150) DEFAULT NULL,
  `tahun_lahir_ayah` int(4) DEFAULT NULL,
  `pendidikan_ayah` varchar(50) DEFAULT NULL,
  `pekerjaan_ayah` varchar(100) DEFAULT NULL,
  `penghasilan_ayah` varchar(100) DEFAULT NULL,
  `nohp_ayah` varchar(15) DEFAULT NULL,
  `nama_ibu` varchar(150) DEFAULT NULL,
  `tahun_lahir_ibu` int(4) DEFAULT NULL,
  `pendidikan_ibu` varchar(50) DEFAULT NULL,
  `pekerjaan_ibu` varchar(100) DEFAULT NULL,
  `penghasilan_ibu` varchar(100) DEFAULT NULL,
  `nohp_ibu` int(15) DEFAULT NULL,
  `nama_wali` varchar(150) DEFAULT NULL,
  `tahun_lahir_wali` int(4) DEFAULT NULL,
  `pendidikan_wali` varchar(50) DEFAULT NULL,
  `pekerjaan_wali` varchar(100) DEFAULT NULL,
  `penghasilan_wali` varchar(50) DEFAULT NULL,
  `angkatan` int(5) DEFAULT NULL,
  `nisn` varchar(50) DEFAULT NULL,
  `peserta_didik_id` varchar(50) DEFAULT NULL,
  `semester_id` varchar(10) DEFAULT NULL,
  `rombongan_belajar_id` varchar(50) DEFAULT NULL,
  `status` varchar(10) DEFAULT 'aktif',
  `online` int(1) DEFAULT 0,
  PRIMARY KEY (`id_siswa`)
) ENGINE=InnoDB AUTO_INCREMENT=148 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `siswa`
--

LOCK TABLES `siswa` WRITE;
/*!40000 ALTER TABLE `siswa` DISABLE KEYS */;
INSERT INTO `siswa` VALUES
(1,'VIIA','semua','0134287437','ASAS202627001','MUHAMAD JIBRAN AL PATIR','VII','R1',1,'ASAS267001','AS26701','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(2,'VIIA','semua','0139325538','ASAS202627002','SITI SALAMAH','VII','R1',1,'ASAS267002','AS26702','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(3,'VIIA','semua','0142183839','ASAS202627003','Ratna Suminar','VII','R1',1,'ASAS267003','AS26703','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(4,'VIIA','semua','0135067481','ASAS202627004','Muhamad Ridwan','VII','R1',1,'ASAS267004','AS26704','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(5,'VIIA','semua','0139876303','ASAS202627005','RESI PUJIANTI','VII','R1',1,'ASAS267005','AS26705','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(6,'VIIA','semua','0131108852','ASAS202627006','AMELIA LISTIA','VII','R1',1,'ASAS267006','AS26706','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(7,'VIIA','semua','3122766499','ASAS202627007','DEDE YUSUP','VII','R1',1,'ASAS267007','AS26707','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(8,'VIIA','semua','0145144755','ASAS202627008','DERIYANA','VII','R1',1,'ASAS267008','AS26708','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(9,'VIIA','semua','0135053514','ASAS202627009','FITRI HOERUNNISA','VII','R1',1,'ASAS267009','AS26709','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(10,'VIIA','semua','0139510758','ASAS202627010','LIA NURAENI','VII','R1',1,'ASAS267010','AS26710','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(11,'VIIA','semua','3132073435','ASAS202627011','Siti Nazwa','VII','R1',1,'ASAS267011','AS26711','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(12,'VIIA','semua','0138932610','ASAS202627012','Hizazul Fikri','VII','R1',1,'ASAS267012','AS26712','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(13,'VIIA','semua','3132913010','ASAS202627013','Muhamad Mufti Diar','VII','R1',1,'ASAS267013','AS26713','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(14,'VIIA','semua','0132108947','ASAS202627014','Akhdan Alzahran','VII','R1',1,'ASAS267014','AS26714','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(15,'VIIA','semua','3135726231','ASAS202627015','NAZWA CHALISA MELODYA','VII','R1',1,'ASAS267015','AS26715','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(16,'VIIA','semua','0141227105','ASAS202627016','Cinta Alya Rahma','VII','R1',1,'ASAS267016','AS26716','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(17,'VIIA','semua','0139325255','ASAS202627017','MUHAMAD NUR ACB','VII','R1',1,'ASAS267017','AS26717','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(18,'VIIA','semua','0142577732','ASAS202627018','DIKA SETIAWAN','VII','R1',1,'ASAS267018','AS26718','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(19,'VIIA','semua','3131704097','ASAS202627019','RAMDANI JULIYANSAH','VII','R1',1,'ASAS267019','AS26719','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(20,'VIIA','semua','0131158403','ASAS202627020','SHILVIYA','VII','R1',1,'ASAS267020','AS26720','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(21,'VIIA','semua','0132972375','ASAS202627021','Aden Moris','VII','R1',1,'ASAS267021','AS26721','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(22,'VIIA','semua','0136591125','ASAS202627022','ALVI AULIA','VII','R1',1,'ASAS267022','AS26722','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(23,'VIIA','semua','0123281037','ASAS202627023','RITA','VII','R1',1,'ASAS267023','AS26723','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(24,'VIIA','semua','3142961829','ASAS202627024','M. FATIR AMAR AS-SHIDIQ','VII','R1',1,'ASAS267024','AS26724','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(25,'VIIA','semua','0127265148','ASAS202627025','MUHAMAD FARHAN MUBAROK','VII','R1',1,'ASAS267025','AS26725','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(26,'VIIA','semua','0137219213','ASAS202627026','IQBAL MAULANA','VII','R1',1,'ASAS267026','AS26726','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(27,'VIIA','semua','3136387663','ASAS202627027','REFALDI YANI','VII','R1',1,'ASAS267027','AS26727','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(28,'VIIA','semua','0149340799','ASAS202627028','FADLA MUHAMMAD ALFIRDAUS','VII','R1',1,'ASAS267028','AS26728','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(29,'VIIA','semua','3145514696','ASAS202627029','Siti Dalfa Hoerunnisa','VII','R1',1,'ASAS267029','AS26729','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(30,'VIIB','semua','0142518262','ASAS202627030','Ahmad Al-Fatoni','VII','R1',1,'ASAS267030','AS26730','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(31,'VIIB','semua','3131308443','ASAS202627031','ALDI SAPUTRA SETIAWAN','VII','R1',1,'ASAS267031','AS26731','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(32,'VIIB','semua','0148807840','ASAS202627032','Daffa Arya Ghozan','VII','R1',1,'ASAS267032','AS26732','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(33,'VIIB','semua','3138420771','ASAS202627033','DINDA AULIA PUTRI','VII','R1',1,'ASAS267033','AS26733','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(34,'VIIB','semua','0136653345','ASAS202627034','HANIFAH AGUSTIN','VII','R1',1,'ASAS267034','AS26734','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(35,'VIIB','semua','3122711908','ASAS202627035','M. ZAKY JAWAHIR TAMIR HUSNI','VII','R1',1,'ASAS267035','AS26735','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(36,'VIIB','semua','0141419534','ASAS202627036','NURSIFA AMALIA','VII','R1',1,'ASAS267036','AS26736','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(37,'VIIB','semua','0143126391','ASAS202627037','Kania Azzahra','VII','R1',1,'ASAS267037','AS26737','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(38,'VIIB','semua','0136379433','ASAS202627038','Wirda Nurul Hikmah','VII','R1',1,'ASAS267038','AS26738','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(39,'VIIB','semua','3124578069','ASAS202627039','Moh. Fadla Alfitrah','VII','R1',1,'ASAS267039','AS26739','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(40,'VIIB','semua','3135277625','ASAS202627040','CHELSIE MAHESAPUTRI','VII','R1',1,'ASAS267040','AS26740','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(41,'VIIB','semua','0138691025','ASAS202627041','Zafira Putri Saepuloh','VII','R1',1,'ASAS267041','AS26741','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(42,'VIIB','semua','0147221411','ASAS202627042','FAHIRA AULIA ULPAH','VII','R1',1,'ASAS267042','AS26742','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(43,'VIIB','semua','0137373214','ASAS202627043','NUR ALIYANI','VII','R1',1,'ASAS267043','AS26743','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(44,'VIIB','semua','3138660349','ASAS202627044','SRI WINDA','VII','R1',1,'ASAS267044','AS26744','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(45,'VIIB','semua','0136951672','ASAS202627045','Rika Naila','VII','R1',1,'ASAS267045','AS26745','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(46,'VIIB','semua','3132682805','ASAS202627046','PUTRI AZKIA SYAUQILA','VII','R1',1,'ASAS267046','AS26746','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(47,'VIIB','semua','0133178419','ASAS202627047','RADITIA MAULANA','VII','R1',1,'ASAS267047','AS26747','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(48,'VIIB','semua','0139117262','ASAS202627048','ADELIA LISTIA','VII','R1',1,'ASAS267048','AS26748','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(49,'VIIB','semua','0143113843','ASAS202627049','DIKA PRATAMA','VII','R1',1,'ASAS267049','AS26749','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(50,'VIIB','semua','3136982410','ASAS202627050','IBNU ADAM','VII','R1',1,'ASAS267050','AS26750','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(51,'VIIB','semua','0145305486','ASAS202627051','MUHAMAD ALPAH PAHREZA','VII','R1',1,'ASAS267051','AS26751','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(52,'VIIB','semua','0131932902','ASAS202627052','MUHAMMAD NUR ABIDAL','VII','R1',1,'ASAS267052','AS26752','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(53,'VIIB','semua','0136561701','ASAS202627053','MUHAMAD REVAN RAMDANI','VII','R1',1,'ASAS267053','AS26753','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(54,'VIIB','semua','0135080832','ASAS202627054','SHEPTIANY PUTRI SENJAYA','VII','R1',1,'ASAS267054','AS26754','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(55,'VIIB','semua','0135472178','ASAS202627055','MUHAMAD HABSAL','VII','R1',1,'ASAS267055','AS26755','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(56,'VIIB','semua','0143757582','ASAS202627056','MOCHAMMAD DZIKRI AL FARUQ','VII','R1',1,'ASAS267056','AS26756','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(57,'VIIB','semua','3137903342','ASAS202627057','SALBILA AZAHRA KANAYA','VII','R1',1,'ASAS267057','AS26757','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(58,'VIIB','semua','0142481113','ASAS202627058','NABILA RAHMADANI','VII','R1',1,'ASAS267058','AS26758','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(59,'VIIB','semua','0138249249','ASAS202627059','Muhamad Rizwan','VII','R1',1,'ASAS267059','AS26759','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(60,'VIIIA','semua','0139848076','ASAS202627060','INSHIRA ZHAINNA BILLQIST','VIII','R2',1,'ASAS267060','AS26760','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(61,'VIIIA','semua','3129697409','ASAS202627061','ADRYYANA RHOZAB','VIII','R2',1,'ASAS267061','AS26761','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(62,'VIIIA','semua','3129940008','ASAS202627062','MUHAMAD RYAN','VIII','R2',1,'ASAS267062','AS26762','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(63,'VIIIA','semua','3119014406','ASAS202627063','MUHAMMAD PAZAR','VIII','R2',1,'ASAS267063','AS26763','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(64,'VIIIA','semua','0121099831','ASAS202627064','SITI RAISYA ARDILA','VIII','R2',1,'ASAS267064','AS26764','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(65,'VIIIA','semua','0126808026','ASAS202627065','CEP ANDRIAN SYAH','VIII','R2',1,'ASAS267065','AS26765','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(66,'VIIIA','semua','0128423614','ASAS202627066','ZANAN MUDOHAR','VIII','R2',1,'ASAS267066','AS26766','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(67,'VIIIA','semua','3138770877','ASAS202627067','KEYSHA NURSIAMI','VIII','R2',1,'ASAS267067','AS26767','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(68,'VIIIA','semua','0134158783','ASAS202627068','VELISIYA ANDINI','VIII','R2',1,'ASAS267068','AS26768','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(69,'VIIIA','semua','3126551562','ASAS202627069','RINA','VIII','R2',1,'ASAS267069','AS26769','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(70,'VIIIA','semua','3134882830','ASAS202627070','RAYINA PUTRI RAHAYU','VIII','R2',1,'ASAS267070','AS26770','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(71,'VIIIA','semua','3123616502','ASAS202627071','DENTI PRITA ASTUTI','VIII','R2',1,'ASAS267071','AS26771','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(72,'VIIIA','semua','3123031939','ASAS202627072','CINDI NURALISAH','VIII','R2',1,'ASAS267072','AS26772','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(73,'VIIIA','semua','3129738558','ASAS202627073','AGUS TAUPIK HIDAYAH','VIII','R2',1,'ASAS267073','AS26773','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(74,'VIIIA','semua','0137800527','ASAS202627074','ZULIA ZIRET','VIII','R2',1,'ASAS267074','AS26774','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(75,'VIIIA','semua','3127704975','ASAS202627075','MUHAMAD PAIZ ARRIDO BILLAH','VIII','R2',1,'ASAS267075','AS26775','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(76,'VIIIA','semua','3124104461','ASAS202627076','DIKA ALAMSAH','VIII','R2',1,'ASAS267076','AS26776','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(77,'VIIIA','semua','3118144847','ASAS202627077','ISA NURWAHID','VIII','R2',1,'ASAS267077','AS26777','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(78,'VIIIA','semua','3121594563','ASAS202627078','SITI YULIANTI','VIII','R2',1,'ASAS267078','AS26778','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(79,'VIIIA','semua','3131546304','ASAS202627079','ISNI','VIII','R2',1,'ASAS267079','AS26779','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(80,'VIIIA','semua','0128563365','ASAS202627080','MUHAMAD FAHMI','VIII','R2',1,'ASAS267080','AS26780','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(81,'VIIIA','semua','3149994581','ASAS202627081','NENG ZAHRATUL AWALIA','VIII','R2',1,'ASAS267081','AS26781','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(82,'VIIIA','semua','3128032142','ASAS202627082','ANIS PURNAMA SARI','VIII','R2',1,'ASAS267082','AS26782','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(83,'VIIIA','semua','0121996916','ASAS202627083','FAUZAN AL FIQRI','VIII','R2',1,'ASAS267083','AS26783','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(84,'VIIIA','semua','0122249665','ASAS202627084','Tita Ariyanti','VIII','R2',1,'ASAS267084','AS26784','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(85,'VIIIB','semua','3123163813','ASAS202627085','MUHAMAD ROBI RUSLIANA','VIII','R3',1,'ASAS267085','AS26785','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(86,'VIIIB','semua','3113620030','ASAS202627086','MUHAMMAD PAZRI','VIII','R3',1,'ASAS267086','AS26786','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(87,'VIIIB','semua','3135836610','ASAS202627087','DEVI FEBRIANI','VIII','R3',1,'ASAS267087','AS26787','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(88,'VIIIB','semua','3125322159','ASAS202627088','ANITA','VIII','R3',1,'ASAS267088','AS26788','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(89,'VIIIB','semua','0134744066','ASAS202627089','SALSABILA NURAENI','VIII','R3',1,'ASAS267089','AS26789','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(90,'VIIIB','semua','0121516952','ASAS202627090','SITI SALWA','VIII','R3',1,'ASAS267090','AS26790','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(91,'VIIIB','semua','3133240858','ASAS202627091','RATNA AULIA','VIII','R3',1,'ASAS267091','AS26791','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(92,'VIIIB','semua','0136387007','ASAS202627092','MUHAMAD NAUFAL MAULANA','VIII','R3',1,'ASAS267092','AS26792','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(93,'VIIIB','semua','0122813289','ASAS202627093','IKHSAN RIZKI YATNA','VIII','R3',1,'ASAS267093','AS26793','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(94,'VIIIB','semua','0124071085','ASAS202627094','FARHAN MUBAROK','VIII','R3',1,'ASAS267094','AS26794','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(95,'VIIIB','semua','3139191759','ASAS202627095','JIHAN PADILAH','VIII','R3',1,'ASAS267095','AS26795','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(96,'VIIIB','semua','3131437656','ASAS202627096','AINUN HASRI SANIAH','VIII','R3',1,'ASAS267096','AS26796','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(97,'VIIIB','semua','0126288439','ASAS202627097','AGUS','VIII','R3',1,'ASAS267097','AS26797','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(98,'VIIIB','semua','0111315959','ASAS202627098','MUHAMAD YUSUP','VIII','R3',1,'ASAS267098','AS26798','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(99,'VIIIB','semua','3127861006','ASAS202627099','REPI ALPIANSAH','VIII','R3',1,'ASAS267099','AS26799','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(100,'VIIIB','semua','0129608118','ASAS202627100','SELA AGUSTINA FIRDAUS','VIII','R3',1,'ASAS267100','AS26800','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(101,'VIIIB','semua','0133085374','ASAS202627101','SITI PATIMAH','VIII','R3',1,'ASAS267101','AS26801','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(102,'VIIIB','semua','0128804482','ASAS202627102','TIARA SAPITRI','VIII','R3',1,'ASAS267102','AS26802','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(103,'VIIIB','semua','3120281640','ASAS202627103','ZAHRA AULIA','VIII','R3',1,'ASAS267103','AS26803','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(104,'VIIIB','semua','0121562107','ASAS202627104','MUHAMAD ARIS SUHENDAR','VIII','R3',1,'ASAS267104','AS26804','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(105,'VIIIB','semua','3138279606','ASAS202627105','HIJUL PADLI','VIII','R3',1,'ASAS267105','AS26805','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(106,'VIIIB','semua','3131428533','ASAS202627106','NISMIAH','VIII','R3',1,'ASAS267106','AS26806','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(107,'IXA','semua','3124398269','ASAS202627107','MUHAMMAD IKHSAN AZHARI','IX','R4',1,'ASAS267107','AS26807','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(108,'IXA','semua','0127336522','ASAS202627108','M.LUTFI MUHARAMATUL HADIANI','IX','R4',1,'ASAS267108','AS26808','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(109,'IXA','semua','0115532115','ASAS202627109','MUHAMAD RAMDAN AGUSTIN','IX','R4',1,'ASAS267109','AS26809','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(110,'IXA','semua','0122417515','ASAS202627110','KEYZIA KIRAN CHOIRUNNISA','IX','R4',1,'ASAS267110','AS26810','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(111,'IXA','semua','0111937434','ASAS202627111','ADEN ABDUL JALIL','IX','R4',1,'ASAS267111','AS26811','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(112,'IXA','semua','3115754776','ASAS202627112','AMELIA','IX','R4',1,'ASAS267112','AS26812','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(113,'IXA','semua','3126930829','ASAS202627113','INTAN AULIYA ROHMAT','IX','R4',1,'ASAS267113','AS26813','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(114,'IXA','semua','3111105462','ASAS202627114','SIFA SALSABILA','IX','R4',1,'ASAS267114','AS26814','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(115,'IXA','semua','3100238494','ASAS202627115','RIKI ARDIANSYAH','IX','R4',1,'ASAS267115','AS26815','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(116,'IXA','semua','0119761292','ASAS202627116','SALPA AL ZAHRA','IX','R4',1,'ASAS267116','AS26816','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(117,'IXA','semua','0129868657','ASAS202627117','NOFIA LARASATI','IX','R4',1,'ASAS267117','AS26817','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(118,'IXA','semua','0105049353','ASAS202627118','RINDU LESTARI','IX','R4',1,'ASAS267118','AS26818','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(119,'IXA','semua','3126607762','ASAS202627119','ALWI FAUZIAN','IX','R4',1,'ASAS267119','AS26819','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(120,'IXA','semua','0118594016','ASAS202627120','EKA PARDAM','IX','R4',1,'ASAS267120','AS26820','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(121,'IXA','semua','0118205691','ASAS202627121','IQBAL SAPUTRA','IX','R4',1,'ASAS267121','AS26821','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(122,'IXA','semua','0107364940','ASAS202627122','MUHAMAD ZAENAL ARIF','IX','R4',1,'ASAS267122','AS26822','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(123,'IXA','semua','0117921826','ASAS202627123','HENDRIANA','IX','R4',1,'ASAS267123','AS26823','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(124,'IXA','semua','0125311135','ASAS202627124','SILPA NURBAYA','IX','R4',1,'ASAS267124','AS26824','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(125,'IXA','semua','0112191777','ASAS202627125','RISKA NOVIANTI','IX','R4',1,'ASAS267125','AS26825','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(126,'IXA','semua','0114506268','ASAS202627126','NUR HASANAH','IX','R4',1,'ASAS267126','AS26826','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(127,'IXA','semua','0124924199','ASAS202627127','SILPA HOERUN NISA','IX','R4',1,'ASAS267127','AS26827','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(128,'IXB','semua','0128987466','ASAS202627128','ADIRAFKI ADITYA','IX','R5',1,'ASAS267128','AS26828','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(129,'IXB','semua','0114088837','ASAS202627129','NAZWA SABILA','IX','R5',1,'ASAS267129','AS26829','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(130,'IXB','semua','0113619404','ASAS202627130','AZKAL MUSYAFA','IX','R5',1,'ASAS267130','AS26830','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(131,'IXB','semua','0127177659','ASAS202627131','FELISA MAULIDA PURNAMA','IX','R5',1,'ASAS267131','AS26831','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(132,'IXB','semua','0115733370','ASAS202627132','SALWA RAMADANI','IX','R5',1,'ASAS267132','AS26832','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(133,'IXB','semua','0127778413','ASAS202627133','SILFANA ANGGRAENI','IX','R5',1,'ASAS267133','AS26833','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(134,'IXB','semua','0113767139','ASAS202627134','SANIA AULIA NURJANI','IX','R5',1,'ASAS267134','AS26834','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(135,'IXB','semua','0116168162','ASAS202627135','SELI APLIANI','IX','R5',1,'ASAS267135','AS26835','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(136,'IXB','semua','3107873386','ASAS202627136','RIYAN','IX','R5',1,'ASAS267136','AS26836','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(137,'IXB','semua','3125952653','ASAS202627137','MUHAMAD RIFALDI','IX','R5',1,'ASAS267137','AS26837','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(138,'IXB','semua','0123067617','ASAS202627138','LIA LEDISTIA','IX','R5',1,'ASAS267138','AS26838','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(139,'IXB','semua','0104898522','ASAS202627139','MAULANA ISHAK','IX','R5',1,'ASAS267139','AS26839','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(140,'IXB','semua','0115171768','ASAS202627140','ALI HAWALUDIN','IX','R5',1,'ASAS267140','AS26840','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(141,'IXB','semua','3125274701','ASAS202627141','NENG SITI ESA NURAENI','IX','R5',1,'ASAS267141','AS26841','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(142,'IXB','semua','0113233727','ASAS202627142','SISKA ARMELIA','IX','R5',1,'ASAS267142','AS26842','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(143,'IXB','semua','0115713550','ASAS202627143','SITI PATIMAH','IX','R5',1,'ASAS267143','AS26843','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(144,'IXB','semua','0126675408','ASAS202627144','NURHASANAH','IX','R5',1,'ASAS267144','AS26844','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(145,'IXB','semua','0111645146','ASAS202627145','PUTRI SRI ANJANI','IX','R5',1,'ASAS267145','AS26845','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(146,'IXB','semua','0129611894','ASAS202627146','IKBAL YUSUP MAULANA','IX','R5',1,'ASAS267146','AS26846','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0),
(147,'IXB','semua','0127328753','ASAS202627147','ULFHI LUTFHIYAH','IX','R5',1,'ASAS267147','AS26847','','SR01',NULL,'',NULL,'ISLAM',NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'aktif',0);
/*!40000 ALTER TABLE `siswa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `soal`
--

DROP TABLE IF EXISTS `soal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `soal` (
  `id_soal` int(11) NOT NULL AUTO_INCREMENT,
  `id_mapel` int(11) NOT NULL,
  `nomor` int(5) DEFAULT NULL,
  `soal` longtext DEFAULT NULL,
  `jenis` int(1) DEFAULT NULL,
  `pilA` longtext DEFAULT NULL,
  `pilB` longtext DEFAULT NULL,
  `pilC` longtext DEFAULT NULL,
  `pilD` longtext DEFAULT NULL,
  `pilE` longtext DEFAULT NULL,
  `jawaban` varchar(1) DEFAULT NULL,
  `file` mediumtext DEFAULT NULL,
  `file1` mediumtext DEFAULT NULL,
  `fileA` mediumtext DEFAULT NULL,
  `fileB` mediumtext DEFAULT NULL,
  `fileC` mediumtext DEFAULT NULL,
  `fileD` mediumtext DEFAULT NULL,
  `fileE` mediumtext DEFAULT NULL,
  PRIMARY KEY (`id_soal`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `soal`
--

LOCK TABLES `soal` WRITE;
/*!40000 ALTER TABLE `soal` DISABLE KEYS */;
INSERT INTO `soal` VALUES
(1,1,1,'Apakah pengertian dari Control Panel Hosting dalam administrasi sistem jaringan dan pengelolaan server web?',1,'Protokol pengiriman berkas terenkripsi yang digunakan untuk mengunggah skrip situs web ke server','Perangkat lunak antarmuka grafis berbasis web untuk mengelola layanan hosting, domain, basis data, dan surel','Perangkat keras jaringan yang menghubungkan komputer klien lokal menuju jaringan internet publik','Layanan penyimpanan awan yang menyinkronkan berkas dokumen pengguna di berbagai perangkat','Sistem operasi inti yang menjalankan seluruh proses perangkat keras pada server fisik','B','','','','','','',''),
(2,1,2,'Fungsi utama manakah yang paling tepat menggambarkan peran Control Panel Hosting bagi administrator server atau pemilik situs web?',1,'Menggantikan fungsi router dalam membagi alamat IP dinamis kepada perangkat di jaringan lokal','Meningkatkan kapasitas memori RAM fisik pada server secara otomatis saat trafik meningkat','Mempermudah pembuatan akun surel, pengelolaan basis data MySQL, manajemen berkas, dan pengaturan DNS secara terpusat','Mengatur jalur routing antar sistem otonom pada jaringan tulang punggung internet','Menghapus seluruh cadangan data server secara berkala agar ruang penyimpanan tidak penuh','C','','','','','','',''),
(3,1,3,'Bagaimanakah perbedaan mendasar antara Control Panel Hosting berlisensi komersial dan Control Panel Hosting open-source?',1,'Control Panel komersial hanya berjalan di Windows sedangkan open-source khusus untuk router MikroTik','Control Panel komersial tidak mendukung manajemen basis data sedangkan open-source khusus untuk DNS','Control Panel komersial selalu gratis untuk selamanya sedangkan open-source mewajibkan biaya per domain','Control Panel komersial umumnya berbayar dengan dukungan resmi penuh sedangkan open-source gratis dan fleksibel dimodifikasi','Control Panel komersial hanya digunakan pada shared hosting sedangkan open-source khusus dedicated server','D','','','','','','',''),
(4,1,4,'Perangkat lunak manakah yang termasuk contoh Control Panel Hosting yang umum digunakan untuk mengelola server web berbasis Linux?',1,'Winbox, MikroTik RouterOS, Cisco IOS, dan FortiOS','Adobe Photoshop, CorelDRAW, Figma, dan Blender','Microsoft Word, Excel, PowerPoint, dan LibreOffice','MySQL Workbench, pgAdmin, HeidiSQL, dan DBeaver','cPanel, WebHost Manager (WHM), aaPanel, dan CyberPanel','E','','','','','','',''),
(5,1,5,'Apakah perbedaan peran utama antara WebHost Manager (WHM) dan cPanel pada pengelolaan server hosting?',1,'WHM digunakan untuk mengelola level server dan membuat akun cPanel sedangkan cPanel mengelola satu akun hosting','WHM khusus untuk mengatur antarmuka pengguna akhir sedangkan cPanel mengatur kernel Linux','WHM hanya berfungsi sebagai server surel sedangkan cPanel berfungsi sebagai server basis data','WHM mengatur perangkat keras fisik server sedangkan cPanel mengatur kabel jaringan lokal','WHM digunakan untuk mengedit kode PHP sedangkan cPanel digunakan untuk mengompilasi kernel','A','','','','','','',''),
(6,1,6,'Apakah fungsi dari fitur File Manager yang tersedia di dalam antarmuka Control Panel Hosting berbasis web?',1,'Membagi lebar pita jaringan secara merata kepada seluruh komputer klien di kelas','Mengelola, mengunggah, mengekstrak, dan menyunting berkas situs web langsung melalui peramban','Memantau suhu prosesor dan kecepatan kipas pendingin pada perangkat keras server','Mengatur tabel routing statis menuju jaringan internet eksternal pada router','Membuat cadangan konfigurasi firewall pada perangkat jaringan lokal','B','','','','','','',''),
(7,1,7,'Mengapakah fitur DNS Zone Editor pada Control Panel Hosting penting saat menghubungkan domain ke server hosting?',1,'Karena fitur tersebut mempercepat kecepatan baca tulis cakram penyimpanan SSD pada server','Karena fitur tersebut mengamankan koneksi SSH menggunakan kunci kriptografi asimetris','Karena fitur tersebut memungkinkan pengaturan record seperti A, CNAME, MX, dan TXT untuk mengarahkan domain','Karena fitur tersebut membatasi jumlah pengunjung situs web pada jam tertentu','Karena fitur tersebut menggandakan kapasitas penyimpanan server secara otomatis','C','','','','','','',''),
(8,1,8,'Apakah langkah yang harus dilakukan pada Control Panel Hosting agar aplikasi web berbasis PHP dan MySQL dapat terhubung ke basis data?',1,'Menghapus seluruh direktori public_html agar server memuat ulang konfigurasi web','Menonaktifkan layanan HTTP dan HTTPS pada pengaturan keamanan server','Mengubah alamat IP publik server menjadi alamat IP privat kelas C','Membuat basis data baru, membuat pengguna basis data, menetapkan kata sandi, dan memberi hak akses','Menghapus seluruh catatan DNS record pada zona domain utama','D','','','','','','',''),
(9,1,9,'Bagaimanakah peran fitur SSL/TLS pada Control Panel Hosting dalam melindungi komunikasi antara peramban pengguna dan server web?',1,'Meningkatkan kapasitas penyimpanan basis data tanpa memerlukan ruang cakram tambahan','Mempercepat proses kompilasi skrip HTML statis pada sisi peramban pengguna','Menghapus seluruh iklan yang muncul pada halaman situs web secara otomatis','Membagi beban koneksi ke beberapa alamat IP lokal di jaringan sekolah','Mengenkripsi data yang dikirimkan antara klien dan server sehingga komunikasi berjalan melalui HTTPS yang aman','E','','','','','','',''),
(10,1,10,'Apakah kegunaan utama fitur Cron Jobs yang terdapat pada Control Panel Hosting dalam administrasi aplikasi web?',1,'Menjalankan perintah atau skrip secara terjadwal dan otomatis pada waktu atau interval tertentu','Memantau daftar perangkat yang terhubung ke jaringan nirkabel secara langsung','Menyunting tampilan tema grafis situs web secara seret dan lepas','Mengganti alamat IP server apabila terjadi gangguan pada penyedia layanan','Memperbaiki kerusakan fisik pada sektor cakram keras server','A','','','','','','',''),
(11,1,11,'Mengapakah memasang Control Panel Hosting berat pada server berspesifikasi RAM kecil dapat menurunkan kinerja aplikasi web secara signifikan?',1,'Karena Control Panel secara otomatis membatasi kecepatan prosesor hingga setengah kapasitas','Karena layanan panel, web server, basis data, dan surel berjalan bersamaan memperebutkan memori','Karena aplikasi web tidak dapat dijalankan apabila server memiliki layanan antarmuka grafis','Karena koneksi jaringan eksternal akan terputus setiap kali panel dibuka','Karena seluruh berkas sistem operasi akan terhapus saat proses instalasi','B','','','','','','',''),
(12,1,12,'Tindakan pengamanan manakah yang paling tepat diterapkan untuk melindungi halaman login Control Panel Hosting dari upaya peretasan?',1,'Menonaktifkan seluruh fitur keamanan agar proses login berlangsung lebih cepat','Membuka seluruh port akses administratif ke jaringan publik tanpa pembatasan','Menggunakan kata sandi kuat, mengaktifkan autentikasi dua faktor, membatasi IP akses, dan memakai HTTPS','Menyimpan kredensial administrator secara terbuka di dalam direktori publik','Menghapus seluruh akun pengguna termasuk akun administrator utama','C','','','','','','',''),
(13,1,13,'Apakah yang dimaksud dengan Shared Hosting Server dalam layanan hosting situs web?',1,'Layanan hosting yang menyediakan satu komputer fisik khusus untuk satu pelanggan tunggal','Layanan penyewaan ruang penyimpanan lokal di dalam komputer pribadi tanpa koneksi jaringan','Layanan jaringan virtual privat untuk menghubungkan dua kantor cabang secara aman','Layanan hosting di mana banyak situs web dari berbagai pengguna berbagi satu server fisik dan sumber dayanya','Layanan pendaftaran nama domain tanpa menyertakan ruang penyimpanan berkas','D','','','','','','',''),
(14,1,14,'Keunggulan utama manakah yang membuat Shared Hosting Server banyak dipilih untuk situs web skala kecil, portofolio, atau blog?',1,'Kapasitas sumber daya server terjamin sepenuhnya tanpa berbagi dengan pengguna lain','Memiliki akses root penuh untuk mengubah konfigurasi kernel sistem operasi server','Dapat menampung lalu lintas jutaan pengunjung serentak tanpa batas sumber daya','Bebas dari pengaruh aktivitas pengguna lain pada server yang sama','Biaya relatif murah, mudah dikelola lewat Control Panel, dan pemeliharaan server ditangani penyedia','E','','','','','','',''),
(15,1,15,'Apakah kelemahan utama dari Shared Hosting Server apabila salah satu situs web tetangga mengalami lonjakan trafik yang sangat tinggi?',1,'Sumber daya CPU, RAM, dan I/O server bersama dapat terbebani sehingga memengaruhi situs lain','Alamat IP publik server akan berubah secara permanen menjadi alamat IP privat','Seluruh data situs web pada server tersebut akan terhapus secara otomatis','Koneksi internet pada komputer klien di rumah akan ikut terputus','Lisensi nama domain akan dibatalkan oleh registrar secara sepihak','A','','','','','','',''),
(16,1,16,'Mengapakah pengguna pada layanan Shared Hosting Server umumnya tidak diberikan akses root penuh ke sistem operasi server?',1,'Karena sistem operasi pada Shared Hosting tidak memiliki akun administrator','Karena akses root dapat membahayakan stabilitas dan keamanan akun pengguna lain di server yang sama','Karena akses root hanya tersedia untuk perangkat jaringan nirkabel','Karena pengguna Shared Hosting tidak dapat mengunggah berkas situs web','Karena akses root hanya digunakan untuk menghapus basis data','B','','','','','','',''),
(17,1,17,'Bagaimanakah peran teknologi isolasi akun seperti CloudLinux pada lingkungan Shared Hosting Server?',1,'Menggabungkan beberapa server fisik terpisah menjadi satu cakram penyimpanan tunggal','Menerjemahkan nama domain menjadi alamat IP tanpa menggunakan server DNS','Membatasi penggunaan sumber daya per akun pengguna agar satu akun tidak menghabiskan seluruh server','Mengganti sistem operasi server menjadi sistem operasi perangkat seluler','Menghapus seluruh berkas log akses pengunjung setiap lima menit','C','','','','','','',''),
(18,1,18,'Skenario manakah yang paling tepat menggunakan Shared Hosting Server dibandingkan menyewa server mandiri?',1,'Aplikasi keuangan skala besar dengan kebutuhan kepatuhan regulasi ketat dan beban trafik tinggi','Layanan streaming video berskala nasional yang memerlukan konfigurasi jaringan khusus','Sistem basis data raksasa yang menuntut alokasi memori ratusan gigabita eksklusif','Situs profil sekolah atau UKM dengan trafik menengah yang ingin pengelolaan praktis dan biaya hemat','Pengujian perangkat lunak virtualisasi berlapis dengan akses kernel penuh','D','','','','','','',''),
(19,1,19,'Apa risiko yang dapat muncul apabila satu situs web pada Shared Hosting Server digunakan untuk mengirim surel spam massal?',1,'Seluruh situs web pada server tersebut akan otomatis berpindah ke dedicated server','Kecepatan prosesor server akan meningkat dua kali lipat secara otomatis','Pengguna lain tidak dapat lagi mengakses peramban web di perangkat mereka','Struktur direktori situs web lain akan berubah menjadi berkas terkompresi','Alamat IP bersama server berisiko masuk daftar hitam sehingga pengiriman surel situs lain terganggu','E','','','','','','',''),
(20,1,20,'Mengapakah situs web pada Shared Hosting Server sering menampilkan galat 503 atau melambat saat terjadi lonjakan proses PHP serentak?',1,'Karena batas proses serentak atau limit sumber daya akun pada server bersama telah tercapai','Karena peramban web pengguna tidak mendukung protokol TCP/IP versi empat','Karena kabel serat optik antar benua mengalami kerusakan permanen','Karena server web otomatis mematikan seluruh layanan DNS domain','Karena kapasitas hard disk komputer klien sudah penuh terpakai','A','','','','','','',''),
(21,1,21,'Apakah pengertian dari Virtual Private Server (VPS) dalam teknologi virtualisasi server?',1,'Perangkat keras komputer meja biasa yang diletakkan di ruang kelas tanpa sistem operasi','Server virtual terisolasi yang berjalan di atas server fisik menggunakan hypervisor dengan sumber daya teralokasi','Layanan penyimpanan berkas sementara di memori RAM tanpa media penyimpanan permanen','Jaringan kabel lokal yang menghubungkan printer dengan beberapa komputer siswa','Protokol pengiriman paket suara secara langsung melalui jaringan telepon','B','','','','','','',''),
(22,1,22,'Apakah fungsi utama hypervisor dalam membangun dan menjalankan beberapa instans Virtual Private Server pada satu mesin fisik?',1,'Menghubungkan perangkat keras server langsung ke jaringan satelit komunikasi','Menyunting kode sumber halaman web secara otomatis saat diakses pengunjung','Membagi dan mengelola sumber daya perangkat keras fisik agar dapat dijalankan oleh beberapa mesin virtual','Mengganti nama domain situs web menjadi alamat IP lokal secara acak','Menghapus seluruh berkas cadangan sistem operasi sebelum proses boot','C','','','','','','',''),
(23,1,23,'Apakah perbedaan utama antara VPS berbasis KVM (full virtualization) dan VPS berbasis container (seperti LXC/OpenVZ)?',1,'KVM tidak mendukung sistem operasi Linux sedangkan container tidak mendukung jaringan','KVM hanya berjalan tanpa alamat IP sedangkan container tidak memiliki penyimpanan','KVM membatasi akses root sedangkan container melarang instalasi paket perangkat lunak','KVM menjalankan kernel terpisah per mesin virtual sedangkan container berbagi kernel host','KVM hanya digunakan untuk pengujian lokal sedangkan container khusus perangkat keras','D','','','','','','',''),
(24,1,24,'Hak akses apakah yang umumnya dimiliki administrator pada layanan Virtual Private Server (VPS)?',1,'Hanya akses unggah berkas melalui antarmuka web tanpa izin menginstal layanan','Hanya akses baca berkas log tanpa hak mengubah konfigurasi sistem','Tidak memiliki akses sistem sama sekali karena dikelola penuh oleh pengguna lain','Hanya dapat mengakses pengaturan tampilan tema pada satu aplikasi web','Akses root atau administrator penuh untuk menginstal paket, mengonfigurasi layanan, dan mengatur firewall','E','','','','','','',''),
(25,1,25,'Keunggulan manakah yang membedakan VPS dari Shared Hosting Server dalam hal kebebasan konfigurasi dan kestabilan sumber daya?',1,'Sumber daya RAM dan vCPU teralokasi lebih terjamin serta bebas menginstal layanan kustom','Biaya sewa selalu lebih murah daripada shared hosting paling dasar','Tidak memerlukan pengetahuan administrasi sistem operasi sama sekali','Menyediakan ruang penyimpanan tak terbatas tanpa batas kuota fisik','Menghilangkan kebutuhan konfigurasi keamanan jaringan dan pembaruan paket','A','','','','','','',''),
(26,1,26,'Apakah manfaat utama fitur snapshot pada pengelolaan Virtual Private Server sebelum melakukan pembaruan sistem besar?',1,'Menambah kapasitas memori fisik server secara permanen tanpa biaya tambahan','Merekam kondisi keadaan VPS pada titik waktu tertentu agar mudah dipulihkan jika terjadi kesalahan','Mengganti alamat IP publik VPS secara otomatis setiap jam','Menghapus seluruh konfigurasi firewall agar semua port terbuka','Mengompresi ukuran seluruh berkas multimedia menjadi format teks','B','','','','','','',''),
(27,1,27,'Mengapakah protokol SSH digunakan secara luas oleh administrator untuk mengelola VPS berbasis Linux dari jarak jauh?',1,'Karena SSH menggantikan fungsi web server Apache dan Nginx dalam melayani halaman web','Karena SSH mengubah alamat IP publik menjadi alamat IP privat secara otomatis','Karena SSH menyediakan saluran komunikasi terenkripsi yang aman untuk menjalankan perintah terminal jarak jauh','Karena SSH mempercepat kecepatan unduh berkas tanpa memerlukan koneksi jaringan','Karena SSH menghapus seluruh aturan keamanan pada sistem operasi server','C','','','','','','',''),
(28,1,28,'Apa akibat yang dapat terjadi apabila penyedia layanan melakukan overselling sumber daya fisik pada node VPS secara berlebihan?',1,'Setiap VPS akan mendapatkan kapasitas memori dua kali lipat dari paket yang dibeli','Sistem operasi guest pada VPS akan berubah menjadi sistem operasi router','Seluruh port jaringan pada server fisik akan tertutup secara otomatis','Performa I/O dan CPU pada VPS dapat menurun saat banyak mesin virtual aktif bersamaan','Pengguna VPS tidak dapat lagi mengakses layanan basis data lokal','D','','','','','','',''),
(29,1,29,'Faktor apakah yang paling tepat dipertimbangkan saat menentukan spesifikasi vCPU, RAM, dan penyimpanan NVMe pada sebuah VPS?',1,'Warna casing server rack di pusat data dan merek kabel daya','Jumlah kursi di ruang laboratorium komputer sekolah','Jenis sistem operasi pada ponsel pintar milik siswa','Ukuran font pada editor teks yang digunakan administrator','Beban kerja aplikasi, jumlah koneksi serentak, kebutuhan basis data, serta anggaran operasional','E','','','','','','',''),
(30,1,30,'Apakah langkah pemulihan yang paling tepat ketika aturan firewall pada VPS tidak sengaja memblokir port SSH utama?',1,'Menggunakan konsol out-of-band atau VNC/web console dari panel penyedia VPS untuk memperbaiki aturan','Menghapus seluruh data pada server fisik dan menghentikan langganan domain','Memindahkan kabel jaringan dari port satu ke port dua pada komputer klien','Menunggu selama tujuh hari agar aturan firewall terhapus dengan sendirinya','Mengganti resolusi layar monitor pada komputer administrator lokal','A','','','','','','',''),
(31,1,31,'Apakah pengertian dari Dedicated Hosting Server dalam infrastruktur server dan layanan hosting?',1,'Layanan berbagai situs web berbagi satu komputer meja di jaringan lokal','Layanan penyewaan satu server fisik utuh yang didedikasikan sepenuhnya untuk satu pelanggan saja','Layanan pengiriman surel gratis tanpa menggunakan nama domain sendiri','Layanan berbagi berkas peer-to-peer antar komputer di satu ruangan','Layanan pencadangan data sementara pada diska lepas USB','B','','','','','','',''),
(32,1,32,'Karakteristik manakah yang menjadi ciri khas utama dari sebuah Dedicated Hosting Server?',1,'Berbagi sumber daya prosesor dan memori secara ketat dengan puluhan akun pelanggan lain','Hanya dapat diakses melalui jaringan lokal tanpa koneksi ke internet publik','Seluruh sumber daya perangkat keras fisik seperti prosesor, RAM, dan penyimpanan dipakai eksklusif','Tidak memiliki sistem operasi dan hanya berfungsi sebagai penstabil tegangan','Memiliki kapasitas penyimpanan terbatas hanya untuk berkas teks sederhana','C','','','','','','',''),
(33,1,33,'Keunggulan manakah yang paling menonjol pada Dedicated Hosting Server dibandingkan VPS dan Shared Hosting?',1,'Biaya sewa paling murah dibandingkan seluruh jenis layanan hosting yang ada','Tidak memerlukan rak server, daya listrik, maupun pendinginan di pusat data','Dapat berjalan tanpa sistem operasi maupun konfigurasi jaringan','Performa maksimal konsisten tanpa berbagi perangkat keras fisik serta kontrol penuh tingkat perangkat keras','Selalu dikelola gratis oleh pengguna lain di jaringan yang sama','D','','','','','','',''),
(34,1,34,'Apakah kekurangan utama dari penggunaan Dedicated Hosting Server bagi organisasi kecil atau proyek rintisan?',1,'Tidak mendukung penggunaan sistem operasi Linux maupun Windows Server','Membatasi jumlah alamat IP publik hanya satu alamat untuk selamanya','Tidak dapat menjalankan aplikasi web maupun layanan basis data','Menghapus seluruh data secara otomatis setiap akhir bulan','Biaya sewa tinggi serta membutuhkan keahlian administrasi dan pemeliharaan server yang lebih besar','E','','','','','','',''),
(35,1,35,'Apakah fungsi utama fitur IPMI atau iDRAC pada Dedicated Hosting Server dalam administrasi jarak jauh?',1,'Mengelola daya, konsol jarak jauh, dan status perangkat keras server meskipun sistem operasi bermasalah','Membagi lebar pita jaringan nirkabel kepada perangkat pengguna di ruang kelas','Mengganti nama domain situs web secara otomatis setiap hari','Menyunting berkas HTML pada halaman depan situs web pelanggan','Mengatur jadwal pembersihan virus pada komputer klien','A','','','','','','',''),
(36,1,36,'Apakah perbedaan mendasar antara layanan Dedicated Hosting Server dan layanan Colocation Server?',1,'Pada dedicated hosting perangkat milik pelanggan sedangkan pada colocation disewakan penyedia','Pada dedicated hosting server disewakan oleh penyedia sedangkan pada colocation perangkat milik pelanggan','Pada dedicated hosting hanya melayani surel sedangkan pada colocation hanya melayani DNS','Pada dedicated hosting tidak memakai jaringan internet sedangkan pada colocation memakai kabel telepon','Pada dedicated hosting tidak ada cakram penyimpanan sedangkan pada colocation tidak ada prosesor','B','','','','','','',''),
(37,1,37,'Mengapakah konfigurasi RAID sering diterapkan pada susunan cakram penyimpanan di Dedicated Hosting Server?',1,'Untuk mengurangi jumlah port jaringan pada kartu antarmuka server','Untuk menonaktifkan sistem pendingin pada ruang rak server','Untuk meningkatkan redundansi toleransi kesalahan atau meningkatkan kinerja baca tulis data','Untuk mengubah alamat IP publik menjadi alamat IP lokal','Untuk menghapus seluruh berkas sistem secara berkala','C','','','','','','',''),
(38,1,38,'Kondisi manakah yang paling tepat mendorong sebuah instansi atau perusahaan memilih Dedicated Hosting Server?',1,'Situs blog pribadi sederhana dengan kunjungan beberapa orang setiap hari','Halaman tugas sekolah statis yang hanya berisi teks dan satu gambar','Kebutuhan pengujian antarmuka grafis ringan dengan anggaran minimal','Aplikasi bertrafik sangat tinggi, pemrosesan data berat, keamanan ketat, atau kebutuhan kustomisasi penuh','Penyimpanan catatan pribadi harian tanpa akses jaringan','D','','','','','','',''),
(39,1,39,'Bagaimanakah urutan tingkat skalabilitas dan isolasi sumber daya dari terendah ke tertinggi pada ketiga layanan berikut?',1,'Dedicated Hosting Server, kemudian Shared Hosting, lalu Virtual Private Server (VPS)','Virtual Private Server (VPS), kemudian Shared Hosting, lalu Dedicated Hosting Server','Dedicated Hosting Server, kemudian Virtual Private Server (VPS), lalu Shared Hosting','Shared Hosting, kemudian Dedicated Hosting Server, lalu Virtual Private Server (VPS)','Shared Hosting, kemudian Virtual Private Server (VPS), lalu Dedicated Hosting Server','E','','','','','','',''),
(40,1,40,'Apa risiko utama yang dihadapi Dedicated Hosting Server apabila menggunakan satu cakram penyimpanan tunggal tanpa RAID dan tanpa cadangan?',1,'Kehilangan data dan penghentian layanan apabila cakram penyimpanan mengalami kerusakan fisik','Kecepatan prosesor meningkat drastis hingga melampaui batas spesifikasi pabrik','Seluruh pengguna internet akan otomatis memiliki hak akses root ke server','Kapasitas memori RAM akan bertambah dua kali lipat secara spontan','Alamat IP server akan berpindah ke penyedia layanan lain secara otomatis','A','','','','','','',''),
(41,1,41,'Faktor apakah yang paling tepat dipertimbangkan administrator saat memilih Control Panel Hosting untuk server Linux?',1,'Warna tema antarmuka login dan jenis suara notifikasi sistem','Kompatibilitas sistem operasi, konsumsi sumber daya memori, fitur keamanan, serta model lisensi','Jumlah kursi di ruang praktik dan merek proyektor kelas','Kapasitas baterai laptop teknisi dan panjang kabel HDMI','Kecepatan ketikan administrator saat memasukkan perintah','B','','','','','','',''),
(42,1,42,'Apakah penyebab umum situs web menampilkan halaman bawaan server atau Control Panel setelah berkas aplikasi diunggah?',1,'Kabel jaringan pada komputer klien terlepas dari port ethernet','Layar monitor pada komputer siswa mengalami kerusakan piksel','Berkas aplikasi belum ditempatkan pada direktori root web yang sesuai atau indeks belum terbaca','Sistem operasi pada laptop teknisi memerlukan pembaruan driver','Kapasitas penyimpanan pada ponsel pintar pengguna penuh','C','','','','','','',''),
(43,1,43,'Langkah optimasi manakah yang paling efektif dilakukan pengelola situs web pada Shared Hosting Server agar tetap responsif?',1,'Menonaktifkan seluruh sistem keamanan dan membuka semua direktori publik','Menghapus seluruh berkas konfigurasi aplikasi web secara acak','Menggandakan jumlah plugin tidak terpakai agar fitur bertambah','Mengoptimalkan kueri basis data, mengaktifkan caching, mengompresi gambar, dan membatasi plugin berat','Menjalankan proses skrip berat secara terus-menerus tanpa jeda','D','','','','','','',''),
(44,1,44,'Sinyal teknis manakah yang menunjukkan bahwa sebuah situs web sudah saatnya bermigrasi dari Shared Hosting ke VPS?',1,'Kecepatan akses internet di rumah meningkat setelah mengganti paket ISP','Pengunjung situs web turun menjadi nol selama beberapa bulan berturut-turut','Administrator ingin menghindari pengaturan firewall dan manajemen server','Anggaran operasional dialokasikan seluruhnya untuk membeli alat tulis','Sering melampaui batas RAM/CPU/proses serentak atau membutuhkan instalasi modul server khusus','E','','','','','','',''),
(45,1,45,'Mengapakah konfigurasi firewall seperti UFW atau iptables sangat penting pada VPS yang memiliki alamat IP publik langsung?',1,'Untuk membatasi akses port yang tidak perlu dan melindungi layanan seperti SSH dan basis data','Untuk mempercepat putaran piringan cakram keras mekanis di server','Untuk mengubah sistem operasi VPS menjadi sistem operasi jaringan','Untuk menggantikan fungsi nama domain pada sistem DNS publik','Untuk menghapus seluruh berkas cadangan secara otomatis','A','','','','','','',''),
(46,1,46,'Apa dampak teknis yang sering muncul apabila ruang penyimpanan pada VPS mencapai seratus persen penuh?',1,'Kapasitas memori RAM akan otomatis bertambah menjadi dua kali lipat','Layanan basis data, web server, atau proses penulisan log dapat gagal berjalan atau berhenti','Kecepatan prosesor akan meningkat karena data tidak lagi ditulis','Seluruh port jaringan akan terbuka lebar tanpa autentikasi','Situs web akan otomatis berpindah ke server fisik baru','B','','','','','','',''),
(47,1,47,'Strategi manakah yang paling tepat untuk menjaga ketersediaan layanan pada Dedicated Hosting Server saat pemeliharaan terjadwal?',1,'Mematikan server secara mendadak saat jam sibuk tanpa pemberitahuan','Menghapus seluruh cadangan data sebelum melakukan perubahan sistem','Menjadwalkan pemeliharaan di luar jam puncak, menyiapkan cadangan data, dan menguji pemulihan','Membiarkan layanan berjalan tanpa pembaruan keamanan sama sekali','Mengabaikan peringatan kesehatan perangkat keras dari sistem pemantauan','C','','','','','','',''),
(48,1,48,'Kesimpulan manakah yang paling tepat mengenai hubungan antara biaya, performa, dan kompleksitas pada Shared Hosting, VPS, dan Dedicated Hosting?',1,'Semakin rendah biaya sewa, semakin tinggi isolasi perangkat keras fisik dan akses root penuh','Dedicated hosting selalu lebih murah dan lebih mudah dikelola daripada shared hosting','Shared hosting memberikan kontrol tingkat perangkat keras paling luas dibanding dedicated hosting','Semakin tinggi kontrol dan performa dedikasi perangkat keras, semakin besar biaya serta tanggung jawab kelola','Kompleksitas pengelolaan menurun drastis saat beralih ke server fisik dedikasi penuh','D','','','','','','',''),
(49,1,49,'Pertimbangan utama manakah yang paling tepat saat memilih sistem operasi Linux seperti Ubuntu atau Debian untuk sebuah VPS?',1,'Warna ikon desktop dan jumlah permainan bawaan sistem operasi','Kapasitas penyimpanan kartu memori eksternal pada ponsel pintar','Ukuran fisik kipas pendingin pada komputer meja','Jumlah tombol pada papan ketik pengguna','Kestabilan jangka panjang, dukungan paket server luas, efisiensi sumber daya, serta keakraban admin','E','','','','','','',''),
(50,1,50,'Aspek jaringan manakah yang paling krusial diperhatikan pada Dedicated Hosting Server untuk layanan aplikasi bertrafik tinggi?',1,'Kapasitas port uplink jaringan, kuota transfer data bulanan, redundansi jalur, dan proteksi serangan','Warna selubung kabel jaringan di ruang kelas','Merek tetikus yang digunakan operator ruang server','Ukuran meja kerja teknisi di pusat data','Jumlah lampu indikator pada monitor lokal','A','','','','','','','');
/*!40000 ALTER TABLE `soal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `token` (
  `id_token` int(11) NOT NULL AUTO_INCREMENT,
  `token` varchar(6) NOT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `masa_berlaku` time NOT NULL,
  PRIMARY KEY (`id_token`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES
(1,'UUFZTR','2020-12-19 18:58:33','00:15:00');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tugas`
--

DROP TABLE IF EXISTS `tugas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tugas` (
  `id_tugas` int(255) NOT NULL AUTO_INCREMENT,
  `id_guru` int(255) NOT NULL DEFAULT 0,
  `kelas` text NOT NULL,
  `mapel` varchar(255) NOT NULL,
  `judul` varchar(50) NOT NULL,
  `tugas` longtext NOT NULL,
  `file` varchar(255) DEFAULT NULL,
  `tgl_mulai` datetime NOT NULL,
  `tgl_selesai` datetime NOT NULL,
  `tgl` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_tugas`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tugas`
--

LOCK TABLES `tugas` WRITE;
/*!40000 ALTER TABLE `tugas` DISABLE KEYS */;
/*!40000 ALTER TABLE `tugas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ujian`
--

DROP TABLE IF EXISTS `ujian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ujian` (
  `id_ujian` int(5) NOT NULL AUTO_INCREMENT,
  `kode_nama` varchar(255) DEFAULT '0',
  `id_pk` varchar(255) NOT NULL,
  `id_guru` int(5) NOT NULL,
  `id_mapel` int(5) NOT NULL,
  `kode_ujian` varchar(30) DEFAULT NULL,
  `nama` varchar(100) NOT NULL,
  `jml_soal` int(5) NOT NULL,
  `jml_esai` int(5) NOT NULL,
  `bobot_pg` int(5) NOT NULL,
  `opsi` int(1) NOT NULL,
  `bobot_esai` int(5) NOT NULL,
  `tampil_pg` int(5) NOT NULL,
  `tampil_esai` int(5) NOT NULL,
  `lama_ujian` int(5) NOT NULL,
  `tgl_ujian` datetime NOT NULL,
  `tgl_selesai` datetime NOT NULL,
  `waktu_ujian` time DEFAULT NULL,
  `selesai_ujian` time DEFAULT NULL,
  `level` varchar(5) NOT NULL,
  `kelas` varchar(255) NOT NULL,
  `sesi` varchar(1) DEFAULT NULL,
  `acak` int(1) NOT NULL,
  `token` int(1) NOT NULL,
  `status` int(1) DEFAULT NULL,
  `hasil` int(1) DEFAULT NULL,
  `kkm` varchar(128) DEFAULT NULL,
  `ulang` int(2) DEFAULT NULL,
  `soal_agama` varchar(50) DEFAULT NULL,
  `reset` int(1) DEFAULT NULL,
  `ulang_kkm` int(1) NOT NULL,
  `btn_selesai` int(11) NOT NULL,
  `pelanggaran` int(5) NOT NULL,
  PRIMARY KEY (`id_ujian`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ujian`
--

LOCK TABLES `ujian` WRITE;
/*!40000 ALTER TABLE `ujian` DISABLE KEYS */;
INSERT INTO `ujian` VALUES
(1,'PKN','a:1:{i:0;s:5:\"semua\";}',1,1,'ASAS','PKN',50,0,100,5,0,50,0,90,'2026-12-05 13:00:00','2026-12-05 15:00:00','13:00:00',NULL,'IX','a:2:{i:0;s:3:\"IXA\";i:1;s:3:\"IXB\";}','1',1,0,1,0,'75',1,'',1,0,25,90);
/*!40000 ALTER TABLE `ujian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'candy'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-05  6:47:26
