-- Additive schema migration: sik.sql compared with sik_migas202612301300.sql
-- MySQL/MariaDB compatible; keeps all existing tables, columns, and custom mappings.
-- Back up the database before applying this migration.
USE `sik_migas`;

SET FOREIGN_KEY_CHECKS=0;

-- Create tables missing from the custom dump and tables reported missing at runtime.
CREATE TABLE IF NOT EXISTS `master_masalah_keperawatan_intensif_neonatus` (
  `kode_masalah` varchar(3) NOT NULL,
  `nama_masalah` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`kode_masalah`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `master_rencana_keperawatan_intensif_neonatus` (
  `kode_masalah` varchar(3) NOT NULL,
  `kode_rencana` varchar(3) NOT NULL,
  `rencana_keperawatan` varchar(1000) NOT NULL,
  PRIMARY KEY (`kode_rencana`),
  KEY `kode_masalah` (`kode_masalah`),
  CONSTRAINT `master_rencana_keperawatan_intensif_neonatus_ibfk_1` FOREIGN KEY (`kode_masalah`) REFERENCES `master_masalah_keperawatan_intensif_neonatus` (`kode_masalah`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `penilaian_awal_fungsi_kognitif_moca_ina` (
  `no_rawat` varchar(17) NOT NULL,
  `tanggal` datetime NOT NULL,
  `nip` varchar(20) NOT NULL,
  `kd_dokter` varchar(20) NOT NULL,
  `lama_sekolah` varchar(2) NOT NULL,
  `dominan_tangan` enum('Kanan','Kiri') NOT NULL,
  `informan` varchar(50) NOT NULL,
  `hubungan_informan` varchar(30) NOT NULL,
  `diagnosis_stroke_iskemik` enum('Tidak','Ya') NOT NULL,
  `diagnosis_stroke_hemoragik` enum('Tidak','Ya') NOT NULL,
  `diagnosis_demensia` enum('Tidak','Ya') NOT NULL,
  `diagnosis_lainnya` varchar(100) NOT NULL,
  `onset_perjalanan_keluhan` varchar(500) NOT NULL,
  `tanggal_kejadian_stroke` varchar(20) NOT NULL,
  `fase_stroke` enum('-','Akut','Subakut','Fase Pemulihan','Sekuele/Kronis') NOT NULL,
  `keluhan_lupa` enum('Tidak','Ya') NOT NULL,
  `keluhan_sulit_perhatian` enum('Tidak','Ya') NOT NULL,
  `keluhan_bingung_orientasi` enum('Tidak','Ya') NOT NULL,
  `keluhan_sulit_bicara` enum('Tidak','Ya') NOT NULL,
  `keluhan_perubahan_perilaku` enum('Tidak','Ya') NOT NULL,
  `keluhan_kognitif_lainnya` varchar(100) NOT NULL,
  `faktor_nyeri` enum('Tidak','Ya') NOT NULL,
  `faktor_lelah_mengantuk` enum('Tidak','Ya') NOT NULL,
  `faktor_delirium_akut` enum('Tidak','Ya') NOT NULL,
  `faktor_gangguan_tidur` enum('Tidak','Ya') NOT NULL,
  `faktor_depresi_cemas` enum('Tidak','Ya') NOT NULL,
  `faktor_obat_sedatif` enum('Tidak','Ya') NOT NULL,
  `hambatan_afasia` enum('Tidak','Ya') NOT NULL,
  `hambatan_disartria` enum('Tidak','Ya') NOT NULL,
  `hambatan_hemiparesis` enum('Tidak','Ya') NOT NULL,
  `hambatan_gangguan_penglihatan_pendengaran` enum('Tidak','Ya') NOT NULL,
  `catatan_kondisi` varchar(200) NOT NULL,
  `kesadaran` enum('Compos Mentis','Mengantuk','Fluktuatif','Lainnya') NOT NULL,
  `keterangan_kesadaran` varchar(50) NOT NULL,
  `kooperatif` enum('Baik','Cukup','Kurang') NOT NULL,
  `kontak` enum('Baik','Kurang') NOT NULL,
  `komunikasi` enum('Lancar','Afasia Ekspresif','Afasia Reseptif','Disartria','Lainnya') NOT NULL,
  `keterangan_komunikasi` varchar(50) NOT NULL,
  `sensorik_motorik` varchar(200) NOT NULL,
  `keputusan_tes` enum('Dapat Dilakukan Lengkap','Dilakukan Dengan Keterbatasan','Ditunda/Tidak Dapat Dinilai') NOT NULL,
  `alasan_keputusan_tes` varchar(200) NOT NULL,
  `skor_visuospasial_eksekutif` tinyint(2) NOT NULL,
  `catatan_visuospasial_eksekutif` varchar(100) NOT NULL,
  `skor_penamaan` tinyint(2) NOT NULL,
  `catatan_penamaan` varchar(100) NOT NULL,
  `skor_atensi` tinyint(2) NOT NULL,
  `catatan_atensi` varchar(100) NOT NULL,
  `skor_bahasa` tinyint(2) NOT NULL,
  `catatan_bahasa` varchar(100) NOT NULL,
  `skor_abstraksi` tinyint(2) NOT NULL,
  `catatan_abstraksi` varchar(100) NOT NULL,
  `skor_memori_tertunda` tinyint(2) NOT NULL,
  `catatan_memori_tertunda` varchar(100) NOT NULL,
  `skor_orientasi` tinyint(2) NOT NULL,
  `catatan_orientasi` varchar(100) NOT NULL,
  `total_skor_mentah` tinyint(2) NOT NULL,
  `tambahan_pendidikan` tinyint(2) NOT NULL,
  `skor_akhir` tinyint(2) NOT NULL,
  `cut_off` tinyint(2) NOT NULL,
  `acuan_cut_off` varchar(100) NOT NULL,
  `hasil_skrining` enum('Dalam Rentang Normal','Di Bawah Cut-off','Tidak Dapat Diinterpretasi') NOT NULL,
  `ranah_memori` enum('Tidak','Ya') NOT NULL,
  `ranah_atensi` enum('Tidak','Ya') NOT NULL,
  `ranah_eksekutif` enum('Tidak','Ya') NOT NULL,
  `ranah_visuospasial` enum('Tidak','Ya') NOT NULL,
  `ranah_bahasa` enum('Tidak','Ya') NOT NULL,
  `ranah_orientasi` enum('Tidak','Ya') NOT NULL,
  `ranah_abstraksi` enum('Tidak','Ya') NOT NULL,
  `dampak_aktivitas_harian` enum('Tidak Tampak','Ringan','Sedang','Berat') NOT NULL,
  `contoh_dampak` varchar(200) NOT NULL,
  `informasi_keluarga` varchar(500) NOT NULL,
  `interpretasi_pemeriksa` varchar(1000) NOT NULL,
  `kesimpulan` enum('Skrining Tidak Menunjukkan Penurunan Bermakna','Terdapat Indikasi Gangguan Kognitif','Hasil Belum Dapat Dinilai') NOT NULL,
  `rencana_evaluasi_dokter` enum('Tidak','Ya') NOT NULL,
  `rencana_pemeriksaan_neuropsikologi` enum('Tidak','Ya') NOT NULL,
  `rencana_rehabilitasi_kognitif` enum('Tidak','Ya') NOT NULL,
  `rencana_evaluasi_penyebab_reversibel` enum('Tidak','Ya') NOT NULL,
  `rencana_edukasi_keluarga` enum('Tidak','Ya') NOT NULL,
  `waktu_evaluasi_ulang` varchar(30) NOT NULL,
  `alasan_evaluasi_ulang` varchar(200) NOT NULL,
  `catatan_instruksi` varchar(1000) NOT NULL,
  `id_observation_pendidikan` varchar(40) DEFAULT '',
  `id_observation_bahasa` varchar(40) DEFAULT '',
  `id_observation_dominan_tangan` varchar(40) DEFAULT '',
  `id_observation_informan` varchar(40) DEFAULT '',
  `id_observation_diagnosis` varchar(40) DEFAULT '',
  `id_observation_onset` varchar(40) DEFAULT '',
  `id_observation_stroke` varchar(40) DEFAULT '',
  `id_observation_keluhan` varchar(40) DEFAULT '',
  `id_observation_faktor` varchar(40) DEFAULT '',
  `id_observation_hambatan` varchar(40) DEFAULT '',
  `id_observation_catatan_kondisi` varchar(40) DEFAULT '',
  `id_observation_kesadaran` varchar(40) DEFAULT '',
  `id_observation_kooperatif` varchar(40) DEFAULT '',
  `id_observation_kontak` varchar(40) DEFAULT '',
  `id_observation_komunikasi` varchar(40) DEFAULT '',
  `id_observation_sensorik_motorik` varchar(40) DEFAULT '',
  `id_observation_keputusan_tes` varchar(40) DEFAULT '',
  `id_observation_skor_visuospasial_eksekutif` varchar(40) DEFAULT '',
  `id_observation_skor_penamaan` varchar(40) DEFAULT '',
  `id_observation_skor_atensi` varchar(40) DEFAULT '',
  `id_observation_skor_bahasa` varchar(40) DEFAULT '',
  `id_observation_skor_abstraksi` varchar(40) DEFAULT '',
  `id_observation_skor_memori_tertunda` varchar(40) DEFAULT '',
  `id_observation_skor_orientasi` varchar(40) DEFAULT '',
  `id_observation_total_skor_mentah` varchar(40) DEFAULT '',
  `id_observation_tambahan_pendidikan` varchar(40) DEFAULT '',
  `id_observation_skor_akhir` varchar(40) DEFAULT '',
  `id_observation_hasil_skrining` varchar(40) DEFAULT '',
  `id_observation_ranah` varchar(40) DEFAULT '',
  `id_observation_dampak` varchar(40) DEFAULT '',
  `id_observation_informasi_keluarga` varchar(40) DEFAULT '',
  `id_observation_interpretasi` varchar(40) DEFAULT '',
  `id_observation_kesimpulan` varchar(40) DEFAULT '',
  `id_observation_rencana` varchar(40) DEFAULT '',
  `id_observation_evaluasi_ulang` varchar(40) DEFAULT '',
  `id_observation_catatan_instruksi` varchar(40) DEFAULT '',
  `id_observation_petugas` varchar(40) DEFAULT '',
  `id_observation_dokter` varchar(40) DEFAULT '',
  `id_composition` varchar(40) DEFAULT '',
  PRIMARY KEY (`no_rawat`),
  KEY `nip` (`nip`),
  KEY `kd_dokter` (`kd_dokter`),
  CONSTRAINT `penilaian_awal_fungsi_kognitif_moca_ina_ibfk_1` FOREIGN KEY (`no_rawat`) REFERENCES `reg_periksa` (`no_rawat`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `penilaian_awal_fungsi_kognitif_moca_ina_ibfk_2` FOREIGN KEY (`nip`) REFERENCES `petugas` (`nip`) ON UPDATE CASCADE,
  CONSTRAINT `penilaian_awal_fungsi_kognitif_moca_ina_ibfk_3` FOREIGN KEY (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `penilaian_awal_keperawatan_intensif_anak` (
  `no_rawat` varchar(17) NOT NULL,
  `tanggal` datetime NOT NULL,
  `nip` varchar(20) NOT NULL,
  `kd_dokter` varchar(20) NOT NULL,
  `cara_masuk` enum('IGD','IRJ','Rujukan','Lainnya') NOT NULL,
  `keterangan_cara_masuk` varchar(50) NOT NULL,
  `informasi` enum('Autoanamnesis','Alloanamnesis') NOT NULL,
  `ket_informasi` varchar(30) NOT NULL,
  `diagnosis_medis` varchar(150) NOT NULL,
  `kondisi_tiba` enum('Jalan','Digendong','Kursi Roda','Tempat Tidur/Brankar','Lainnya') NOT NULL,
  `keterangan_kondisi_tiba` varchar(50) NOT NULL,
  `kasus_trauma` enum('Non Trauma','KLL','KDRT/Child Abuse','Jatuh','Lainnya') NOT NULL,
  `keterangan_kasus_trauma` varchar(50) NOT NULL,
  `keluhan_utama` varchar(150) NOT NULL,
  `lama_keluhan` varchar(30) NOT NULL,
  `riwayat_penyakit_sekarang` varchar(500) NOT NULL,
  `rpd_asma` enum('Tidak','Ya') NOT NULL,
  `rpd_kejang_epilepsi` enum('Tidak','Ya') NOT NULL,
  `rpd_jantung_bawaan` enum('Tidak','Ya') NOT NULL,
  `rpd_tbc` enum('Tidak','Ya') NOT NULL,
  `rpd_thalasemia` enum('Tidak','Ya') NOT NULL,
  `rpd_diare` enum('Tidak','Ya') NOT NULL,
  `rpd_dbd` enum('Tidak','Ya') NOT NULL,
  `rpd_lainnya` varchar(100) NOT NULL,
  `pernah_dirawat` enum('Tidak','Ya') NOT NULL,
  `dirawat_kapan` varchar(30) NOT NULL,
  `dirawat_dimana` varchar(50) NOT NULL,
  `dirawat_sakit_apa` varchar(50) NOT NULL,
  `riwayat_operasi` varchar(150) NOT NULL,
  `riwayat_transfusi` enum('Tidak','Ya') NOT NULL,
  `reaksi_transfusi` varchar(50) NOT NULL,
  `obat_saat_ini` varchar(200) NOT NULL,
  `alergi` varchar(80) NOT NULL,
  `rpk_asma` enum('Tidak','Ya') NOT NULL,
  `rpk_hipertensi` enum('Tidak','Ya') NOT NULL,
  `rpk_jantung` enum('Tidak','Ya') NOT NULL,
  `rpk_diabetes` enum('Tidak','Ya') NOT NULL,
  `rpk_thalasemia` enum('Tidak','Ya') NOT NULL,
  `rpk_tbc` enum('Tidak','Ya') NOT NULL,
  `rpk_lainnya` varchar(100) NOT NULL,
  `anak_ke` varchar(2) NOT NULL,
  `jumlah_saudara` varchar(2) NOT NULL,
  `usia_kehamilan` enum('Aterm','Preterm','Postterm') NOT NULL,
  `minggu_kehamilan` varchar(2) NOT NULL,
  `cara_lahir` enum('Spontan','Sectio Caesarea','Vakum','Forsep') NOT NULL,
  `menangis_spontan` enum('Ya','Tidak') NOT NULL,
  `bb_lahir` varchar(5) NOT NULL,
  `pb_lahir` varchar(5) NOT NULL,
  `riwayat_kuning` enum('Tidak','Ya') NOT NULL,
  `kelainan_bawaan` varchar(100) NOT NULL,
  `status_imunisasi` enum('Lengkap Sesuai Usia','Tidak Lengkap','Tidak Pernah','Tidak Tahu') NOT NULL,
  `imunisasi_hepatitis_b` enum('Tidak','Ya') NOT NULL,
  `imunisasi_bcg` enum('Tidak','Ya') NOT NULL,
  `imunisasi_polio` enum('Tidak','Ya') NOT NULL,
  `imunisasi_dpt_hb_hib` enum('Tidak','Ya') NOT NULL,
  `imunisasi_campak_mr` enum('Tidak','Ya') NOT NULL,
  `imunisasi_pcv` enum('Tidak','Ya') NOT NULL,
  `imunisasi_rotavirus` enum('Tidak','Ya') NOT NULL,
  `imunisasi_influenza` enum('Tidak','Ya') NOT NULL,
  `imunisasi_lainnya` varchar(100) NOT NULL,
  `usia_tengkurap` varchar(20) NOT NULL,
  `usia_duduk` varchar(20) NOT NULL,
  `usia_berdiri` varchar(20) NOT NULL,
  `usia_berjalan` varchar(20) NOT NULL,
  `usia_bicara` varchar(20) NOT NULL,
  `usia_gigi_pertama` varchar(20) NOT NULL,
  `asi_sampai_usia` varchar(20) NOT NULL,
  `susu_formula_mulai` varchar(20) NOT NULL,
  `mpasi_mulai` varchar(20) NOT NULL,
  `gangguan_perkembangan` varchar(100) NOT NULL,
  `kesadaran` enum('Compos Mentis','Apatis','Somnolen','Sopor','Koma') NOT NULL,
  `gcs_e` varchar(2) NOT NULL,
  `gcs_m` varchar(2) NOT NULL,
  `gcs_v` varchar(2) NOT NULL,
  `td` varchar(8) NOT NULL,
  `nadi` varchar(5) NOT NULL,
  `suhu` varchar(5) NOT NULL,
  `rr` varchar(5) NOT NULL,
  `spo2` varchar(5) NOT NULL,
  `bb` varchar(5) NOT NULL,
  `tb` varchar(5) NOT NULL,
  `lingkar_kepala` varchar(5) NOT NULL,
  `lila` varchar(5) NOT NULL,
  `status_fungsional` enum('Mandiri Sesuai Usia','Dibantu Sebagian','Dibantu Penuh') NOT NULL,
  `bentuk_dada` enum('Simetris','Asimetris') NOT NULL,
  `suara_napas` enum('Vesikuler','Stridor','Ronchi','Wheezing','Grunting') NOT NULL,
  `obstruksi_jalan_napas` enum('Tidak Ada','Ada') NOT NULL,
  `jenis_napas` enum('Normal','Dispnea','Kussmaul','Cheyne-Stokes') NOT NULL,
  `irama_napas` enum('Normal','Bradipnea','Takipnea') NOT NULL,
  `retraksi_dada` enum('Tidak Ada','Ringan','Sedang','Berat') NOT NULL,
  `keterangan_retraksi_dada` varchar(50) NOT NULL,
  `pernapasan_cuping_hidung` enum('Tidak Ada','Ada') NOT NULL,
  `batuk` enum('Tidak Ada','Ada') NOT NULL,
  `sekret` enum('Tidak Ada','Ada') NOT NULL,
  `alat_bantu_napas` enum('Tidak Ada','Nasal Kanul','Masker','HFNC','CPAP','Ventilator') NOT NULL,
  `keterangan_alat_bantu_napas` varchar(50) NOT NULL,
  `ukuran_jenis_airway` varchar(50) NOT NULL,
  `wsd` varchar(100) NOT NULL,
  `nadi_perifer` enum('Teraba Kuat','Teraba Lemah','Tidak Teraba') NOT NULL,
  `irama_jantung` enum('Reguler','Irreguler') NOT NULL,
  `bunyi_jantung` enum('Normal','Murmur','Gallop') NOT NULL,
  `crt` varchar(5) NOT NULL,
  `akral` enum('Hangat','Dingin') NOT NULL,
  `sianosis` enum('Tidak','Perifer','Sentral') NOT NULL,
  `akses_iv_perifer` enum('Tidak','Ya') NOT NULL,
  `akses_cvc` enum('Tidak','Ya') NOT NULL,
  `akses_arteri_line` enum('Tidak','Ya') NOT NULL,
  `akses_intraosseus` enum('Tidak','Ya') NOT NULL,
  `keterangan_akses_vaskuler` varchar(100) NOT NULL,
  `ubun_ubun` enum('Datar','Cekung','Cembung','Sudah Menutup') NOT NULL,
  `tangis` enum('Kuat','Lemah','Merintih','Tidak Menangis') NOT NULL,
  `kejang` enum('Tidak','Ya') NOT NULL,
  `pupil` varchar(100) NOT NULL,
  `refleks_fisiologis` varchar(100) NOT NULL,
  `refleks_patologis` varchar(100) NOT NULL,
  `rangsang_meningeal` varchar(100) NOT NULL,
  `mukosa_mulut` varchar(50) NOT NULL,
  `abdomen` varchar(50) NOT NULL,
  `peristaltik` varchar(50) NOT NULL,
  `selang_makan` enum('Tidak Ada','NGT','OGT') NOT NULL,
  `bab` varchar(50) NOT NULL,
  `produksi_urin` varchar(50) NOT NULL,
  `intake_oral` varchar(6) NOT NULL,
  `intake_parenteral` varchar(6) NOT NULL,
  `alat_bantu_kateter` varchar(50) NOT NULL,
  `diet` varchar(50) NOT NULL,
  `pergerakan` varchar(50) NOT NULL,
  `kekuatan_otot` varchar(50) NOT NULL,
  `turgor_kulit` enum('Baik','Menurun') NOT NULL,
  `warna_kulit` varchar(50) NOT NULL,
  `luka_dekubitus` varchar(100) NOT NULL,
  `respon_anak` enum('Tenang/Kooperatif','Takut/Menangis','Menolak','Tidak Dapat Dinilai') NOT NULL,
  `kecemasan_orang_tua` enum('Tidak','Ringan','Sedang','Berat') NOT NULL,
  `tinggal_dengan` enum('Orang Tua','Keluarga Lain','Panti/Asrama') NOT NULL,
  `kebutuhan_spiritual` enum('Tidak Ada','Ada') NOT NULL,
  `keterangan_kebutuhan_spiritual` varchar(100) NOT NULL,
  `nilai_kepercayaan` enum('Tidak Ada','Ada') NOT NULL,
  `keterangan_nilai_kepercayaan` varchar(100) NOT NULL,
  `kendala_biaya` enum('Tidak','Ya') NOT NULL,
  `keterangan_kendala_biaya` varchar(100) NOT NULL,
  `laboratorium` varchar(500) NOT NULL,
  `radiologi` varchar(500) NOT NULL,
  `perlu_penerjemah` enum('Tidak','Ya') NOT NULL,
  `bahasa_penerjemah` varchar(30) NOT NULL,
  `pendidikan_orang_tua` enum('-','SD','SMP','SLTA','Akademi/PT','Pasca Sarjana') NOT NULL,
  `hambatan_bahasa` enum('Tidak','Ya') NOT NULL,
  `hambatan_cemas` enum('Tidak','Ya') NOT NULL,
  `hambatan_kognitif` enum('Tidak','Ya') NOT NULL,
  `hambatan_pendengaran` enum('Tidak','Ya') NOT NULL,
  `hambatan_penglihatan` enum('Tidak','Ya') NOT NULL,
  `hambatan_emosi` enum('Tidak','Ya') NOT NULL,
  `hambatan_buta_huruf` enum('Tidak','Ya') NOT NULL,
  `hambatan_budaya_spiritual_agama` enum('Tidak','Ya') NOT NULL,
  `hambatan_lainnya` varchar(50) NOT NULL,
  `belajar_menulis` enum('Tidak','Ya') NOT NULL,
  `belajar_diskusi` enum('Tidak','Ya') NOT NULL,
  `belajar_mendengar` enum('Tidak','Ya') NOT NULL,
  `belajar_demonstrasi` enum('Tidak','Ya') NOT NULL,
  `belajar_membaca` enum('Tidak','Ya') NOT NULL,
  `belajar_audio_visual` enum('Tidak','Ya') NOT NULL,
  `info_proses_penyakit` enum('Tidak','Ya') NOT NULL,
  `info_terapi_obat` enum('Tidak','Ya') NOT NULL,
  `info_perawatan_di_rumah` enum('Tidak','Ya') NOT NULL,
  `info_lainnya` varchar(50) NOT NULL,
  `humpty_dumpty_skala1` enum('Kurang Dari 3 Tahun','3 - < 7 Tahun','7 - < 13 Tahun','>= 13 Tahun') NOT NULL,
  `humpty_dumpty_nilai1` tinyint(4) NOT NULL,
  `humpty_dumpty_skala2` enum('Laki-Laki','Perempuan') NOT NULL,
  `humpty_dumpty_nilai2` tinyint(4) NOT NULL,
  `humpty_dumpty_skala3` enum('Neurologi','Respiratori, Dehidrasi, Anemia, Anoreksia, Sinkop','Perilaku','Lain-lain') NOT NULL,
  `humpty_dumpty_nilai3` tinyint(4) NOT NULL,
  `humpty_dumpty_skala4` enum('Keterbatasan Daya Pikir','Pelupa, Berkurangnya Orientasi Sekitar','Dapat Menggunakan Daya Pikir Tanpa Hambatan') NOT NULL,
  `humpty_dumpty_nilai4` tinyint(4) NOT NULL,
  `humpty_dumpty_skala5` enum('Riwayat Jatuh/Bayi-Balita Ditempatkan Di Tempat Tidur','Menggunakan Alat Bantu/Bayi-Balita Dalam Ayunan','Pasien Di Tempat Tidur Standar','Area Pasien Rawat Jalan') NOT NULL,
  `humpty_dumpty_nilai5` tinyint(4) NOT NULL,
  `humpty_dumpty_skala6` enum('Dalam 24 Jam','Dalam 48 Jam','Lebih Dari 48 Jam/Tidak Ada Respon') NOT NULL,
  `humpty_dumpty_nilai6` tinyint(4) NOT NULL,
  `humpty_dumpty_skala7` enum('Bersamaan Sedatif, Barbiturat, Antidepresan, Diuretik, Narkotik','Salah Satu Dari Obat Di Atas','Obat-obatan Lainnya/Tanpa Obat') NOT NULL,
  `humpty_dumpty_nilai7` tinyint(4) NOT NULL,
  `humpty_dumpty_total` tinyint(4) NOT NULL,
  `strongkids_skala1` enum('Tidak','Ya') NOT NULL,
  `strongkids_nilai1` tinyint(4) NOT NULL,
  `strongkids_skala2` enum('Tidak','Ya') NOT NULL,
  `strongkids_nilai2` tinyint(4) NOT NULL,
  `strongkids_skala3` enum('Tidak','Ya') NOT NULL,
  `strongkids_nilai3` tinyint(4) NOT NULL,
  `strongkids_skala4` enum('Tidak','Ya') NOT NULL,
  `strongkids_nilai4` tinyint(4) NOT NULL,
  `strongkids_total` tinyint(4) NOT NULL,
  `berisiko_diare_kronik` enum('Tidak','Ya') NOT NULL,
  `berisiko_penyakit_jantung_bawaan` enum('Tidak','Ya') NOT NULL,
  `berisiko_hiv` enum('Tidak','Ya') NOT NULL,
  `berisiko_kanker` enum('Tidak','Ya') NOT NULL,
  `berisiko_hati_kronik` enum('Tidak','Ya') NOT NULL,
  `berisiko_ginjal_kronik` enum('Tidak','Ya') NOT NULL,
  `berisiko_tb_paru` enum('Tidak','Ya') NOT NULL,
  `berisiko_kelainan_anatomi_mulut` enum('Tidak','Ya') NOT NULL,
  `berisiko_trauma` enum('Tidak','Ya') NOT NULL,
  `berisiko_kelainan_metabolik` enum('Tidak','Ya') NOT NULL,
  `berisiko_retardasi_mental` enum('Tidak','Ya') NOT NULL,
  `berisiko_keterlambatan_perkembangan` enum('Tidak','Ya') NOT NULL,
  `berisiko_operasi_mayor` enum('Tidak','Ya') NOT NULL,
  `berisiko_stoma` enum('Tidak','Ya') NOT NULL,
  `berisiko_luka_bakar` enum('Tidak','Ya') NOT NULL,
  `berisiko_lainnya` varchar(100) NOT NULL,
  `diberitahukan_ke_gizi` enum('Tidak','Ya') NOT NULL,
  `jam_diberitahukan_ke_gizi` varchar(5) NOT NULL,
  `dibaca_ahli_gizi` enum('Tidak','Ya') NOT NULL,
  `jam_dibaca_ahli_gizi` varchar(5) NOT NULL,
  `keluhan_nyeri` enum('Tidak','Ya') NOT NULL,
  `alat_ukur_nyeri` enum('FLACC','WBF','NRS','CS') NOT NULL,
  `skala_nyeri` varchar(3) NOT NULL,
  `kategori_nyeri` enum('Tidak Nyeri','Nyeri Ringan','Nyeri Sedang','Nyeri Berat') NOT NULL,
  `lokasi_nyeri` varchar(100) NOT NULL,
  `lama_nyeri` enum('< 3 Bulan - Akut','>= 3 Bulan - Kronik') NOT NULL,
  `peringan_nyeri_kompres` enum('Tidak','Ya') NOT NULL,
  `peringan_nyeri_digendong` enum('Tidak','Ya') NOT NULL,
  `peringan_nyeri_minum_obat` enum('Tidak','Ya') NOT NULL,
  `peringan_nyeri_berubah_posisi` enum('Tidak','Ya') NOT NULL,
  `peringan_nyeri_lainnya` varchar(50) NOT NULL,
  `rencana` varchar(1000) NOT NULL,
  `id_observation_cara_masuk` varchar(40) DEFAULT '',
  `id_observation_informasi` varchar(40) DEFAULT '',
  `id_condition_diagnosis_medis` varchar(40) DEFAULT '',
  `id_observation_keluhan_utama` varchar(40) DEFAULT '',
  `id_observation_rps` varchar(40) DEFAULT '',
  `id_observation_rpd` varchar(40) DEFAULT '',
  `id_observation_riwayat_dirawat` varchar(40) DEFAULT '',
  `id_observation_riwayat_operasi` varchar(40) DEFAULT '',
  `id_observation_riwayat_transfusi` varchar(40) DEFAULT '',
  `id_observation_obat` varchar(40) DEFAULT '',
  `id_observation_alergi` varchar(40) DEFAULT '',
  `id_observation_rpk` varchar(40) DEFAULT '',
  `id_observation_urutan_anak` varchar(40) DEFAULT '',
  `id_observation_riwayat_kelahiran` varchar(40) DEFAULT '',
  `id_observation_bb_lahir` varchar(40) DEFAULT '',
  `id_observation_pb_lahir` varchar(40) DEFAULT '',
  `id_observation_imunisasi` varchar(40) DEFAULT '',
  `id_observation_tumbuh_kembang` varchar(40) DEFAULT '',
  `id_observation_riwayat_asi` varchar(40) DEFAULT '',
  `id_observation_kesadaran` varchar(40) DEFAULT '',
  `id_observation_td` varchar(40) DEFAULT '',
  `id_observation_nadi` varchar(40) DEFAULT '',
  `id_observation_suhu` varchar(40) DEFAULT '',
  `id_observation_rr` varchar(40) DEFAULT '',
  `id_observation_spo2` varchar(40) DEFAULT '',
  `id_observation_bb` varchar(40) DEFAULT '',
  `id_observation_tb` varchar(40) DEFAULT '',
  `id_observation_lingkar_kepala` varchar(40) DEFAULT '',
  `id_observation_lila` varchar(40) DEFAULT '',
  `id_observation_status_fungsional` varchar(40) DEFAULT '',
  `id_observation_pernapasan` varchar(40) DEFAULT '',
  `id_observation_kardiovaskuler` varchar(40) DEFAULT '',
  `id_observation_akses_vaskuler` varchar(40) DEFAULT '',
  `id_observation_persyarafan` varchar(40) DEFAULT '',
  `id_observation_pencernaan` varchar(40) DEFAULT '',
  `id_observation_perkemihan` varchar(40) DEFAULT '',
  `id_observation_diet` varchar(40) DEFAULT '',
  `id_observation_muskuloskeletal` varchar(40) DEFAULT '',
  `id_observation_integumen` varchar(40) DEFAULT '',
  `id_observation_psikologis` varchar(40) DEFAULT '',
  `id_observation_tinggal_dengan` varchar(40) DEFAULT '',
  `id_observation_spiritual` varchar(40) DEFAULT '',
  `id_observation_biaya` varchar(40) DEFAULT '',
  `id_observation_laboratorium` varchar(40) DEFAULT '',
  `id_observation_radiologi` varchar(40) DEFAULT '',
  `id_observation_penerjemah` varchar(40) DEFAULT '',
  `id_observation_pendidikan` varchar(40) DEFAULT '',
  `id_observation_hambatan_belajar` varchar(40) DEFAULT '',
  `id_observation_cara_belajar` varchar(40) DEFAULT '',
  `id_observation_edukasi` varchar(40) DEFAULT '',
  `id_observation_risiko_jatuh` varchar(40) DEFAULT '',
  `id_observation_skrining_gizi` varchar(40) DEFAULT '',
  `id_observation_nyeri` varchar(40) DEFAULT '',
  `id_careplan_rencana` varchar(40) DEFAULT '',
  `id_composition` varchar(40) DEFAULT '',
  PRIMARY KEY (`no_rawat`),
  KEY `nip` (`nip`),
  KEY `kd_dokter` (`kd_dokter`),
  CONSTRAINT `penilaian_awal_keperawatan_intensif_anak_ibfk_1` FOREIGN KEY (`no_rawat`) REFERENCES `reg_periksa` (`no_rawat`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `penilaian_awal_keperawatan_intensif_anak_ibfk_2` FOREIGN KEY (`nip`) REFERENCES `petugas` (`nip`) ON UPDATE CASCADE,
  CONSTRAINT `penilaian_awal_keperawatan_intensif_anak_ibfk_3` FOREIGN KEY (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `penilaian_awal_keperawatan_intensif_dewasa` (
  `no_rawat` varchar(17) NOT NULL,
  `tanggal` datetime NOT NULL,
  `nip` varchar(20) NOT NULL,
  `kd_dokter` varchar(20) NOT NULL,
  `cara_masuk` enum('IGD','IRJ','Lainnya') NOT NULL,
  `keterangan_cara_masuk` varchar(50) NOT NULL,
  `informasi` enum('Autoanamnesis','Alloanamnesis') NOT NULL,
  `ket_informasi` varchar(30) NOT NULL,
  `diagnosis_medis` varchar(150) NOT NULL,
  `kondisi_tiba` enum('Jalan','Dipapah','Kursi Roda','Tempat Tidur','Lainnya') NOT NULL,
  `keterangan_kondisi_tiba` varchar(50) NOT NULL,
  `kasus_trauma` enum('Non Trauma','KLL','KDRT','Kecelakaan Kerja','Child Abuse','Lainnya') NOT NULL,
  `keterangan_kasus_trauma` varchar(50) NOT NULL,
  `rpd_diabetes` enum('Tidak','Ya') NOT NULL,
  `rpd_hepatitis` enum('Tidak','Ya') NOT NULL,
  `rpd_stroke` enum('Tidak','Ya') NOT NULL,
  `rpd_ginjal` enum('Tidak','Ya') NOT NULL,
  `rpd_hipertensi` enum('Tidak','Ya') NOT NULL,
  `rpd_tbc` enum('Tidak','Ya') NOT NULL,
  `rpd_jantung` enum('Tidak','Ya') NOT NULL,
  `rpd_keganasan` enum('Tidak','Ya') NOT NULL,
  `rpd_lainnya` varchar(100) NOT NULL,
  `pernah_dirawat` enum('Tidak','Ya') NOT NULL,
  `dirawat_kapan` varchar(30) NOT NULL,
  `dirawat_dimana` varchar(50) NOT NULL,
  `dirawat_sakit_apa` varchar(50) NOT NULL,
  `riwayat_operasi` varchar(150) NOT NULL,
  `obat_saat_ini` varchar(200) NOT NULL,
  `komplementer_jamu_herbal` enum('Tidak','Ya') NOT NULL,
  `komplementer_akupunktur` enum('Tidak','Ya') NOT NULL,
  `komplementer_pijat_massage` enum('Tidak','Ya') NOT NULL,
  `komplementer_lainnya` varchar(50) NOT NULL,
  `alergi` varchar(80) NOT NULL,
  `merokok` enum('Tidak','Ya') NOT NULL,
  `jumlah_rokok` varchar(5) NOT NULL,
  `alkohol` enum('Tidak','Ya') NOT NULL,
  `jumlah_alkohol` varchar(5) NOT NULL,
  `obat_tidur_narkoba` enum('Tidak','Ya') NOT NULL,
  `olahraga` enum('Tidak','Ya') NOT NULL,
  `rpk_asma` enum('Tidak','Ya') NOT NULL,
  `rpk_hipertensi` enum('Tidak','Ya') NOT NULL,
  `rpk_jantung` enum('Tidak','Ya') NOT NULL,
  `rpk_diabetes` enum('Tidak','Ya') NOT NULL,
  `rpk_lainnya` varchar(100) NOT NULL,
  `keluhan_utama` varchar(150) NOT NULL,
  `lama_keluhan` varchar(30) NOT NULL,
  `mulai_timbul_keluhan` varchar(50) NOT NULL,
  `sifat_keluhan` varchar(50) NOT NULL,
  `penyerta_nyeri` enum('Tidak','Ya') NOT NULL,
  `penyerta_deformitas` enum('Tidak','Ya') NOT NULL,
  `penyerta_hilang_fungsi` enum('Tidak','Ya') NOT NULL,
  `penyerta_kekakuan_sendi` enum('Tidak','Ya') NOT NULL,
  `penyerta_bengkak_hematoma` enum('Tidak','Ya') NOT NULL,
  `penyerta_keterbatasan_gerak` enum('Tidak','Ya') NOT NULL,
  `faktor_pencetus` enum('Trauma','Infeksi','Lain-lain') NOT NULL,
  `keterangan_faktor_pencetus` varchar(50) NOT NULL,
  `perjalanan_penyakit` enum('Akut','Kronis') NOT NULL,
  `pengobatan_dilakukan` varchar(500) NOT NULL,
  `kesadaran` enum('Compos Mentis','Apatis','Somnolen','Sopor','Koma') NOT NULL,
  `gcs_e` varchar(2) NOT NULL,
  `gcs_m` varchar(2) NOT NULL,
  `gcs_v` varchar(2) NOT NULL,
  `td` varchar(8) NOT NULL,
  `nadi` varchar(5) NOT NULL,
  `suhu` varchar(5) NOT NULL,
  `rr` varchar(5) NOT NULL,
  `spo2` varchar(5) NOT NULL,
  `bb` varchar(5) NOT NULL,
  `tb` varchar(5) NOT NULL,
  `lingkar_kepala` varchar(5) NOT NULL,
  `penglihatan` enum('Normal','Kabur','Kacamata','Lensa Kontak','Tuna Netra') NOT NULL,
  `penciuman` enum('Normal','Tidak Normal') NOT NULL,
  `pendengaran` enum('Normal','Tuli Kanan','Tuli Kiri','Tuli Kanan & Kiri','Alat Bantu Dengar Kanan','Alat Bantu Dengar Kiri','Alat Bantu Dengar Kanan & Kiri') NOT NULL,
  `kognitif` enum('Orientasi Penuh','Pelupa','Bingung','Tidak Dapat Dimengerti') NOT NULL,
  `aktivitas_sehari_hari` enum('Mandiri','Bantuan Minimal','Bantuan Sebagian','Ketergantungan Total') NOT NULL,
  `berjalan` enum('Tidak Ada Kesulitan','Perlu Bantuan','Sering Jatuh','Kelumpuhan') NOT NULL,
  `bentuk_dada` enum('Simetris','Asimetris') NOT NULL,
  `suara_napas` enum('Vesikuler','Stridor','Ronchi','Wheezing','Grunting') NOT NULL,
  `obstruksi_jalan_napas` enum('Tidak Ada','Ada') NOT NULL,
  `jenis_napas` enum('Normal','Dispnea','Kussmaul','Cheyne-Stokes') NOT NULL,
  `irama_napas` enum('Normal','Bradipnea','Takipnea') NOT NULL,
  `batuk` enum('Tidak Ada','Ada') NOT NULL,
  `sekret` enum('Tidak Ada','Ada') NOT NULL,
  `retraksi_dada` enum('Tidak Ada','Ada') NOT NULL,
  `keterangan_retraksi_dada` varchar(50) NOT NULL,
  `pernapasan_cuping_hidung` enum('Tidak Ada','Ada') NOT NULL,
  `alat_bantu_napas` enum('Tidak Ada','Ada') NOT NULL,
  `keterangan_alat_bantu_napas` varchar(50) NOT NULL,
  `penggunaan_ventilator` enum('Tidak','Ya') NOT NULL,
  `wsd` varchar(100) NOT NULL,
  `nadi_karotis` enum('Teraba','Tidak Teraba') NOT NULL,
  `nadi_perifer` enum('Teraba','Tidak Teraba') NOT NULL,
  `nyeri_dada` enum('Tidak Ada','Ada') NOT NULL,
  `irama_jantung` enum('Reguler','Irreguler') NOT NULL,
  `bunyi_jantung` enum('Normal','Murmur','Gallop') NOT NULL,
  `crt` varchar(5) NOT NULL,
  `akral` enum('Hangat','Dingin') NOT NULL,
  `jvp` varchar(50) NOT NULL,
  `cvp` varchar(50) NOT NULL,
  `interpretasi_ekg` varchar(150) NOT NULL,
  `refleks_fisiologis` varchar(100) NOT NULL,
  `refleks_patologis` varchar(100) NOT NULL,
  `keluhan_pusing` varchar(100) NOT NULL,
  `pupil` varchar(100) NOT NULL,
  `tanda_ptik` varchar(100) NOT NULL,
  `curiga_fraktur_cervikal` varchar(100) NOT NULL,
  `tekanan_intrakranial` varchar(100) NOT NULL,
  `kebersihan_genital` varchar(100) NOT NULL,
  `keluhan_kencing` varchar(100) NOT NULL,
  `produksi_urin` varchar(50) NOT NULL,
  `intake_oral` varchar(6) NOT NULL,
  `intake_parenteral` varchar(6) NOT NULL,
  `alat_bantu_kateter` varchar(50) NOT NULL,
  `mukosa_mulut` varchar(50) NOT NULL,
  `tenggorokan` varchar(50) NOT NULL,
  `abdomen` varchar(50) NOT NULL,
  `nyeri_tekan` varchar(50) NOT NULL,
  `luka_operasi` varchar(50) NOT NULL,
  `jejas_abdomen` varchar(50) NOT NULL,
  `peristaltik` varchar(50) NOT NULL,
  `bab` varchar(50) NOT NULL,
  `konsistensi_bab` varchar(50) NOT NULL,
  `diet` varchar(50) NOT NULL,
  `porsi_makan` varchar(50) NOT NULL,
  `pergerakan_sendi` varchar(50) NOT NULL,
  `kekuatan_otot` varchar(50) NOT NULL,
  `kelainan_ekstremitas` varchar(50) NOT NULL,
  `kelainan_tulang_belakang` varchar(50) NOT NULL,
  `fraktur` varchar(50) NOT NULL,
  `traksi_spalk_gips` varchar(50) NOT NULL,
  `sindrom_kompartemen` varchar(50) NOT NULL,
  `kulit` varchar(50) NOT NULL,
  `dekubitus` varchar(50) NOT NULL,
  `luka` varchar(50) NOT NULL,
  `hipoglikemia` varchar(100) NOT NULL,
  `hiperglikemia` varchar(100) NOT NULL,
  `status_psikologis` enum('Tenang','Cemas','Takut','Marah','Sedih','Gelisah','Lainnya') NOT NULL,
  `keterangan_psikologis` varchar(50) NOT NULL,
  `hubungan_keluarga` enum('Baik','Tidak Baik') NOT NULL,
  `tinggal_dengan` enum('Sendiri','Suami/Istri','Anak','Orang Tua','Lainnya') NOT NULL,
  `keterangan_tinggal_dengan` varchar(50) NOT NULL,
  `kebutuhan_spiritual` enum('Tidak Ada','Ada') NOT NULL,
  `keterangan_kebutuhan_spiritual` varchar(100) NOT NULL,
  `nilai_kepercayaan` enum('Tidak Ada','Ada') NOT NULL,
  `keterangan_nilai_kepercayaan` varchar(100) NOT NULL,
  `kendala_biaya` enum('Tidak','Ya') NOT NULL,
  `keterangan_kendala_biaya` varchar(100) NOT NULL,
  `personal_hygiene` varchar(100) NOT NULL,
  `kebutuhan_tidur` varchar(100) NOT NULL,
  `laboratorium` varchar(500) NOT NULL,
  `radiologi` varchar(500) NOT NULL,
  `bicara` enum('Normal','Gangguan Bicara') NOT NULL,
  `keterangan_bicara` varchar(50) NOT NULL,
  `bahasa_aktif_pasif` enum('Aktif','Pasif') NOT NULL,
  `perlu_penerjemah` enum('Tidak','Ya') NOT NULL,
  `bahasa_penerjemah` varchar(30) NOT NULL,
  `bahasa_isyarat` enum('Tidak','Ya') NOT NULL,
  `hambatan_bahasa` enum('Tidak','Ya') NOT NULL,
  `hambatan_cemas` enum('Tidak','Ya') NOT NULL,
  `hambatan_kognitif` enum('Tidak','Ya') NOT NULL,
  `hambatan_pendengaran` enum('Tidak','Ya') NOT NULL,
  `hambatan_penglihatan` enum('Tidak','Ya') NOT NULL,
  `hambatan_emosi` enum('Tidak','Ya') NOT NULL,
  `hambatan_hilang_memori` enum('Tidak','Ya') NOT NULL,
  `hambatan_motivasi_buruk` enum('Tidak','Ya') NOT NULL,
  `hambatan_kesulitan_bicara` enum('Tidak','Ya') NOT NULL,
  `hambatan_keterbatasan_fisik` enum('Tidak','Ya') NOT NULL,
  `hambatan_buta_huruf` enum('Tidak','Ya') NOT NULL,
  `hambatan_budaya_spiritual_agama` enum('Tidak','Ya') NOT NULL,
  `hambatan_lainnya` varchar(50) NOT NULL,
  `belajar_menulis` enum('Tidak','Ya') NOT NULL,
  `belajar_diskusi` enum('Tidak','Ya') NOT NULL,
  `belajar_mendengar` enum('Tidak','Ya') NOT NULL,
  `belajar_demonstrasi` enum('Tidak','Ya') NOT NULL,
  `belajar_membaca` enum('Tidak','Ya') NOT NULL,
  `belajar_audio_visual` enum('Tidak','Ya') NOT NULL,
  `pendidikan_pj` enum('-','TK','SD','SMP','SLTA','Akademi/PT','Pasca Sarjana','Lain-lain') NOT NULL,
  `keterangan_pendidikan_pj` varchar(50) NOT NULL,
  `info_proses_penyakit` enum('Tidak','Ya') NOT NULL,
  `info_terapi_obat` enum('Tidak','Ya') NOT NULL,
  `info_lainnya` varchar(50) NOT NULL,
  `kategori_pasien` enum('Dewasa','Geriatri') NOT NULL,
  `morse_skala1` enum('Tidak','Ya') NOT NULL,
  `morse_nilai1` tinyint(4) NOT NULL,
  `morse_skala2` enum('Tidak','Ya') NOT NULL,
  `morse_nilai2` tinyint(4) NOT NULL,
  `morse_skala3` enum('Tidak Ada/Kursi Roda/Perawat/Tirah Baring','Kruk/Tongkat/Walker','Berpegangan Pada Perabot') NOT NULL,
  `morse_nilai3` tinyint(4) NOT NULL,
  `morse_skala4` enum('Tidak','Ya') NOT NULL,
  `morse_nilai4` tinyint(4) NOT NULL,
  `morse_skala5` enum('Normal/Tirah Baring/Imobilisasi','Lemah','Terganggu') NOT NULL,
  `morse_nilai5` tinyint(4) NOT NULL,
  `morse_skala6` enum('Sadar Akan Kemampuan Diri Sendiri','Sering Lupa Akan Keterbatasan Yang Dimiliki') NOT NULL,
  `morse_nilai6` tinyint(4) NOT NULL,
  `morse_total` tinyint(4) NOT NULL,
  `diberitahukan_ke_gizi` enum('Tidak','Ya') NOT NULL,
  `jam_diberitahukan_ke_gizi` varchar(5) NOT NULL,
  `dibaca_ahli_gizi` enum('Tidak','Ya') NOT NULL,
  `jam_dibaca_ahli_gizi` varchar(5) NOT NULL,
  `keluhan_nyeri` enum('Tidak','Ya') NOT NULL,
  `alat_ukur_nyeri` enum('WBF','NRS','CPOT') NOT NULL,
  `skala_nyeri` varchar(3) NOT NULL,
  `kategori_nyeri` enum('Tidak Nyeri','Nyeri Ringan','Nyeri Sedang','Nyeri Berat') NOT NULL,
  `lokasi_nyeri` varchar(100) NOT NULL,
  `nyeri_berpindah` enum('Tidak','Ya') NOT NULL,
  `lama_nyeri` enum('< 3 Bulan - Akut','>= 3 Bulan - Kronik') NOT NULL,
  `frekuensi_nyeri` enum('1-2 Jam','3-4 Jam') NOT NULL,
  `durasi_nyeri` enum('< 30 Menit','> 30 Menit') NOT NULL,
  `rasa_nyeri_tajam` enum('Tidak','Ya') NOT NULL,
  `rasa_nyeri_tumpul` enum('Tidak','Ya') NOT NULL,
  `rasa_nyeri_ditarik` enum('Tidak','Ya') NOT NULL,
  `rasa_nyeri_ditusuk` enum('Tidak','Ya') NOT NULL,
  `rasa_nyeri_dipukul` enum('Tidak','Ya') NOT NULL,
  `rasa_nyeri_dibakar` enum('Tidak','Ya') NOT NULL,
  `rasa_nyeri_berdenyut` enum('Tidak','Ya') NOT NULL,
  `rasa_nyeri_ditikam` enum('Tidak','Ya') NOT NULL,
  `rasa_nyeri_kram` enum('Tidak','Ya') NOT NULL,
  `peringan_nyeri_kompres` enum('Tidak','Ya') NOT NULL,
  `peringan_nyeri_aktivitas` enum('Tidak','Ya') NOT NULL,
  `peringan_nyeri_minum_obat` enum('Tidak','Ya') NOT NULL,
  `peringan_nyeri_berubah_posisi` enum('Tidak','Ya') NOT NULL,
  `peringan_nyeri_lainnya` varchar(50) NOT NULL,
  `rencana` varchar(1000) NOT NULL,
  `id_observation_cara_masuk` varchar(40) DEFAULT '',
  `id_observation_informasi` varchar(40) DEFAULT '',
  `id_condition_diagnosis_medis` varchar(40) DEFAULT '',
  `id_observation_rpd` varchar(40) DEFAULT '',
  `id_observation_riwayat_dirawat` varchar(40) DEFAULT '',
  `id_observation_obat` varchar(40) DEFAULT '',
  `id_observation_alergi` varchar(40) DEFAULT '',
  `id_observation_kebiasaan` varchar(40) DEFAULT '',
  `id_observation_rpk` varchar(40) DEFAULT '',
  `id_observation_keluhan_utama` varchar(40) DEFAULT '',
  `id_observation_rps` varchar(40) DEFAULT '',
  `id_observation_kesadaran` varchar(40) DEFAULT '',
  `id_observation_td` varchar(40) DEFAULT '',
  `id_observation_nadi` varchar(40) DEFAULT '',
  `id_observation_suhu` varchar(40) DEFAULT '',
  `id_observation_rr` varchar(40) DEFAULT '',
  `id_observation_spo2` varchar(40) DEFAULT '',
  `id_observation_bb` varchar(40) DEFAULT '',
  `id_observation_tb` varchar(40) DEFAULT '',
  `id_observation_lingkar_kepala` varchar(40) DEFAULT '',
  `id_observation_sensorik` varchar(40) DEFAULT '',
  `id_observation_kognitif` varchar(40) DEFAULT '',
  `id_observation_status_fungsional` varchar(40) DEFAULT '',
  `id_observation_pernapasan` varchar(40) DEFAULT '',
  `id_observation_kardiovaskuler` varchar(40) DEFAULT '',
  `id_observation_ekg` varchar(40) DEFAULT '',
  `id_observation_persyarafan` varchar(40) DEFAULT '',
  `id_observation_perkemihan` varchar(40) DEFAULT '',
  `id_observation_pencernaan` varchar(40) DEFAULT '',
  `id_observation_diet` varchar(40) DEFAULT '',
  `id_observation_muskuloskeletal` varchar(40) DEFAULT '',
  `id_observation_integumen` varchar(40) DEFAULT '',
  `id_observation_endokrin` varchar(40) DEFAULT '',
  `id_observation_psikologis` varchar(40) DEFAULT '',
  `id_observation_hubungan` varchar(40) DEFAULT '',
  `id_observation_spiritual` varchar(40) DEFAULT '',
  `id_observation_biaya` varchar(40) DEFAULT '',
  `id_observation_laboratorium` varchar(40) DEFAULT '',
  `id_observation_radiologi` varchar(40) DEFAULT '',
  `id_observation_komunikasi` varchar(40) DEFAULT '',
  `id_observation_hambatan_belajar` varchar(40) DEFAULT '',
  `id_observation_pendidikan_pj` varchar(40) DEFAULT '',
  `id_observation_edukasi` varchar(40) DEFAULT '',
  `id_observation_risiko_jatuh` varchar(40) DEFAULT '',
  `id_observation_skrining_gizi` varchar(40) DEFAULT '',
  `id_observation_nyeri` varchar(40) DEFAULT '',
  `id_careplan_rencana` varchar(40) DEFAULT '',
  `id_composition` varchar(40) DEFAULT '',
  PRIMARY KEY (`no_rawat`),
  KEY `nip` (`nip`),
  KEY `kd_dokter` (`kd_dokter`),
  CONSTRAINT `penilaian_awal_keperawatan_intensif_dewasa_ibfk_1` FOREIGN KEY (`no_rawat`) REFERENCES `reg_periksa` (`no_rawat`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `penilaian_awal_keperawatan_intensif_dewasa_ibfk_2` FOREIGN KEY (`nip`) REFERENCES `petugas` (`nip`) ON UPDATE CASCADE,
  CONSTRAINT `penilaian_awal_keperawatan_intensif_dewasa_ibfk_3` FOREIGN KEY (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `penilaian_awal_keperawatan_intensif_neonatus` (
  `no_rawat` varchar(17) NOT NULL,
  `tanggal` datetime NOT NULL,
  `nip` varchar(20) NOT NULL,
  `kd_dokter` varchar(20) NOT NULL,
  `asal_pasien` enum('Kamar Bersalin','Kamar Operasi','IGD','Perinatologi','Rujukan Luar','Lainnya') NOT NULL,
  `keterangan_asal_pasien` varchar(50) NOT NULL,
  `cara_masuk` enum('Inkubator Transport','Baby Box','Digendong','Lainnya') NOT NULL,
  `informasi` enum('Ibu','Ayah','Keluarga Lain','Petugas/Rekam Medis Rujukan') NOT NULL,
  `ket_informasi` varchar(30) NOT NULL,
  `diagnosis_medis` varchar(150) NOT NULL,
  `alasan_masuk` varchar(150) NOT NULL,
  `alergi` varchar(80) NOT NULL,
  `gravida` varchar(2) NOT NULL,
  `partus` varchar(2) NOT NULL,
  `abortus` varchar(2) NOT NULL,
  `usia_kehamilan` varchar(2) NOT NULL,
  `anc` enum('Teratur','Tidak Teratur','Tidak Pernah') NOT NULL,
  `tempat_anc` varchar(50) NOT NULL,
  `penyakit_ibu_diabetes` enum('Tidak','Ya') NOT NULL,
  `penyakit_ibu_hipertensi_preeklamsia` enum('Tidak','Ya') NOT NULL,
  `penyakit_ibu_jantung` enum('Tidak','Ya') NOT NULL,
  `penyakit_ibu_asma` enum('Tidak','Ya') NOT NULL,
  `penyakit_ibu_tbc` enum('Tidak','Ya') NOT NULL,
  `penyakit_ibu_hepatitis_b` enum('Tidak','Ya') NOT NULL,
  `penyakit_ibu_hiv` enum('Tidak','Ya') NOT NULL,
  `penyakit_ibu_sifilis` enum('Tidak','Ya') NOT NULL,
  `penyakit_ibu_isk` enum('Tidak','Ya') NOT NULL,
  `penyakit_ibu_lainnya` varchar(100) NOT NULL,
  `obat_selama_hamil` varchar(150) NOT NULL,
  `steroid_antenatal` enum('Tidak','Ya, Lengkap','Ya, Tidak Lengkap') NOT NULL,
  `mgso4` enum('Tidak','Ya') NOT NULL,
  `golongan_darah_ibu` enum('A +','A -','B +','B -','AB +','AB -','O +','O -','-') NOT NULL,
  `kebiasaan_ibu_merokok` enum('Tidak','Ya') NOT NULL,
  `kebiasaan_ibu_alkohol` enum('Tidak','Ya') NOT NULL,
  `kebiasaan_ibu_narkoba` enum('Tidak','Ya') NOT NULL,
  `jam_lahir` varchar(5) NOT NULL,
  `tempat_lahir` enum('RS Ini','RS/Klinik Lain','Bidan/Puskesmas','Rumah') NOT NULL,
  `kelahiran` enum('Tunggal','Gemelli') NOT NULL,
  `presentasi` enum('Kepala','Bokong/Sungsang','Lintang') NOT NULL,
  `cara_persalinan` enum('Spontan','Sectio Caesarea','Vakum','Forsep','Lainnya') NOT NULL,
  `indikasi_persalinan` varchar(100) NOT NULL,
  `air_ketuban` enum('Jernih','Hijau/Mekonium','Keruh/Berbau','Darah') NOT NULL,
  `kpd` enum('Tidak','< 12 Jam','12 - 18 Jam','> 18 Jam') NOT NULL,
  `tali_pusat_lahir` enum('Segar','Layu','Simpul','Lilitan') NOT NULL,
  `apgar_1` varchar(2) NOT NULL,
  `apgar_5` varchar(2) NOT NULL,
  `apgar_10` varchar(2) NOT NULL,
  `resusitasi_langkah_awal` enum('Tidak','Ya') NOT NULL,
  `resusitasi_vtp` enum('Tidak','Ya') NOT NULL,
  `resusitasi_cpap_kamar_bersalin` enum('Tidak','Ya') NOT NULL,
  `resusitasi_intubasi` enum('Tidak','Ya') NOT NULL,
  `resusitasi_kompresi_dada` enum('Tidak','Ya') NOT NULL,
  `resusitasi_obat_adrenalin` enum('Tidak','Ya') NOT NULL,
  `mayor_ibu_demam` enum('Tidak','Ya') NOT NULL,
  `mayor_kpd_24_jam` enum('Tidak','Ya') NOT NULL,
  `mayor_ketuban_hijau` enum('Tidak','Ya') NOT NULL,
  `mayor_korioamnionitis` enum('Tidak','Ya') NOT NULL,
  `mayor_fetal_distress` enum('Tidak','Ya') NOT NULL,
  `mayor_total` tinyint(4) NOT NULL,
  `minor_kpd_12_jam` enum('Tidak','Ya') NOT NULL,
  `minor_asfiksia` enum('Tidak','Ya') NOT NULL,
  `minor_bblr` enum('Tidak','Ya') NOT NULL,
  `minor_uk_37_minggu` enum('Tidak','Ya') NOT NULL,
  `minor_gemelli` enum('Tidak','Ya') NOT NULL,
  `minor_keputihan` enum('Tidak','Ya') NOT NULL,
  `minor_isk_ibu` enum('Tidak','Ya') NOT NULL,
  `minor_ibu_suhu` enum('Tidak','Ya') NOT NULL,
  `minor_total` tinyint(4) NOT NULL,
  `bb_lahir` varchar(5) NOT NULL,
  `bb_sekarang` varchar(5) NOT NULL,
  `pb` varchar(5) NOT NULL,
  `lk` varchar(5) NOT NULL,
  `ld` varchar(5) NOT NULL,
  `lp` varchar(5) NOT NULL,
  `usia_gestasi` varchar(2) NOT NULL,
  `masa_gestasi` enum('Kurang Bulan','Cukup Bulan','Lebih Bulan') NOT NULL,
  `pertumbuhan` enum('Sesuai Masa Kehamilan','Kecil Masa Kehamilan','Besar Masa Kehamilan') NOT NULL,
  `golongan_darah_bayi` enum('A +','A -','B +','B -','AB +','AB -','O +','O -','-') NOT NULL,
  `kelainan_kongenital` varchar(100) NOT NULL,
  `keadaan_umum` enum('Baik','Sedang','Lemah','Buruk') NOT NULL,
  `aktivitas` enum('Aktif','Kurang Aktif','Letargi','Tidak Ada Respon') NOT NULL,
  `suhu` varchar(5) NOT NULL,
  `hr` varchar(5) NOT NULL,
  `rr` varchar(5) NOT NULL,
  `td` varchar(8) NOT NULL,
  `spo2_pre_duktal` varchar(5) NOT NULL,
  `spo2_post_duktal` varchar(5) NOT NULL,
  `gds` varchar(5) NOT NULL,
  `crt` varchar(5) NOT NULL,
  `termoregulasi` enum('Inkubator','Radiant Warmer','Box Bayi','Perawatan Metode Kanguru') NOT NULL,
  `suhu_alat` varchar(5) NOT NULL,
  `kelembaban` varchar(5) NOT NULL,
  `downes_skala1` enum('< 60 x/mnt','60 - 80 x/mnt','> 80 x/mnt') NOT NULL,
  `downes_nilai1` tinyint(4) NOT NULL,
  `downes_skala2` enum('Tidak Ada Retraksi','Retraksi Ringan','Retraksi Berat') NOT NULL,
  `downes_nilai2` tinyint(4) NOT NULL,
  `downes_skala3` enum('Tidak Ada Sianosis','Sianosis Hilang Dengan O2','Sianosis Menetap Walau Diberi O2') NOT NULL,
  `downes_nilai3` tinyint(4) NOT NULL,
  `downes_skala4` enum('Udara Masuk','Penurunan Ringan Udara Masuk','Tidak Ada Udara Masuk') NOT NULL,
  `downes_nilai4` tinyint(4) NOT NULL,
  `downes_skala5` enum('Tidak Merintih','Terdengar Dengan Stetoskop','Terdengar Tanpa Stetoskop') NOT NULL,
  `downes_nilai5` tinyint(4) NOT NULL,
  `downes_total` tinyint(4) NOT NULL,
  `pola_napas` enum('Teratur','Tidak Teratur','Periodik','Apnea') NOT NULL,
  `suara_napas` enum('Vesikuler','Ronchi','Wheezing','Stridor') NOT NULL,
  `episode_apnea` varchar(50) NOT NULL,
  `pernapasan_cuping_hidung` enum('Tidak Ada','Ada') NOT NULL,
  `alat_bantu_napas` enum('Tidak Ada','Nasal Kanul','Headbox','CPAP','HFNC','NIPPV','Ventilator Konvensional','HFOV') NOT NULL,
  `setting_alat_bantu_napas` varchar(100) NOT NULL,
  `ett` varchar(50) NOT NULL,
  `surfaktan` enum('Tidak','Ya') NOT NULL,
  `keterangan_surfaktan` varchar(100) NOT NULL,
  `irama_jantung` enum('Reguler','Irreguler') NOT NULL,
  `bunyi_jantung` enum('Normal','Murmur','Gallop') NOT NULL,
  `nadi_femoral` enum('Teraba Kuat','Teraba Lemah','Tidak Teraba') NOT NULL,
  `akral` enum('Hangat','Dingin') NOT NULL,
  `edema` enum('Tidak','Ya') NOT NULL,
  `warna_perfusi` enum('Merah Muda','Pucat','Sianosis Perifer','Sianosis Sentral','Mottled') NOT NULL,
  `akses_iv_perifer` enum('Tidak','Ya') NOT NULL,
  `akses_uvc` enum('Tidak','Ya') NOT NULL,
  `akses_uac` enum('Tidak','Ya') NOT NULL,
  `akses_picc` enum('Tidak','Ya') NOT NULL,
  `keterangan_akses_vaskuler` varchar(100) NOT NULL,
  `tangis` enum('Kuat','Lemah','Merintih','Melengking','Tidak Menangis') NOT NULL,
  `tonus_otot` enum('Normal','Hipotonus','Hipertonus') NOT NULL,
  `ubun_ubun_besar` enum('Datar','Cekung','Menonjol') NOT NULL,
  `kejang` enum('Tidak','Ya') NOT NULL,
  `keterangan_kejang` varchar(50) NOT NULL,
  `refleks_hisap` enum('Tidak','Ya') NOT NULL,
  `refleks_menelan` enum('Tidak','Ya') NOT NULL,
  `refleks_moro` enum('Tidak','Ya') NOT NULL,
  `refleks_rooting` enum('Tidak','Ya') NOT NULL,
  `refleks_genggam` enum('Tidak','Ya') NOT NULL,
  `pupil` varchar(50) NOT NULL,
  `abdomen` enum('Supel','Distensi','Tegang') NOT NULL,
  `bising_usus` enum('Normal','Menurun','Meningkat','Tidak Ada') NOT NULL,
  `muntah` enum('Tidak','Ya') NOT NULL,
  `residu_lambung` enum('Tidak Ada','Jernih','Susu','Hijau/Bilious','Darah') NOT NULL,
  `mekonium_pertama` enum('Belum','Sudah') NOT NULL,
  `anus` enum('Paten','Tidak Paten/Atresia') NOT NULL,
  `selang_makan` enum('Tidak Ada','OGT','NGT') NOT NULL,
  `cara_minum` enum('Puasa','Menyusu Langsung','Dot','Cup/Sendok','OGT/NGT') NOT NULL,
  `jenis_nutrisi` enum('Puasa','ASI','ASI Perah','Susu Formula','Parenteral') NOT NULL,
  `volume_frekuensi_nutrisi` varchar(100) NOT NULL,
  `bak` enum('Belum','Sudah') NOT NULL,
  `produksi_urin` varchar(50) NOT NULL,
  `genitalia` enum('Normal','Hipospadia','Epispadia','Ambigus','Hidrokel','Lainnya') NOT NULL,
  `keterangan_genitalia` varchar(50) NOT NULL,
  `warna_kulit` enum('Merah Muda','Pucat','Ikterik','Sianosis','Pletora') NOT NULL,
  `ikterik_kramer` enum('Tidak Ada','Zona 1','Zona 2','Zona 3','Zona 4','Zona 5') NOT NULL,
  `fototerapi` enum('Tidak','Ya') NOT NULL,
  `tali_pusat` enum('Segar','Basah','Kering','Kemerahan/Berbau','Terpasang Kateter Umbilikal') NOT NULL,
  `kulit` enum('Utuh','Ruam','Lecet/Luka','Memar','Petekie','Bula') NOT NULL,
  `risiko_luka_tekan_alat` varchar(100) NOT NULL,
  `gerakan` enum('Aktif','Kurang Aktif','Tidak Aktif') NOT NULL,
  `kelainan_trauma_lahir` varchar(100) NOT NULL,
  `kondisi_psikologis_orang_tua` enum('Tenang','Cemas','Takut','Sedih','Marah','Lainnya') NOT NULL,
  `keterangan_kondisi_psikologis` varchar(50) NOT NULL,
  `menerima_kondisi_bayi` enum('Menerima','Belum Menerima') NOT NULL,
  `bonding_ibu_bayi` enum('Sudah','Belum','Tidak Memungkinkan') NOT NULL,
  `ibu_dirawat_di` enum('Faskes Ini','Faskes Lain','Tidak Dirawat') NOT NULL,
  `hubungan_keluarga` enum('Baik','Tidak Baik') NOT NULL,
  `kebutuhan_spiritual` enum('Tidak Ada','Ada') NOT NULL,
  `keterangan_kebutuhan_spiritual` varchar(100) NOT NULL,
  `nilai_kepercayaan` enum('Tidak Ada','Ada') NOT NULL,
  `keterangan_nilai_kepercayaan` varchar(100) NOT NULL,
  `kendala_biaya` enum('Tidak','Ya') NOT NULL,
  `keterangan_kendala_biaya` varchar(100) NOT NULL,
  `laboratorium` varchar(500) NOT NULL,
  `radiologi` varchar(500) NOT NULL,
  `perlu_penerjemah` enum('Tidak','Ya') NOT NULL,
  `bahasa_penerjemah` varchar(30) NOT NULL,
  `pendidikan_orang_tua` enum('-','SD','SMP','SLTA','Akademi/PT','Pasca Sarjana') NOT NULL,
  `hambatan_bahasa` enum('Tidak','Ya') NOT NULL,
  `hambatan_cemas` enum('Tidak','Ya') NOT NULL,
  `hambatan_kognitif` enum('Tidak','Ya') NOT NULL,
  `hambatan_pendengaran` enum('Tidak','Ya') NOT NULL,
  `hambatan_penglihatan` enum('Tidak','Ya') NOT NULL,
  `hambatan_emosi` enum('Tidak','Ya') NOT NULL,
  `hambatan_buta_huruf` enum('Tidak','Ya') NOT NULL,
  `hambatan_budaya_spiritual_agama` enum('Tidak','Ya') NOT NULL,
  `hambatan_lainnya` varchar(50) NOT NULL,
  `belajar_menulis` enum('Tidak','Ya') NOT NULL,
  `belajar_diskusi` enum('Tidak','Ya') NOT NULL,
  `belajar_mendengar` enum('Tidak','Ya') NOT NULL,
  `belajar_demonstrasi` enum('Tidak','Ya') NOT NULL,
  `belajar_membaca` enum('Tidak','Ya') NOT NULL,
  `belajar_audio_visual` enum('Tidak','Ya') NOT NULL,
  `info_kondisi_bayi` enum('Tidak','Ya') NOT NULL,
  `info_asi` enum('Tidak','Ya') NOT NULL,
  `info_pmk` enum('Tidak','Ya') NOT NULL,
  `info_tali_pusat` enum('Tidak','Ya') NOT NULL,
  `info_pencegahan_infeksi` enum('Tidak','Ya') NOT NULL,
  `info_tanda_bahaya` enum('Tidak','Ya') NOT NULL,
  `info_lainnya` varchar(50) NOT NULL,
  `jatuh_pintu_inkubator_terkunci` enum('Tidak','Ya') NOT NULL,
  `jatuh_pagar_box_terpasang` enum('Tidak','Ya') NOT NULL,
  `jatuh_tidak_ditinggal` enum('Tidak','Ya') NOT NULL,
  `jatuh_gelang_penanda` enum('Tidak','Ya') NOT NULL,
  `jatuh_edukasi_orang_tua` enum('Tidak','Ya') NOT NULL,
  `jatuh_lainnya` varchar(100) NOT NULL,
  `gizi_skala1` enum('Tidak','Ya') NOT NULL,
  `gizi_nilai1` tinyint(4) NOT NULL,
  `gizi_skala2` enum('Tidak','Ya') NOT NULL,
  `gizi_nilai2` tinyint(4) NOT NULL,
  `gizi_skala3` enum('Tidak','Ya') NOT NULL,
  `gizi_nilai3` tinyint(4) NOT NULL,
  `gizi_skala4` enum('Tidak','Ya') NOT NULL,
  `gizi_nilai4` tinyint(4) NOT NULL,
  `gizi_total` tinyint(4) NOT NULL,
  `diberitahukan_ke_gizi` enum('Tidak','Ya') NOT NULL,
  `jam_diberitahukan_ke_gizi` varchar(5) NOT NULL,
  `dibaca_ahli_gizi` enum('Tidak','Ya') NOT NULL,
  `jam_dibaca_ahli_gizi` varchar(5) NOT NULL,
  `alat_ukur_nyeri` enum('NIPS','PIPP-R','N-PASS') NOT NULL,
  `nips_skala1` enum('Otot Relaks/Wajah Tenang','Meringis/Alis Berkerut') NOT NULL,
  `nips_nilai1` tinyint(4) NOT NULL,
  `nips_skala2` enum('Tidak Menangis','Merengek/Mengerang Lemah','Menangis Keras/Melengking/Tanpa Suara (Intubasi)') NOT NULL,
  `nips_nilai2` tinyint(4) NOT NULL,
  `nips_skala3` enum('Relaks/Bernapas Biasa','Perubahan Napas/Tidak Teratur/Menahan Napas') NOT NULL,
  `nips_nilai3` tinyint(4) NOT NULL,
  `nips_skala4` enum('Relaks','Fleksi/Ekstensi Tegang') NOT NULL,
  `nips_nilai4` tinyint(4) NOT NULL,
  `nips_skala5` enum('Relaks','Fleksi/Ekstensi Tegang') NOT NULL,
  `nips_nilai5` tinyint(4) NOT NULL,
  `nips_skala6` enum('Tidur/Bangun Tenang','Gelisah') NOT NULL,
  `nips_nilai6` tinyint(4) NOT NULL,
  `nips_total` tinyint(4) NOT NULL,
  `pippr_skala1` enum('Naik 0 - 4 x/mnt','Naik 5 - 14 x/mnt','Naik 15 - 24 x/mnt','Naik >= 25 x/mnt') NOT NULL,
  `pippr_nilai1` tinyint(4) NOT NULL,
  `pippr_skala2` enum('Turun 0 - 2 %','Turun 3 - 5 %','Turun 6 - 8 %','Turun >= 9 % Atau O2 Dinaikkan') NOT NULL,
  `pippr_nilai2` tinyint(4) NOT NULL,
  `pippr_skala3` enum('Tidak Ada (< 3 Detik)','Minimal (3 - 10 Detik)','Sedang (11 - 20 Detik)','Maksimal (> 20 Detik)') NOT NULL,
  `pippr_nilai3` tinyint(4) NOT NULL,
  `pippr_skala4` enum('Tidak Ada (< 3 Detik)','Minimal (3 - 10 Detik)','Sedang (11 - 20 Detik)','Maksimal (> 20 Detik)') NOT NULL,
  `pippr_nilai4` tinyint(4) NOT NULL,
  `pippr_skala5` enum('Tidak Ada (< 3 Detik)','Minimal (3 - 10 Detik)','Sedang (11 - 20 Detik)','Maksimal (> 20 Detik)') NOT NULL,
  `pippr_nilai5` tinyint(4) NOT NULL,
  `pippr_skala6` enum('>= 36 Minggu','32 - 35 Minggu','28 - 31 Minggu','< 28 Minggu') NOT NULL,
  `pippr_nilai6` tinyint(4) NOT NULL,
  `pippr_skala7` enum('Aktif/Bangun, Mata Terbuka, Ada Gerakan Wajah','Tenang/Bangun, Mata Terbuka, Tanpa Gerakan Wajah','Aktif/Tidur, Mata Tertutup, Ada Gerakan Wajah','Tenang/Tidur, Mata Tertutup, Tanpa Gerakan Wajah') NOT NULL,
  `pippr_nilai7` tinyint(4) NOT NULL,
  `pippr_total` tinyint(4) NOT NULL,
  `npass_skala1` enum('Tidak Menangis Dengan Stimulus Nyeri','Merintih/Menangis Minimal Dengan Stimulus Nyeri','Menangis Sesuai, Tidak Rewel','Rewel/Menangis Berkala, Dapat Ditenangkan','Melengking/Menangis Tanpa Suara Terus Menerus, Tidak Dapat Ditenangkan') NOT NULL,
  `npass_nilai1` tinyint(4) NOT NULL,
  `npass_skala2` enum('Tidak Terbangun Dengan Stimulus, Tanpa Gerakan Spontan','Terbangun Minimal Dengan Stimulus, Sedikit Gerakan Spontan','Sesuai Usia Gestasi','Gelisah, Menggeliat, Sering Terbangun','Melengkung, Menendang, Terus Terjaga/Tidak Bergerak (Tanpa Sedasi)') NOT NULL,
  `npass_nilai2` tinyint(4) NOT NULL,
  `npass_skala3` enum('Mulut Lemas, Tanpa Ekspresi','Ekspresi Minimal Dengan Stimulus','Rileks, Sesuai','Ekspresi Nyeri Sesekali','Ekspresi Nyeri Terus Menerus') NOT NULL,
  `npass_nilai3` tinyint(4) NOT NULL,
  `npass_skala4` enum('Tanpa Refleks Genggam, Tonus Flaksid','Refleks Genggam Lemah, Tonus Menurun','Tangan Dan Kaki Rileks, Tonus Normal','Jari Mengepal/Mengembang Sesekali, Tubuh Tidak Tegang','Jari Mengepal/Mengembang Terus, Tubuh Tegang') NOT NULL,
  `npass_nilai4` tinyint(4) NOT NULL,
  `npass_skala5` enum('Tanpa Variasi Dengan Stimulus, Hipoventilasi/Apnea','Variasi < 10% Dari Baseline Dengan Stimulus','Dalam Baseline/Normal Sesuai Usia Gestasi','Naik 10 - 20% Dari Baseline, SaO2 76 - 85% Dengan Stimulus, Cepat Pulih','Naik > 20% Dari Baseline, SaO2 <= 75% Dengan Stimulus, Lambat Pulih/Tidak Sinkron Ventilator') NOT NULL,
  `npass_nilai5` tinyint(4) NOT NULL,
  `npass_skala6` enum('>= 36 Minggu','32 - 35 Minggu','28 - 31 Minggu','< 28 Minggu') NOT NULL,
  `npass_nilai6` tinyint(4) NOT NULL,
  `npass_nyeri_total` tinyint(4) NOT NULL,
  `npass_sedasi_total` tinyint(4) NOT NULL,
  `lokasi_nyeri` varchar(100) NOT NULL,
  `tindakan_nyeri` varchar(150) NOT NULL,
  `rencana` varchar(1000) NOT NULL,
  `id_observation_cara_masuk` varchar(40) DEFAULT '',
  `id_observation_informasi` varchar(40) DEFAULT '',
  `id_condition_diagnosis_medis` varchar(40) DEFAULT '',
  `id_observation_alasan_masuk` varchar(40) DEFAULT '',
  `id_observation_alergi` varchar(40) DEFAULT '',
  `id_observation_kehamilan` varchar(40) DEFAULT '',
  `id_observation_penyakit_ibu` varchar(40) DEFAULT '',
  `id_observation_obat_ibu` varchar(40) DEFAULT '',
  `id_observation_golongan_darah_ibu` varchar(40) DEFAULT '',
  `id_observation_kebiasaan_ibu` varchar(40) DEFAULT '',
  `id_observation_persalinan` varchar(40) DEFAULT '',
  `id_observation_apgar_1` varchar(40) DEFAULT '',
  `id_observation_apgar_5` varchar(40) DEFAULT '',
  `id_observation_apgar_10` varchar(40) DEFAULT '',
  `id_observation_resusitasi` varchar(40) DEFAULT '',
  `id_observation_risiko_mayor` varchar(40) DEFAULT '',
  `id_observation_risiko_minor` varchar(40) DEFAULT '',
  `id_observation_bb_lahir` varchar(40) DEFAULT '',
  `id_observation_bb_sekarang` varchar(40) DEFAULT '',
  `id_observation_pb` varchar(40) DEFAULT '',
  `id_observation_lk` varchar(40) DEFAULT '',
  `id_observation_ld` varchar(40) DEFAULT '',
  `id_observation_lp` varchar(40) DEFAULT '',
  `id_observation_maturitas` varchar(40) DEFAULT '',
  `id_observation_golongan_darah_bayi` varchar(40) DEFAULT '',
  `id_observation_kelainan_kongenital` varchar(40) DEFAULT '',
  `id_observation_keadaan_umum` varchar(40) DEFAULT '',
  `id_observation_suhu` varchar(40) DEFAULT '',
  `id_observation_hr` varchar(40) DEFAULT '',
  `id_observation_rr` varchar(40) DEFAULT '',
  `id_observation_td` varchar(40) DEFAULT '',
  `id_observation_spo2_pre_duktal` varchar(40) DEFAULT '',
  `id_observation_spo2_post_duktal` varchar(40) DEFAULT '',
  `id_observation_gds` varchar(40) DEFAULT '',
  `id_observation_crt` varchar(40) DEFAULT '',
  `id_observation_termoregulasi` varchar(40) DEFAULT '',
  `id_observation_downes` varchar(40) DEFAULT '',
  `id_observation_pernapasan` varchar(40) DEFAULT '',
  `id_observation_kardiovaskuler` varchar(40) DEFAULT '',
  `id_observation_akses_vaskuler` varchar(40) DEFAULT '',
  `id_observation_persyarafan` varchar(40) DEFAULT '',
  `id_observation_pencernaan` varchar(40) DEFAULT '',
  `id_observation_nutrisi` varchar(40) DEFAULT '',
  `id_observation_perkemihan` varchar(40) DEFAULT '',
  `id_observation_genitalia` varchar(40) DEFAULT '',
  `id_observation_integumen` varchar(40) DEFAULT '',
  `id_observation_muskuloskeletal` varchar(40) DEFAULT '',
  `id_observation_psikologis` varchar(40) DEFAULT '',
  `id_observation_hubungan_keluarga` varchar(40) DEFAULT '',
  `id_observation_spiritual` varchar(40) DEFAULT '',
  `id_observation_biaya` varchar(40) DEFAULT '',
  `id_observation_laboratorium` varchar(40) DEFAULT '',
  `id_observation_radiologi` varchar(40) DEFAULT '',
  `id_observation_penerjemah` varchar(40) DEFAULT '',
  `id_observation_pendidikan` varchar(40) DEFAULT '',
  `id_observation_hambatan_belajar` varchar(40) DEFAULT '',
  `id_observation_cara_belajar` varchar(40) DEFAULT '',
  `id_observation_edukasi` varchar(40) DEFAULT '',
  `id_observation_risiko_jatuh` varchar(40) DEFAULT '',
  `id_observation_skrining_gizi` varchar(40) DEFAULT '',
  `id_observation_nyeri` varchar(40) DEFAULT '',
  `id_careplan_rencana` varchar(40) DEFAULT '',
  `id_composition` varchar(40) DEFAULT '',
  PRIMARY KEY (`no_rawat`),
  KEY `nip` (`nip`),
  KEY `kd_dokter` (`kd_dokter`),
  CONSTRAINT `penilaian_awal_keperawatan_intensif_neonatus_ibfk_1` FOREIGN KEY (`no_rawat`) REFERENCES `reg_periksa` (`no_rawat`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `penilaian_awal_keperawatan_intensif_neonatus_ibfk_2` FOREIGN KEY (`nip`) REFERENCES `petugas` (`nip`) ON UPDATE CASCADE,
  CONSTRAINT `penilaian_awal_keperawatan_intensif_neonatus_ibfk_3` FOREIGN KEY (`kd_dokter`) REFERENCES `dokter` (`kd_dokter`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `penilaian_awal_keperawatan_intensif_neonatus_masalah` (
  `no_rawat` varchar(17) NOT NULL,
  `kode_masalah` varchar(3) NOT NULL,
  `id_condition_masalah` varchar(40) DEFAULT '',
  PRIMARY KEY (`no_rawat`,`kode_masalah`),
  KEY `kode_masalah` (`kode_masalah`),
  CONSTRAINT `penilaian_awal_keperawatan_intensif_neonatus_masalah_ibfk_1` FOREIGN KEY (`no_rawat`) REFERENCES `penilaian_awal_keperawatan_intensif_neonatus` (`no_rawat`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `penilaian_awal_keperawatan_intensif_neonatus_masalah_ibfk_2` FOREIGN KEY (`kode_masalah`) REFERENCES `master_masalah_keperawatan_intensif_neonatus` (`kode_masalah`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `penilaian_awal_keperawatan_intensif_neonatus_rencana` (
  `no_rawat` varchar(17) NOT NULL,
  `kode_rencana` varchar(3) NOT NULL,
  `id_careplan_rencana` varchar(40) DEFAULT '',
  PRIMARY KEY (`no_rawat`,`kode_rencana`),
  KEY `kode_rencana` (`kode_rencana`),
  CONSTRAINT `penilaian_awal_keperawatan_intensif_neonatus_rencana_ibfk_1` FOREIGN KEY (`no_rawat`) REFERENCES `penilaian_awal_keperawatan_intensif_neonatus` (`no_rawat`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `penilaian_awal_keperawatan_intensif_neonatus_rencana_ibfk_2` FOREIGN KEY (`kode_rencana`) REFERENCES `master_rencana_keperawatan_intensif_neonatus` (`kode_rencana`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `penilaian_awal_keperawatan_invasif_non_bedah` (
  `no_rawat` varchar(17) NOT NULL,
  `tanggal` datetime NOT NULL,
  `informasi` enum('Autoanamnesis','Alloanamnesis') NOT NULL,
  `nip` varchar(20) NOT NULL,
  `diagnosis_medis` varchar(100) NOT NULL,
  `tujuan_angiografi` enum('Tidak','Ya') NOT NULL,
  `tujuan_phlebectomy` enum('Tidak','Ya') NOT NULL,
  `tujuan_dse_tee_endoskopi` enum('Tidak','Ya') NOT NULL,
  `tujuan_ptca_cath_standby_pci` enum('Tidak','Ya') NOT NULL,
  `tujuan_endovenous_laser` enum('Tidak','Ya') NOT NULL,
  `tujuan_lainnya` varchar(50) NOT NULL,
  `status_fungsional` enum('Mandiri','Jalan Dengan Bantuan','Menggunakan Kursi Roda','Menggunakan Brankar') NOT NULL,
  `keluhan_utama` varchar(500) NOT NULL,
  `status_psikologis` enum('Tenang','Takut','Gelisah','Marah','Lain-lain') NOT NULL,
  `keterangan_status_psikologis` varchar(50) NOT NULL,
  `riwayat_hipertensi` enum('Tidak','Ya') NOT NULL,
  `riwayat_asma` enum('Tidak','Ya') NOT NULL,
  `riwayat_diabetes_melitus` enum('Tidak','Ya') NOT NULL,
  `riwayat_penyakit_jantung_bawaan` enum('Tidak','Ya') NOT NULL,
  `riwayat_penyakit_ginjal` enum('Tidak','Ya') NOT NULL,
  `riwayat_kanker` enum('Tidak','Ya') NOT NULL,
  `riwayat_operasi` enum('Tidak','Ya') NOT NULL,
  `riwayat_tuberkulosis` enum('Tidak','Ya') NOT NULL,
  `warna_sputum` varchar(30) NOT NULL,
  `konsistensi_sputum` enum('-','Kental','Encer') NOT NULL,
  `jumlah_sputum` varchar(10) NOT NULL,
  `pernafasan_lainnya` varchar(50) NOT NULL,
  `muntah_darah` enum('Tidak','Ya') NOT NULL,
  `bab` enum('Normal','Hitam','Darah Segar') NOT NULL,
  `urin_24_jam` varchar(10) NOT NULL,
  `double_antiplatelet` enum('Tidak','Ya') NOT NULL,
  `lama_double_antiplatelet` varchar(30) NOT NULL,
  `beta_bloker` enum('Tidak','Ya') NOT NULL,
  `lama_beta_bloker` varchar(30) NOT NULL,
  `pengobatan_bab` enum('Tidak','Ya') NOT NULL,
  `lama_pengobatan_bab` varchar(30) NOT NULL,
  `alergi` varchar(80) NOT NULL,
  `td` varchar(8) NOT NULL,
  `nadi` varchar(5) NOT NULL,
  `saturasi` varchar(5) NOT NULL,
  `rr` varchar(5) NOT NULL,
  `suhu` varchar(5) NOT NULL,
  `allen_radialis_kanan` enum('-','Adekuat','Tidak Adekuat') NOT NULL,
  `allen_radialis_kiri` enum('-','Adekuat','Tidak Adekuat') NOT NULL,
  `dorsalis_pedis_kanan` enum('-','Adekuat','Tidak Adekuat') NOT NULL,
  `dorsalis_pedis_kiri` enum('-','Adekuat','Tidak Adekuat') NOT NULL,
  `bb` varchar(5) NOT NULL,
  `tb` varchar(5) NOT NULL,
  `nyeri` enum('Tidak','Ya') NOT NULL,
  `lokasi_nyeri` varchar(50) NOT NULL,
  `pencetus_nyeri` varchar(50) NOT NULL,
  `skala_nyeri` varchar(10) NOT NULL,
  `kualitas_nyeri` varchar(50) NOT NULL,
  `lama_nyeri` varchar(10) NOT NULL,
  `penjalaran_nyeri` enum('Tidak','Ya') NOT NULL,
  `penjalaran_nyeri_ke` varchar(50) NOT NULL,
  `edukasi_obat` enum('Tidak','Ya') NOT NULL,
  `edukasi_diet_nutrisi` enum('Tidak','Ya') NOT NULL,
  `edukasi_diagnosa_manajemen` enum('Tidak','Ya') NOT NULL,
  `edukasi_perawatan_luka` enum('Tidak','Ya') NOT NULL,
  `edukasi_rehabilitasi` enum('Tidak','Ya') NOT NULL,
  `edukasi_manajemen_nyeri` enum('Tidak','Ya') NOT NULL,
  `edukasi_diagnostik_non_invasif` enum('Tidak','Ya') NOT NULL,
  `edukasi_intervensi_non_bedah` enum('Tidak','Ya') NOT NULL,
  `edukasi_lainnya` varchar(50) NOT NULL,
  `lab_hb` varchar(15) NOT NULL,
  `lab_ht` varchar(15) NOT NULL,
  `lab_leukosit` varchar(15) NOT NULL,
  `lab_natrium` varchar(15) NOT NULL,
  `lab_ureum` varchar(15) NOT NULL,
  `lab_kreatinin` varchar(15) NOT NULL,
  `lab_hbsag` varchar(15) NOT NULL,
  `lab_kalium` varchar(15) NOT NULL,
  `lab_anti_hcv` varchar(15) NOT NULL,
  `lab_pt_inr` varchar(15) NOT NULL,
  `lab_pt_aptt` varchar(15) NOT NULL,
  `lab_gds` varchar(15) NOT NULL,
  `skor_risiko_jatuh` varchar(5) NOT NULL,
  `risiko_jatuh` enum('Risiko Rendah','Risiko Sedang','Risiko Tinggi') NOT NULL,
  `hasil_echo` enum('Tidak Ada','Ada') NOT NULL,
  `kesan_echo` varchar(200) NOT NULL,
  `masalah_penurunan_curah_jantung` enum('Tidak','Ya') NOT NULL,
  `masalah_penurunan_perfusi_jantung` enum('Tidak','Ya') NOT NULL,
  `masalah_nyeri` enum('Tidak','Ya') NOT NULL,
  `masalah_risiko_tinggi_infeksi` enum('Tidak','Ya') NOT NULL,
  `masalah_risiko_perdarahan` enum('Tidak','Ya') NOT NULL,
  `masalah_risiko_jatuh` enum('Tidak','Ya') NOT NULL,
  `rencana_manajemen_nyeri` enum('Tidak','Ya') NOT NULL,
  `rencana_monitoring_perdarahan` enum('Tidak','Ya') NOT NULL,
  `rencana_monitoring_ttv` enum('Tidak','Ya') NOT NULL,
  `rencana_monitoring_kesadaran` enum('Tidak','Ya') NOT NULL,
  `rencana_lainnya` varchar(100) NOT NULL,
  `id_observation_informasi` varchar(40) DEFAULT '',
  `id_condition_diagnosis_medis` varchar(40) DEFAULT '',
  `id_observation_tujuan` varchar(40) DEFAULT '',
  `id_observation_keluhan` varchar(40) DEFAULT '',
  `id_observation_riwayat` varchar(40) DEFAULT '',
  `id_observation_obat` varchar(40) DEFAULT '',
  `id_observation_alergi` varchar(40) DEFAULT '',
  `id_observation_status_fungsional` varchar(40) DEFAULT '',
  `id_observation_psikologis` varchar(40) DEFAULT '',
  `id_observation_td` varchar(40) DEFAULT '',
  `id_observation_nadi` varchar(40) DEFAULT '',
  `id_observation_spo2` varchar(40) DEFAULT '',
  `id_observation_rr` varchar(40) DEFAULT '',
  `id_observation_suhu` varchar(40) DEFAULT '',
  `id_observation_bb` varchar(40) DEFAULT '',
  `id_observation_tb` varchar(40) DEFAULT '',
  `id_observation_respirasi` varchar(40) DEFAULT '',
  `id_observation_gastro` varchar(40) DEFAULT '',
  `id_observation_urin` varchar(40) DEFAULT '',
  `id_observation_pulsasi` varchar(40) DEFAULT '',
  `id_observation_nyeri` varchar(40) DEFAULT '',
  `id_observation_edukasi` varchar(40) DEFAULT '',
  `id_observation_lab` varchar(40) DEFAULT '',
  `id_observation_echo` varchar(40) DEFAULT '',
  `id_observation_jatuh` varchar(40) DEFAULT '',
  `id_observation_masalah` varchar(40) DEFAULT '',
  `id_careplan_rencana` varchar(40) DEFAULT '',
  `id_composition` varchar(40) DEFAULT '',
  PRIMARY KEY (`no_rawat`),
  KEY `nip` (`nip`),
  CONSTRAINT `penilaian_awal_keperawatan_invasif_non_bedah_ibfk_1` FOREIGN KEY (`no_rawat`) REFERENCES `reg_periksa` (`no_rawat`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `penilaian_awal_keperawatan_invasif_non_bedah_ibfk_2` FOREIGN KEY (`nip`) REFERENCES `petugas` (`nip`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `satu_sehat_mapping_diet` (
  `kd_diet` varchar(3) NOT NULL,
  `code` varchar(20) NOT NULL,
  `system` varchar(100) NOT NULL,
  `display` varchar(100) NOT NULL,
  PRIMARY KEY (`kd_diet`),
  CONSTRAINT `satu_sehat_mapping_diet_ibfk_1` FOREIGN KEY (`kd_diet`) REFERENCES `diet` (`kd_diet`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `satu_sehat_mapping_penjab` (
  `kd_pj` char(3) NOT NULL,
  `id_organization` varchar(40) NOT NULL,
  `code` varchar(30) NOT NULL,
  `system` varchar(100) NOT NULL,
  `display` varchar(100) NOT NULL,
  `nama_organization` varchar(100) NOT NULL,
  PRIMARY KEY (`kd_pj`),
  CONSTRAINT `satu_sehat_mapping_penjab_ibfk_1` FOREIGN KEY (`kd_pj`) REFERENCES `penjab` (`kd_pj`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `skrining_instrumen_mental_emosional` (
  `no_rawat` varchar(17) NOT NULL,
  `tanggal` datetime NOT NULL,
  `nip` varchar(20) NOT NULL,
  `pernyataanmentalemosional1` enum('Tidak','Ya') DEFAULT NULL,
  `nilai_mental_emosional1` tinyint(4) DEFAULT NULL,
  `pernyataanmentalemosional2` enum('Tidak','Ya') DEFAULT NULL,
  `nilai_mental_emosional2` tinyint(4) DEFAULT NULL,
  `pernyataanmentalemosional3` enum('Tidak','Ya') DEFAULT NULL,
  `nilai_mental_emosional3` tinyint(4) DEFAULT NULL,
  `pernyataanmentalemosional4` enum('Tidak','Ya') DEFAULT NULL,
  `nilai_mental_emosional4` tinyint(4) DEFAULT NULL,
  `pernyataanmentalemosional5` enum('Tidak','Ya') DEFAULT NULL,
  `nilai_mental_emosional5` tinyint(4) DEFAULT NULL,
  `pernyataanmentalemosional6` enum('Tidak','Ya') DEFAULT NULL,
  `nilai_mental_emosional6` tinyint(4) DEFAULT NULL,
  `nilai_total_mental_emosional` tinyint(4) DEFAULT NULL,
  `kesimpulan` varchar(100) DEFAULT NULL,
  `id_observation_mental1` varchar(40) DEFAULT '',
  `id_observation_mental2` varchar(40) DEFAULT '',
  `id_observation_mental3` varchar(40) DEFAULT '',
  `id_observation_mental4` varchar(40) DEFAULT '',
  `id_observation_mental5` varchar(40) DEFAULT '',
  `id_observation_mental6` varchar(40) DEFAULT '',
  `id_observation_total` varchar(40) DEFAULT '',
  `id_observation_kesimpulan` varchar(40) DEFAULT '',
  `id_observation_petugas` varchar(40) DEFAULT '',
  `id_composition` varchar(40) DEFAULT '',
  PRIMARY KEY (`no_rawat`),
  KEY `nip` (`nip`),
  CONSTRAINT `skrining_instrumen_mental_emosional_ibfk_1` FOREIGN KEY (`no_rawat`) REFERENCES `reg_periksa` (`no_rawat`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `skrining_instrumen_mental_emosional_ibfk_2` FOREIGN KEY (`nip`) REFERENCES `petugas` (`nip`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `zis_keterangan_kepemilikan_rumah_penerima_dankes` (
  `kode` char(3) NOT NULL,
  `keterangan` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- Add absent columns only; INFORMATION_SCHEMA checks make this safe to rerun.
SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_cara_masuk') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_cara_masuk` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_informasi') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_informasi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_keluhan_utama') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_keluhan_utama` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_prenatal') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_prenatal` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_intranatal') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_intranatal` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_apgar') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_apgar` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_bb_lahir') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_bb_lahir` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_pb_lahir') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_pb_lahir` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_lk_lahir') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_lk_lahir` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_ld_lahir') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_ld_lahir` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_lp_lahir') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_lp_lahir` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_risiko_infeksi') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_risiko_infeksi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_nutrisi') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_nutrisi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_eliminasi') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_eliminasi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_alergi') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_alergi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_rpk') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_rpk` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_imunisasi') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_imunisasi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_riwayat_transfusi') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_riwayat_transfusi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_kebiasaan_ibu') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_kebiasaan_ibu` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_kesadaran') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_kesadaran` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_td') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_td` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_suhu') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_suhu` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_hr') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_hr` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_rr') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_rr` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_spo2') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_spo2` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_down_score') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_down_score` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_bb') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_bb` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_tb') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_tb` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_lk') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_lk` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_ld') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_ld` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_lp') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_lp` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_golongan_darah') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_golongan_darah` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_saraf_pusat') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_saraf_pusat` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_kardiovaskuler') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_kardiovaskuler` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_respirasi') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_respirasi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_gastrointestinal') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_gastrointestinal` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_neurologi') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_neurologi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_integumen') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_integumen` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_reproduksi') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_reproduksi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_muskuloskeletal') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_muskuloskeletal` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_psikologis') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_psikologis` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_status_menikah') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_status_menikah` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_pekerjaan') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_pekerjaan` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_kepercayaan') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_kepercayaan` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_pendidikan') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_pendidikan` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_pembayaran') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_pembayaran` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_tinggal_bersama') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_tinggal_bersama` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_bahasa') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_bahasa` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_hambatan_belajar') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_hambatan_belajar` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_cara_belajar') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_cara_belajar` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_edukasi') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_edukasi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_skrining_gizi') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_skrining_gizi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_risiko_jatuh') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_risiko_jatuh` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_nyeri') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_nyeri` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_observation_perencanaan_pulang') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_observation_perencanaan_pulang` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_careplan_rencana') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_careplan_rencana` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus' AND COLUMN_NAME = 'id_composition') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus` ADD COLUMN `id_composition` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus_masalah' AND COLUMN_NAME = 'id_condition_masalah') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus_masalah` ADD COLUMN `id_condition_masalah` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'penilaian_awal_keperawatan_ranap_neonatus_rencana' AND COLUMN_NAME = 'id_careplan_rencana') = 0, 'ALTER TABLE `penilaian_awal_keperawatan_ranap_neonatus_rencana` ADD COLUMN `id_careplan_rencana` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'satu_sehat_coverage' AND COLUMN_NAME = 'no_rkm_medis') = 0, 'ALTER TABLE `satu_sehat_coverage` ADD COLUMN `no_rkm_medis` varchar(15) NOT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'satu_sehat_coverage' AND COLUMN_NAME = 'kd_pj') = 0, 'ALTER TABLE `satu_sehat_coverage` ADD COLUMN `kd_pj` char(3) NOT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'satu_sehat_coverage' AND COLUMN_NAME = 'no_peserta') = 0, 'ALTER TABLE `satu_sehat_coverage` ADD COLUMN `no_peserta` varchar(50) NOT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'satu_sehat_coverage' AND COLUMN_NAME = 'status') = 0, 'ALTER TABLE `satu_sehat_coverage` ADD COLUMN `status` varchar(20) NOT NULL DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'satu_sehat_mapping_diet' AND COLUMN_NAME = 'code') = 0, 'ALTER TABLE `satu_sehat_mapping_diet` ADD COLUMN `code` varchar(20) NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'satu_sehat_mapping_diet' AND COLUMN_NAME = 'system') = 0, 'ALTER TABLE `satu_sehat_mapping_diet` ADD COLUMN `system` varchar(100) NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'satu_sehat_mapping_diet' AND COLUMN_NAME = 'display') = 0, 'ALTER TABLE `satu_sehat_mapping_diet` ADD COLUMN `display` varchar(100) NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_condition_diagnosa') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_condition_diagnosa` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_gpa') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_gpa` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_riwayat_sc') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_riwayat_sc` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_pervaginam') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_pervaginam` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_tbj') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_tbj` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_presentasi_janin') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_presentasi_janin` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_inklusi_riwayat_sc') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_inklusi_riwayat_sc` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_inklusi_panggul') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_inklusi_panggul` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_inklusi_janin') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_inklusi_janin` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_inklusi_tbj') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_inklusi_tbj` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_eksklusi_klasik') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_eksklusi_klasik` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_eksklusi_sc2x') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_eksklusi_sc2x` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_eksklusi_plasenta') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_eksklusi_plasenta` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_edukasi') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_edukasi` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_keterangan') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_keterangan` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_observation_dokter') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_observation_dokter` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_careplan_kesimpulan') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_careplan_kesimpulan` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'skrining_tolac' AND COLUMN_NAME = 'id_composition') = 0, 'ALTER TABLE `skrining_tolac` ADD COLUMN `id_composition` varchar(40) DEFAULT ''''', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'satu_sehat_mapping_diet') = 0, 'ALTER TABLE `user` ADD COLUMN `satu_sehat_mapping_diet` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'penilaian_awal_fungsi_kognitif_moca_ina') = 0, 'ALTER TABLE `user` ADD COLUMN `penilaian_awal_fungsi_kognitif_moca_ina` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'satu_sehat_mapping_penjab') = 0, 'ALTER TABLE `user` ADD COLUMN `satu_sehat_mapping_penjab` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'satu_sehat_coverage') = 0, 'ALTER TABLE `user` ADD COLUMN `satu_sehat_coverage` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'penilaian_awal_keperawatan_intensif_dewasa') = 0, 'ALTER TABLE `user` ADD COLUMN `penilaian_awal_keperawatan_intensif_dewasa` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'master_masalah_keperawatan_intensif') = 0, 'ALTER TABLE `user` ADD COLUMN `master_masalah_keperawatan_intensif` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'master_rencana_keperawatan_intensif') = 0, 'ALTER TABLE `user` ADD COLUMN `master_rencana_keperawatan_intensif` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'penilaian_awal_keperawatan_intensif_anak') = 0, 'ALTER TABLE `user` ADD COLUMN `penilaian_awal_keperawatan_intensif_anak` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'master_masalah_keperawatan_intensif_anak') = 0, 'ALTER TABLE `user` ADD COLUMN `master_masalah_keperawatan_intensif_anak` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'master_rencana_keperawatan_intensif_anak') = 0, 'ALTER TABLE `user` ADD COLUMN `master_rencana_keperawatan_intensif_anak` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'penilaian_awal_keperawatan_intensif_neonatus') = 0, 'ALTER TABLE `user` ADD COLUMN `penilaian_awal_keperawatan_intensif_neonatus` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'master_masalah_keperawatan_intensif_neonatus') = 0, 'ALTER TABLE `user` ADD COLUMN `master_masalah_keperawatan_intensif_neonatus` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'master_rencana_keperawatan_intensif_neonatus') = 0, 'ALTER TABLE `user` ADD COLUMN `master_rencana_keperawatan_intensif_neonatus` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

-- Preserve legacy SNOMED data without replacing values already migrated.
SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'satu_sehat_mapping_diet' AND COLUMN_NAME = 'snomed_code') > 0, 'UPDATE `satu_sehat_mapping_diet` SET `code` = COALESCE(NULLIF(`code`, ''''), NULLIF(`snomed_code`, ''''))', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'satu_sehat_mapping_diet' AND COLUMN_NAME = 'snomed_display') > 0, 'UPDATE `satu_sehat_mapping_diet` SET `display` = COALESCE(NULLIF(`display`, ''''), NULLIF(`snomed_display`, ''''))', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

UPDATE `satu_sehat_mapping_diet`
SET `system` = 'http://snomed.info/sct'
WHERE `system` IS NULL OR TRIM(`system`) = '';

-- Backfill mappings from the old database dump when a diet mapping is missing.
-- Existing non-empty mappings are retained; only blank fields are filled.
INSERT INTO `satu_sehat_mapping_diet` (
    `kd_diet`,
    `snomed_code`,
    `snomed_display`,
    `code`,
    `system`,
    `display`
)
SELECT
    `legacy_mapping`.`kd_diet`,
    `legacy_mapping`.`code` AS `snomed_code`,
    `legacy_mapping`.`display` AS `snomed_display`,
    `legacy_mapping`.`code`,
    'http://snomed.info/sct',
    `legacy_mapping`.`display`
FROM (
    SELECT 'D01' AS `kd_diet`, '14627000' AS `code`, 'Increased protein diet' AS `display`
    UNION ALL SELECT 'D18', '83813007', 'Tube feeding diet'
    UNION ALL SELECT 'D20', '160670007', 'Diabetic diet'
    UNION ALL SELECT 'D32', '170745003', 'Diet controlled diabetes mellitus'
    UNION ALL SELECT 'D45', '315207000', 'Diabetic lipid lowering diet'
    UNION ALL SELECT 'D50', '278904002', 'Hemodialysis diet'
    UNION ALL SELECT 'D51', '699829004', 'High energy diet education'
    UNION ALL SELECT 'D52', '39545002', 'Low cholesterol-low saturated fat diet'
    UNION ALL SELECT 'D53', '226115004', 'Lipid-lowering diet'
    UNION ALL SELECT 'D54', '197028009', 'Dietetic gastritis (disorder)'
    UNION ALL SELECT 'D55', '22745007', 'Purine restricted diet'
    UNION ALL SELECT 'D56', '66539004', 'Carbohydrate restricted diet'
    UNION ALL SELECT 'D57', '16208003', 'Low fat diet'
    UNION ALL SELECT 'D60', '182957001', 'Low salt diet - prophylaxis (regime/therapy)'
    UNION ALL SELECT 'D61', '10888001', 'Liquid diet'
    UNION ALL SELECT 'D62', '78150000', 'Soft diet'
    UNION ALL SELECT 'D63', '161035003', 'Not on a special diet'
    UNION ALL SELECT 'D64', '160675002', 'Low residue diet'
    UNION ALL SELECT 'D70', '160673009', 'Low protein diet'
) AS `legacy_mapping`
INNER JOIN `diet` ON `diet`.`kd_diet` = `legacy_mapping`.`kd_diet`
ON DUPLICATE KEY UPDATE
    `snomed_code`    = IF(TRIM(COALESCE(`satu_sehat_mapping_diet`.`snomed_code`, '')) = '', VALUES(`snomed_code`), `satu_sehat_mapping_diet`.`snomed_code`),
    `snomed_display` = IF(TRIM(COALESCE(`satu_sehat_mapping_diet`.`snomed_display`, '')) = '', VALUES(`snomed_display`), `satu_sehat_mapping_diet`.`snomed_display`),
    `code`           = IF(TRIM(COALESCE(`satu_sehat_mapping_diet`.`code`, '')) = '', VALUES(`code`), `satu_sehat_mapping_diet`.`code`),
    `system`         = IF(TRIM(COALESCE(`satu_sehat_mapping_diet`.`system`, '')) = '', VALUES(`system`), `satu_sehat_mapping_diet`.`system`),
    `display`        = IF(TRIM(COALESCE(`satu_sehat_mapping_diet`.`display`, '')) = '', VALUES(`display`), `satu_sehat_mapping_diet`.`display`);-- Match repository NOT NULL definitions only after all legacy values are migrated.
SET @sik_schema_ddl = IF(
    (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'satu_sehat_mapping_diet' AND COLUMN_NAME = 'snomed_code') > 0
    AND (SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'satu_sehat_mapping_diet' AND COLUMN_NAME = 'snomed_display') > 0
    AND (SELECT COUNT(*) FROM `satu_sehat_mapping_diet` WHERE `code` IS NULL OR `system` IS NULL OR `display` IS NULL) = 0,
    'ALTER TABLE `satu_sehat_mapping_diet` MODIFY COLUMN `code` varchar(20) NOT NULL, MODIFY COLUMN `system` varchar(100) NOT NULL, MODIFY COLUMN `display` varchar(100) NOT NULL',
    'DO 0'
);
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET FOREIGN_KEY_CHECKS=1;

SELECT
    'satu_sehat_mapping_diet columns' AS `migration_check`,
    IF(COUNT(*) = 3, 'OK', 'MISSING') AS `status`
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME = 'satu_sehat_mapping_diet'
  AND COLUMN_NAME IN ('code', 'system', 'display')
UNION ALL
SELECT
    'user.satu_sehat_mapping_diet' AS `migration_check`,
    IF(COUNT(*) = 1, 'OK', 'MISSING') AS `status`
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME = 'user'
  AND COLUMN_NAME = 'satu_sehat_mapping_diet'
UNION ALL
SELECT
    'satu_sehat_mapping_penjab table' AS `migration_check`,
    IF(COUNT(*) = 1, 'OK', 'MISSING') AS `status`
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME = 'satu_sehat_mapping_penjab';

SELECT
    COUNT(*) AS `total_diet_mappings`,
    COALESCE(SUM(`code` IS NULL OR TRIM(`code`) = ''), 0) AS `mappings_without_code`,
    COALESCE(SUM(`display` IS NULL OR TRIM(`display`) = ''), 0) AS `mappings_without_display`
FROM `satu_sehat_mapping_diet`;
