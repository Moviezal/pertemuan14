-- =========================================================================
-- PRAKTIKUM SISTEM BASIS DATA (FULL SQL: DDL, DML, INDEX, SUBQUERY & VIEW)
-- Nama  : Muhammad Hafizh Alfauzi
-- NIM   : 312410501
-- Kelas : I241E
-- Prodi : Teknik Informatika - Universitas Pelita Bangsa
-- =========================================================================

-- =========================================================================
-- BAGIAN 1: PEMBUATAN DATABASE & TABEL (DDL)
-- =========================================================================
CREATE DATABASE IF NOT EXISTS db_akademik_praktikum;
USE db_akademik_praktikum;

-- Tabel Program Studi
CREATE TABLE IF NOT EXISTS prodi (
    id_prodi VARCHAR(10) PRIMARY KEY,
    nama_prodi VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- Tabel Mahasiswa
CREATE TABLE IF NOT EXISTS mahasiswa (
    nim VARCHAR(15) PRIMARY KEY,
    nama_mahasiswa VARCHAR(100) NOT NULL,
    kelas VARCHAR(10) NOT NULL,
    angkatan YEAR NOT NULL,
    id_prodi VARCHAR(10) NOT NULL,
    CONSTRAINT fk_mhs_prodi FOREIGN KEY (id_prodi) REFERENCES prodi(id_prodi)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Tabel Mata Kuliah
CREATE TABLE IF NOT EXISTS matakuliah (
    kode_mk VARCHAR(10) PRIMARY KEY,
    nama_mk VARCHAR(100) NOT NULL,
    sks INT NOT NULL,
    semester INT NOT NULL
) ENGINE=InnoDB;

-- Tabel KRS (Kartu Rencana Studi)
CREATE TABLE IF NOT EXISTS krs (
    id_krs INT AUTO_INCREMENT PRIMARY KEY,
    nim VARCHAR(15) NOT NULL,
    kode_mk VARCHAR(10) NOT NULL,
    tahun_ajaran VARCHAR(20) NOT NULL,
    nilai_angka DECIMAL(5,2) DEFAULT NULL,
    nilai_huruf CHAR(2) DEFAULT NULL,
    CONSTRAINT fk_krs_mhs FOREIGN KEY (nim) REFERENCES mahasiswa(nim)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_krs_mk FOREIGN KEY (kode_mk) REFERENCES matakuliah(kode_mk)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;


-- =========================================================================
-- BAGIAN 2: PENGISIAN DATA AWAL (DML - INSERT)
-- =========================================================================
INSERT INTO prodi (id_prodi, nama_prodi) VALUES
('TI', 'Teknik Informatika'),
('SI', 'Sistem Informasi');

INSERT INTO mahasiswa (nim, nama_mahasiswa, kelas, angkatan, id_prodi) VALUES
('312410501', 'Muhammad Hafizh Alfauzi', 'I241E', 2024, 'TI'),
('312410502', 'Andi Pratama', 'I241E', 2024, 'TI'),
('312410503', 'Siti Rahmawati', 'I241E', 2024, 'TI'),
('312410504', 'Budi Santoso', 'I241F', 2024, 'TI'),
('312410505', 'Dewi Lestari', 'I242A', 2024, 'SI');

INSERT INTO matakuliah (kode_mk, nama_mk, sks, semester) VALUES
('MK001', 'Sistem Basis Data', 3, 3),
('MK002', 'Sistem Operasi', 3, 3),
('MK003', 'Pemrograman Web II', 3, 3),
('MK004', 'Kriptografi', 2, 3),
('MK005', 'Sistem Terdistribusi', 3, 3);

INSERT INTO krs (nim, kode_mk, tahun_ajaran, nilai_angka, nilai_huruf) VALUES
('312410501', 'MK001', '2026/2027 Ganjil', 90.00, 'A'),
('312410501', 'MK002', '2026/2027 Ganjil', 86.00, 'A'),
('312410501', 'MK003', '2026/2027 Ganjil', 88.00, 'A'),
('312410501', 'MK004', '2026/2027 Ganjil', 84.00, 'AB'),
('312410502', 'MK001', '2026/2027 Ganjil', 78.00, 'B'),
('312410502', 'MK002', '2026/2027 Ganjil', 80.00, 'AB'),
('312410503', 'MK001', '2026/2027 Ganjil', 92.00, 'A'),
('312410503', 'MK003', '2026/2027 Ganjil', 85.00, 'A'),
('312410504', 'MK001', '2026/2027 Ganjil', 70.00, 'BC'),
('312410505', 'MK005', '2026/2027 Ganjil', 89.00, 'A');


-- =========================================================================
-- BAGIAN 3: PERTEMUAN 14 - PEMERIKSAAN INDEKS & EXPLAIN
-- =========================================================================

-- 3.1 Pemeriksaan Indeks Awal pada Tabel
SHOW INDEX FROM mahasiswa;
SHOW INDEX FROM krs;

-- 3.2 Analisis Eksekusi Query SEBELUM Penambahan Indeks (EXPLAIN)
EXPLAIN SELECT * FROM mahasiswa WHERE kelas = 'I241E';
EXPLAIN SELECT * FROM krs WHERE tahun_ajaran = '2026/2027 Ganjil' AND nilai_huruf = 'A';

-- 3.3 Penambahan Indeks (Optimasi Query)
CREATE INDEX idx_mahasiswa_kelas ON mahasiswa(kelas);
CREATE INDEX idx_krs_tahun_nilai ON krs(tahun_ajaran, nilai_huruf);

-- 3.4 Pemeriksaan Indeks SETELAH Penambahan Indeks
SHOW INDEX FROM mahasiswa;
SHOW INDEX FROM krs;

-- 3.5 Analisis Eksekusi Query SETELAH Penambahan Indeks (EXPLAIN)
EXPLAIN SELECT * FROM mahasiswa WHERE kelas = 'I241E';
EXPLAIN SELECT * FROM krs WHERE tahun_ajaran = '2026/2027 Ganjil' AND nilai_huruf = 'A';

-- 3.6 Pengecekan Hasil Laporan Setelah Optimasi
SELECT m.nim, m.nama_mahasiswa, m.kelas, mk.nama_mk, k.nilai_angka, k.nilai_huruf
FROM krs k
JOIN mahasiswa m ON k.nim = m.nim
JOIN matakuliah mk ON k.kode_mk = mk.kode_mk
WHERE k.tahun_ajaran = '2026/2027 Ganjil' AND k.nilai_huruf = 'A';


-- =========================================================================
-- BAGIAN 4: PRAKTIKUM SUBQUERY
-- =========================================================================

-- 4.1 Subquery Skalar: Menampilkan mahasiswa yang nilainya di atas rata-rata pada MK001
SELECT m.nim, m.nama_mahasiswa, k.kode_mk, k.nilai_angka
FROM krs k
JOIN mahasiswa m ON k.nim = m.nim
WHERE k.kode_mk = 'MK001'
  AND k.nilai_angka > (
      SELECT AVG(nilai_angka)
      FROM krs
      WHERE kode_mk = 'MK001'
  );

-- 4.2 Subquery IN: Menampilkan mahasiswa yang mengambil mata kuliah 'Sistem Basis Data'
SELECT nim, nama_mahasiswa, kelas
FROM mahasiswa
WHERE nim IN (
    SELECT k.nim
    FROM krs k
    JOIN matakuliah mk ON k.kode_mk = mk.kode_mk
    WHERE mk.nama_mk = 'Sistem Basis Data'
);

-- 4.3 Subquery pada SELECT (Correlated): Menampilkan jumlah SKS per mahasiswa
SELECT 
    m.nim,
    m.nama_mahasiswa,
    m.kelas,
    (SELECT COALESCE(SUM(mk.sks), 0)
     FROM krs k
     JOIN matakuliah mk ON k.kode_mk = mk.kode_mk
     WHERE k.nim = m.nim) AS total_sks
FROM mahasiswa m;


-- =========================================================================
-- BAGIAN 5: PRAKTIKUM VIEW (LAPORAN & REKAP KRS)
-- =========================================================================

-- 5.1 View Detail KRS Mahasiswa
CREATE OR REPLACE VIEW v_detail_krs AS
SELECT 
    k.id_krs,
    m.nim,
    m.nama_mahasiswa,
    m.kelas,
    p.nama_prodi,
    mk.kode_mk,
    mk.nama_mk,
    mk.sks,
    k.tahun_ajaran,
    k.nilai_angka,
    k.nilai_huruf
FROM krs k
JOIN mahasiswa m ON k.nim = m.nim
JOIN prodi p ON m.id_prodi = p.id_prodi
JOIN matakuliah mk ON k.kode_mk = mk.kode_mk;

-- 5.2 View Rekap KRS & Rata-rata Nilai per Mahasiswa
CREATE OR REPLACE VIEW v_rekap_krs AS
SELECT 
    m.nim,
    m.nama_mahasiswa,
    m.kelas,
    p.nama_prodi,
    COUNT(k.id_krs) AS jumlah_mk,
    COALESCE(SUM(mk.sks), 0) AS total_sks,
    ROUND(COALESCE(AVG(k.nilai_angka), 0), 2) AS rata_rata_nilai
FROM mahasiswa m
JOIN prodi p ON m.id_prodi = p.id_prodi
LEFT JOIN krs k ON m.nim = k.nim
LEFT JOIN matakuliah mk ON k.kode_mk = mk.kode_mk
GROUP BY m.nim, m.nama_mahasiswa, m.kelas, p.nama_prodi;

-- 5.3 Menampilkan Hasil Laporan dan Rekap KRS dari View
SELECT * FROM v_detail_krs ORDER BY nim, kode_mk;
SELECT * FROM v_rekap_krs ORDER BY total_sks DESC, rata_rata_nilai DESC;
