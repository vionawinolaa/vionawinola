-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 29, 2026 at 06:20 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `viona_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `master_departemen`
--

CREATE TABLE `master_departemen` (
  `id_departemen` int(11) NOT NULL,
  `kode_departemen` varchar(20) NOT NULL,
  `nama_departemen` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `master_divisi`
--

CREATE TABLE `master_divisi` (
  `id_divisi` int(11) NOT NULL,
  `kode_divisi` varchar(20) NOT NULL,
  `nama_divisi` varchar(100) NOT NULL,
  `id_departemen` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `master_jabatan`
--

CREATE TABLE `master_jabatan` (
  `id_jabatan` int(11) NOT NULL,
  `kode_jabatan` varchar(20) NOT NULL,
  `nama_jabatan` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `master_kendaraan`
--

CREATE TABLE `master_kendaraan` (
  `id_kendaraan` int(11) NOT NULL,
  `plat_nomor` varchar(20) NOT NULL,
  `id_tipe_kendaraan` int(11) DEFAULT NULL,
  `merk` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `master_lokasi_proyek`
--

CREATE TABLE `master_lokasi_proyek` (
  `id_lokasi` int(11) NOT NULL,
  `kode_lokasi` varchar(20) NOT NULL,
  `nama_lokasi` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `master_pic`
--

CREATE TABLE `master_pic` (
  `id_pic` int(11) NOT NULL,
  `kode_pic` varchar(20) NOT NULL,
  `nama_pic` varchar(100) NOT NULL,
  `jabatan` varchar(100) DEFAULT NULL,
  `kontak` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `master_tipe_kendaraan`
--

CREATE TABLE `master_tipe_kendaraan` (
  `id_tipe_kendaraan` int(11) NOT NULL,
  `kode_tipe` varchar(20) NOT NULL,
  `nama_tipe` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `master_vendor`
--

CREATE TABLE `master_vendor` (
  `id_vendor` int(11) NOT NULL,
  `kode_vendor` varchar(20) NOT NULL,
  `nama_vendor` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL,
  `telepon` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_absensi`
--

