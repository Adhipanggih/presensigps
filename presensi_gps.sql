-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 14 Agu 2025 pada 13.59
-- Versi server: 10.4.28-MariaDB
-- Versi PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `presensi_gps`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `karyawan`
--

CREATE TABLE `karyawan` (
  `nik` char(18) NOT NULL DEFAULT '0',
  `nama_lengkap` varchar(100) NOT NULL,
  `jabatan` varchar(20) NOT NULL,
  `no_hp` varchar(13) NOT NULL,
  `foto` varchar(30) DEFAULT NULL,
  `kode_dept` char(3) NOT NULL,
  `kode_cabang` char(3) DEFAULT NULL,
  `status_location` char(1) NOT NULL DEFAULT '1',
  `status_jam_kerja` char(1) NOT NULL DEFAULT '1',
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data untuk tabel `karyawan`
--

INSERT INTO `karyawan` (`nik`, `nama_lengkap`, `jabatan`, `no_hp`, `foto`, `kode_dept`, `kode_cabang`, `status_location`, `status_jam_kerja`, `password`, `remember_token`) VALUES
('12349', 'Daffa', 'Staff IT', '0899999', '12349.jpg', 'IT', 'BDG', '1', '0', '$2y$10$r9UwFWkuhIraL2MUgnkqKu2KkDyD87QI.7F1BkiNOG.rTpPCxzs76', NULL),
('22-01', 'Abdurahman S', 'IT', '089888877771', NULL, 'IT', 'BDG', '0', '0', '$2y$10$dEJq6.vZ0Sz3f2jYPcbucubLc2ps0iFZShWlrkcn8gWVXM1Nykgxi', NULL),
('2222', 'Zmjkk', 'Sekretaris', '11111111', NULL, 'KAR', 'SMA', '1', '1', '$2y$10$8McJDv8F8TzKLtbSXsh0muLWcnPLNyfhpIHnPzwTZzNbsMc1vQMOe', NULL),
('687999', 'Adi Dermawan', 'IT', '08974211211', NULL, 'IT', 'BDG', '0', '1', '$2y$10$z.eHn4LyfnYa/9jtXFAC.OS90McWqIqiJYU5TB9iJfRRD7cPCsSdm', NULL),
('9999', 'Dadang', 'Staff IT', '0898888', NULL, 'IT', 'BDG', '1', '1', '$2y$10$lB6InU9b/YFz0eq38gRMY.CIScBUH54TlT60LHPHeuWAsyDSqEb/6', NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `karyawan`
--
ALTER TABLE `karyawan`
  ADD PRIMARY KEY (`nik`) USING BTREE,
  ADD KEY `fk_karyawan_cabang` (`kode_cabang`) USING BTREE,
  ADD KEY `fk_karyawan_dept` (`kode_dept`) USING BTREE;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `karyawan`
--
ALTER TABLE `karyawan`
  ADD CONSTRAINT `fk_karyawan_cabang` FOREIGN KEY (`kode_cabang`) REFERENCES `cabang` (`kode_cabang`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_karyawan_dept` FOREIGN KEY (`kode_dept`) REFERENCES `departemen` (`kode_dept`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
