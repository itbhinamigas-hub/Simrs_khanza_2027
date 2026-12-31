-- Additive schema migration for RKO and VEN.
-- Back up the database before applying this migration.
USE `sik_migas`;

SET FOREIGN_KEY_CHECKS=0;

CREATE TABLE IF NOT EXISTS `rencana_kebutuhan_obat` (
  `no_rencana` varchar(20) NOT NULL,
  `tanggal` date NOT NULL,
  `tahun_rencana` smallint(4) NOT NULL,
  `nip` varchar(20) NOT NULL,
  `lead_time` double NOT NULL,
  `keterangan` varchar(150) NOT NULL,
  PRIMARY KEY (`no_rencana`),
  KEY `nip` (`nip`),
  KEY `tanggal` (`tanggal`),
  CONSTRAINT `rencana_kebutuhan_obat_ibfk_1` FOREIGN KEY (`nip`) REFERENCES `pegawai` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `detail_rencana_kebutuhan_obat` (
  `no_rencana` varchar(20) NOT NULL,
  `kode_brng` varchar(15) NOT NULL,
  `kode_sat` char(4) NOT NULL,
  `sisa_stok` double NOT NULL,
  `prediksi_pengadaan` double NOT NULL,
  `pemakaian_rata` double NOT NULL,
  `kelas_abc` enum('A','B','C') NOT NULL,
  `kategori_ven` enum('V','E','N') NOT NULL,
  `persen_buffer` double NOT NULL,
  `prediksi_sisa_stok` double NOT NULL,
  `jumlah_kebutuhan` double NOT NULL,
  `rencana_kebutuhan` double NOT NULL,
  `rencana_pengadaan` double NOT NULL,
  `rencana_pengadaan_lalu` double NOT NULL,
  `realisasi_pengadaan` double NOT NULL,
  `h_beli` double NOT NULL,
  `total` double NOT NULL,
  `keterangan` varchar(100) NOT NULL,
  PRIMARY KEY (`no_rencana`,`kode_brng`),
  KEY `kode_brng` (`kode_brng`),
  KEY `kode_sat` (`kode_sat`),
  CONSTRAINT `detail_rencana_kebutuhan_obat_ibfk_1` FOREIGN KEY (`no_rencana`) REFERENCES `rencana_kebutuhan_obat` (`no_rencana`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `detail_rencana_kebutuhan_obat_ibfk_2` FOREIGN KEY (`kode_brng`) REFERENCES `databarang` (`kode_brng`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `detail_rencana_kebutuhan_obat_ibfk_3` FOREIGN KEY (`kode_sat`) REFERENCES `kodesatuan` (`kode_sat`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

CREATE TABLE IF NOT EXISTS `ven_barang_medis` (
  `kode_brng` varchar(15) NOT NULL,
  `kategori_ven` enum('V','E','N') NOT NULL,
  PRIMARY KEY (`kode_brng`),
  CONSTRAINT `ven_barang_medis_ibfk_1` FOREIGN KEY (`kode_brng`) REFERENCES `databarang` (`kode_brng`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'riwayat_barang_medis' AND INDEX_NAME = 'tanggal') = 0, 'ALTER TABLE `riwayat_barang_medis` ADD INDEX `tanggal` (`tanggal`)', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET @sik_schema_ddl = IF((SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user' AND COLUMN_NAME = 'rencana_kebutuhan_obat') = 0, 'ALTER TABLE `user` ADD COLUMN `rencana_kebutuhan_obat` enum(''true'',''false'') DEFAULT NULL', 'DO 0');
PREPARE sik_schema_stmt FROM @sik_schema_ddl;
EXECUTE sik_schema_stmt;
DEALLOCATE PREPARE sik_schema_stmt;

SET FOREIGN_KEY_CHECKS=1;

SELECT
    'rencana_kebutuhan_obat table' AS `migration_check`,
    IF(COUNT(*) = 1, 'OK', 'MISSING') AS `status`
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME = 'rencana_kebutuhan_obat'
UNION ALL
SELECT
    'detail_rencana_kebutuhan_obat table' AS `migration_check`,
    IF(COUNT(*) = 1, 'OK', 'MISSING') AS `status`
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME = 'detail_rencana_kebutuhan_obat'
UNION ALL
SELECT
    'ven_barang_medis table' AS `migration_check`,
    IF(COUNT(*) = 1, 'OK', 'MISSING') AS `status`
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME = 'ven_barang_medis'
UNION ALL
SELECT
    'user.rencana_kebutuhan_obat' AS `migration_check`,
    IF(COUNT(*) = 1, 'OK', 'MISSING') AS `status`
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME = 'user'
  AND COLUMN_NAME = 'rencana_kebutuhan_obat'
UNION ALL
SELECT
    'riwayat_barang_medis.tanggal index' AS `migration_check`,
    IF(COUNT(*) > 0, 'OK', 'MISSING') AS `status`
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME = 'riwayat_barang_medis'
  AND INDEX_NAME = 'tanggal';
