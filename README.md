# Tugas-Besar-SBD
# 🗄️ TUGAS BESAR SISTEM BASIS DATA

<h1>Database Penjualan Toko Petasan</h1>

**Program Studi Teknik Informatika – STITEK Bontang**

<p align="center">
  <strong>Perancangan dan Implementasi Basis Data Relasional Menggunakan MySQL</strong>
</p>

---

## 📌 Tentang Proyek

Proyek ini merupakan bagian dari Tugas Besar mata kuliah **Sistem Basis Data**. Proyek membahas perancangan basis data untuk studi kasus usaha Toko Petasan, mulai dari analisis proses bisnis, normalisasi data hingga Third Normal Form (3NF), perancangan relasi tabel, hingga implementasi menggunakan MySQL melalui Command Prompt (CMD).

## 🎯 Tujuan

- Memahami proses bisnis dan kebutuhan data usaha.
- Menerapkan normalisasi data dari UNF hingga 3NF.
- Merancang struktur tabel menggunakan Primary Key dan Foreign Key.
- Mengimplementasikan database menggunakan MySQL.
- Menerapkan query SQL untuk pengelolaan dan pengambilan data.

## 🛠️ Teknologi yang Digunakan

| Teknologi | Fungsi |
|---|---|
| MySQL / MariaDB | Sistem manajemen basis data |
| CMD | Menjalankan perintah SQL |
| XAMPP | Menjalankan layanan database |
| GitHub | Penyimpanan dokumentasi dan file proyek |

## 🗂️ Struktur Database

Database yang dirancang memiliki empat tabel utama:

| No. | Nama Tabel | Keterangan |
|---|---|---|
| 1 | `pemasok` | Menyimpan informasi pemasok |
| 2 | `pembelian` | Menyimpan informasi transaksi pembelian |
| 3 | `barang` | Menyimpan informasi barang |
| 4 | `detail_pembelian` | Menyimpan rincian barang dalam transaksi |

**Relasi antar tabel:**

- Pemasok → Pembelian
- Pembelian → Detail_Pembelian
- Barang → Detail_Pembelian

## ⚙️ Implementasi SQL

Implementasi database mencakup:

1. **DDL (Data Definition Language):** CREATE DATABASE dan CREATE TABLE.
2. **DML (Data Manipulation Language):** INSERT, UPDATE, dan DELETE.
3. **DQL (Data Query Language):** SELECT dan JOIN.
4. **Relasi Database:** Primary Key dan Foreign Key.
5. **Backup Database:** Ekspor database menggunakan `mysqldump`.

## 📁 File Proyek

- `TUBES_SBD_NIM_NAMA.pdf` — Laporan akhir tugas besar.
- `DB_SBD_NIM_NAMA.sql` — File backup database hasil ekspor MySQL.

## 🎥 Video Presentasi

Video presentasi dan demonstrasi implementasi database:

**Link YouTube:** [Masukkan link video YouTube di sini]

## 👨‍💻 Identitas Mahasiswa

| Keterangan | Identitas |
|---|---|
| Nama | [Nama Lengkap] |
| NIM | [NIM] |
| Kelas | [Kelas] |
| Program Studi | Teknik Informatika |
| Institusi | STITEK Bontang |
| Mata Kuliah | Sistem Basis Data |
| Dosen Pengampu | Ir. Abadi Nugroho, S.Kom., M.Kom. |

---

<p align="center">
  **TUGAS BESAR SISTEM BASIS DATA**
  <br>
  Teknik Informatika – STITEK Bontang
  <br>
  2026
</p>