CREATE TABLE `transaksi_absensi` (
  `id_absensi` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `id_pic` int(11) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_pemakaian_kendaraan`
--

CREATE TABLE `transaksi_pemakaian_kendaraan` (
  `id_pemakaian` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `id_kendaraan` int(11) DEFAULT NULL,
  `id_lokasi` int(11) DEFAULT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_pemasukan_material`
--

CREATE TABLE `transaksi_pemasukan_material` (
  `id_pemasukan` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `nama_material` varchar(100) DEFAULT NULL,
  `jumlah` int(11) DEFAULT NULL,
  `satuan` varchar(20) DEFAULT NULL,
  `id_vendor` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_pengeluaran_material`
--

CREATE TABLE `transaksi_pengeluaran_material` (
  `id_pengeluaran` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `nama_material` varchar(100) DEFAULT NULL,
  `jumlah` int(11) DEFAULT NULL,
  `satuan` varchar(20) DEFAULT NULL,
  `id_lokasi` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_permintaan_material`
--

CREATE TABLE `transaksi_permintaan_material` (
  `id_permintaan` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `nama_material` varchar(100) DEFAULT NULL,
  `jumlah` int(11) DEFAULT NULL,
  `satuan` varchar(20) DEFAULT NULL,
  `id_lokasi` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `master_departemen`
--
ALTER TABLE `master_departemen`
  ADD PRIMARY KEY (`id_departemen`),
  ADD UNIQUE KEY `kode_departemen` (`kode_departemen`);

--
-- Indexes for table `master_divisi`
--
ALTER TABLE `master_divisi`
  ADD PRIMARY KEY (`id_divisi`),
  ADD UNIQUE KEY `kode_divisi` (`kode_divisi`),
  ADD KEY `id_departemen` (`id_departemen`);

--
-- Indexes for table `master_jabatan`
--
ALTER TABLE `master_jabatan`
  ADD PRIMARY KEY (`id_jabatan`),
  ADD UNIQUE KEY `kode_jabatan` (`kode_jabatan`);

--
-- Indexes for table `master_kendaraan`
--
ALTER TABLE `master_kendaraan`
  ADD PRIMARY KEY (`id_kendaraan`),
  ADD UNIQUE KEY `plat_nomor` (`plat_nomor`),
  ADD KEY `id_tipe_kendaraan` (`id_tipe_kendaraan`);

--
-- Indexes for table `master_lokasi_proyek`
--
ALTER TABLE `master_lokasi_proyek`
  ADD PRIMARY KEY (`id_lokasi`),
  ADD UNIQUE KEY `kode_lokasi` (`kode_lokasi`);

--
-- Indexes for table `master_pic`
--
ALTER TABLE `master_pic`
  ADD PRIMARY KEY (`id_pic`),
  ADD UNIQUE KEY `kode_pic` (`kode_pic`);

--
-- Indexes for table `master_tipe_kendaraan`
--
ALTER TABLE `master_tipe_kendaraan`
  ADD PRIMARY KEY (`id_tipe_kendaraan`),
  ADD UNIQUE KEY `kode_tipe` (`kode_tipe`);

--
-- Indexes for table `master_vendor`
--
ALTER TABLE `master_vendor`
  ADD PRIMARY KEY (`id_vendor`),
  ADD UNIQUE KEY `kode_vendor` (`kode_vendor`);

--
-- Indexes for table `transaksi_absensi`
--
ALTER TABLE `transaksi_absensi`
  ADD PRIMARY KEY (`id_absensi`),
  ADD KEY `id_pic` (`id_pic`);

--
-- Indexes for table `transaksi_pemakaian_kendaraan`
--
ALTER TABLE `transaksi_pemakaian_kendaraan`
  ADD PRIMARY KEY (`id_pemakaian`),
  ADD KEY `id_kendaraan` (`id_kendaraan`),
  ADD KEY `id_lokasi` (`id_lokasi`);

--
-- Indexes for table `transaksi_pemasukan_material`
--
ALTER TABLE `transaksi_pemasukan_material`
  ADD PRIMARY KEY (`id_pemasukan`),
  ADD KEY `id_vendor` (`id_vendor`);

--
-- Indexes for table `transaksi_pengeluaran_material`
--
ALTER TABLE `transaksi_pengeluaran_material`
  ADD PRIMARY KEY (`id_pengeluaran`),
  ADD KEY `id_lokasi` (`id_lokasi`);

--
-- Indexes for table `transaksi_permintaan_material`
--
ALTER TABLE `transaksi_permintaan_material`
  ADD PRIMARY KEY (`id_permintaan`),
  ADD KEY `id_lokasi` (`id_lokasi`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `master_departemen`
--
ALTER TABLE `master_departemen`
  MODIFY `id_departemen` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `master_divisi`
--
ALTER TABLE `master_divisi`
  MODIFY `id_divisi` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `master_jabatan`
--
ALTER TABLE `master_jabatan`
  MODIFY `id_jabatan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `master_kendaraan`
--
ALTER TABLE `master_kendaraan`
  MODIFY `id_kendaraan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `master_lokasi_proyek`
--
ALTER TABLE `master_lokasi_proyek`
  MODIFY `id_lokasi` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `master_pic`
--
ALTER TABLE `master_pic`
  MODIFY `id_pic` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `master_tipe_kendaraan`
--
ALTER TABLE `master_tipe_kendaraan`
  MODIFY `id_tipe_kendaraan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `master_vendor`
--
ALTER TABLE `master_vendor`
  MODIFY `id_vendor` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaksi_absensi`
--
ALTER TABLE `transaksi_absensi`
  MODIFY `id_absensi` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaksi_pemakaian_kendaraan`
--
ALTER TABLE `transaksi_pemakaian_kendaraan`
  MODIFY `id_pemakaian` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaksi_pemasukan_material`
--
ALTER TABLE `transaksi_pemasukan_material`
  MODIFY `id_pemasukan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaksi_pengeluaran_material`
--
ALTER TABLE `transaksi_pengeluaran_material`
  MODIFY `id_pengeluaran` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaksi_permintaan_material`
--
ALTER TABLE `transaksi_permintaan_material`
  MODIFY `id_permintaan` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `master_divisi`
--
ALTER TABLE `master_divisi`
  ADD CONSTRAINT `master_divisi_ibfk_1` FOREIGN KEY (`id_departemen`) REFERENCES `master_departemen` (`id_departemen`);

--
-- Constraints for table `master_kendaraan`
--
ALTER TABLE `master_kendaraan`
  ADD CONSTRAINT `master_kendaraan_ibfk_1` FOREIGN KEY (`id_tipe_kendaraan`) REFERENCES `master_tipe_kendaraan` (`id_tipe_kendaraan`);

--
-- Constraints for table `transaksi_absensi`
--
ALTER TABLE `transaksi_absensi`
  ADD CONSTRAINT `transaksi_absensi_ibfk_1` FOREIGN KEY (`id_pic`) REFERENCES `master_pic` (`id_pic`);

--
-- Constraints for table `transaksi_pemakaian_kendaraan`
--
ALTER TABLE `transaksi_pemakaian_kendaraan`
  ADD CONSTRAINT `transaksi_pemakaian_kendaraan_ibfk_1` FOREIGN KEY (`id_kendaraan`) REFERENCES `master_kendaraan` (`id_kendaraan`),
  ADD CONSTRAINT `transaksi_pemakaian_kendaraan_ibfk_2` FOREIGN KEY (`id_lokasi`) REFERENCES `master_lokasi_proyek` (`id_lokasi`);

--
-- Constraints for table `transaksi_pemasukan_material`
--
ALTER TABLE `transaksi_pemasukan_material`
  ADD CONSTRAINT `transaksi_pemasukan_material_ibfk_1` FOREIGN KEY (`id_vendor`) REFERENCES `master_vendor` (`id_vendor`);

--
-- Constraints for table `transaksi_pengeluaran_material`
--
ALTER TABLE `transaksi_pengeluaran_material`
  ADD CONSTRAINT `transaksi_pengeluaran_material_ibfk_1` FOREIGN KEY (`id_lokasi`) REFERENCES `master_lokasi_proyek` (`id_lokasi`);

--
-- Constraints for table `transaksi_permintaan_material`
--
ALTER TABLE `transaksi_permintaan_material`
  ADD CONSTRAINT `transaksi_permintaan_material_ibfk_1` FOREIGN KEY (`id_lokasi`) REFERENCES `master_lokasi_proyek` (`id_lokasi`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
