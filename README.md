# Praktikum Sistem Basis Data — Pertemuan 14 (Indexing, Subquery & View)

Repository/dokumentasi ini berisi berkas SQL serta tautan video praktikum untuk tugas mata kuliah **Sistem Basis Data** mengenai **Optimasi Indeks (`EXPLAIN`)**, **Subquery**, dan **View**.

## Identitas Mahasiswa
* **Nama:** Muhammad Hafizh Alfauzi
* **NIM:** 312410501
* **Kelas:** I241E
* **Program Studi:** Teknik Informatika
* **Universitas:** Universitas Pelita Bangsa

---

## Ringkasan Tugas

### 1. Praktikum Indeks & Optimasi Query (Pertemuan 14)
Video praktikum vertikal (rasio **9:16**) yang mendemonstrasikan analisis performa query dan penerapan indeks pada database, meliputi:
* Pemeriksaan indeks yang sudah ada pada tabel (`SHOW INDEX FROM ...`).
* Analisis eksekusi query sebelum penambahan indeks menggunakan `EXPLAIN`.
* Penambahan indeks (`CREATE INDEX` / `ALTER TABLE ... ADD INDEX`).
* Pengecekan ulang rencana eksekusi menggunakan `EXPLAIN` dan verifikasi hasil laporan.

### 2. Praktikum Subquery & View
Video praktikum vertikal (rasio **9:16**) dengan penjelasan di setiap langkah dan hasil outputnya, meliputi:
* Persiapan server lokal (XAMPP/MAMP) dan phpMyAdmin.
* Pembuatan dan eksekusi query **Subquery**.
* Pembuatan dan pemanfaatan **View**.
* Menampilkan hasil akhir berupa laporan dan rekap **KRS**.

---

## Berkas & Tautan Pengumpulan

| Komponen | Keterangan | Tautan / File |
| :--- | :--- | :--- |
| **Video Praktikum 1 (Indeks & EXPLAIN)** | Rasio 9:16, penjelasan langkah & hasil | `(https://youtu.be/zXRCDOZC7k8?si=KzeRYD5pW-HIRRMB)` |
| **Video Praktikum 2 (Subquery & View)** | Rasio 9:16, XAMPP hingga rekap KRS | `(https://youtu.be/zXRCDOZC7k8?si=KzeRYD5pW-HIRRMB)` |
| **Berkas SQL** | Query lengkap (Indeks, Subquery, View, Laporan) | `(tugas.sql)` |

---

## Cara Menjalankan Berkas SQL
1. Pastikan service **Apache** dan **MySQL** sudah aktif di XAMPP / MAMP.
2. Buka **phpMyAdmin** melalui browser (`http://localhost/phpmyadmin`).
3. Pilih atau buat database yang sesuai dengan skema praktikum.
4. Masuk ke tab **Import**, lalu pilih berkas `.sql` yang disertakan dalam pengumpulan ini.
5. Klik **Go / Import**, kemudian jalankan query pemeriksaan (`SHOW INDEX`, `EXPLAIN`, `SELECT * FROM view_...`) pada tab **SQL** untuk memverifikasi hasil laporan dan rekap KRS.

---

> **Catatan:** Seluruh berkas SQL dan tautan video di atas dikumpulkan melalui LMS sesuai ketentuan tugas.
