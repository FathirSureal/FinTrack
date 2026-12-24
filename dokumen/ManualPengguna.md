# MANUAL PENGGUNA
## FinTrack: Personal Finance Management System

**Mata Kuliah:** Implementasi dan Pengujian Perangkat Lunak  
**Program Studi:** Informatika  
**Direktorat Kampus:** Surabaya  
**Universitas:** Universitas Telkom  
**Dosen Pengampu:** Daud Muhajir, S.Kom., M.Kom.  
**Versi Dokumen:** 1.0  
**Tahun:** 2026

### Anggota Kelompok

| No. | Nama | NIM |
|---|---|---|
| 1 | Fathir Al Farih | 103072400002 |
| 2 | Bethari Nevyta Amaries | 103072430016 |
| 3 | A'ilah Nailul Fa'izah | 103072400042 |
| 4 | Julio Chrysanto Tanlain | 103072400110 |
| 5 | Misael Arafian Fonataba | 103072400017 |

---

# DAFTAR ISI

1. [Pendahuluan](#1-pendahuluan)
2. [Functional Description of the Software](#2-functional-description-of-the-software)
3. [Installation Instructions](#3-installation-instructions)
4. [Introductory Manual](#4-introductory-manual)
5. [Reference Manual](#5-reference-manual)
6. [System Administrator's Guide](#6-system-administrators-guide)
7. [Penanganan Kendala](#7-penanganan-kendala)
8. [Lampiran](#8-lampiran)

---

# 1. Pendahuluan

## 1.1 Tujuan Dokumen

Dokumen Manual Pengguna ini disusun sebagai panduan penggunaan aplikasi FinTrack. Dokumen ini menjelaskan fungsi aplikasi, persiapan dan instalasi sistem, langkah penggunaan fitur, referensi fungsi, serta petunjuk bagi administrator dalam menjalankan dan memelihara aplikasi.

## 1.2 Deskripsi Produk

FinTrack merupakan aplikasi pengelolaan keuangan pribadi berbasis web (*Personal Finance Management System*). Aplikasi ini membantu pengguna mencatat pemasukan dan pengeluaran, mengelola beberapa dompet, mengatur anggaran bulanan, serta memantau kondisi keuangan melalui dashboard dan laporan.

## 1.3 Target Pengguna

Dokumen ini ditujukan kepada dua kelompok pengguna:

1. **End User:** Pengguna yang memakai FinTrack untuk mencatat dan memantau keuangan pribadi.
2. **System Administrator:** Pihak yang bertanggung jawab menjalankan, mengonfigurasi, dan memelihara aplikasi serta database FinTrack.

Dalam proyek ini, administrator dapat berasal dari anggota tim pengembang yang menjalankan aplikasi pada lingkungan lokal.

## 1.4 Ruang Lingkup Fitur

Fitur yang sudah tersedia dan dijelaskan dalam panduan ini meliputi:

- Registrasi, login, dan logout.
- Dashboard keuangan.
- Pencatatan pemasukan dan pengeluaran.
- Pengelolaan dompet.
- Pengelolaan kategori.
- Pengelolaan anggaran bulanan.
- Laporan dan ekspor transaksi ke Excel.
- Profil dan pengaturan akun.
- Notifikasi.

**Catatan:** AI Budget Recommendation dan E-Toll Card Shop belum diimplementasikan. Oleh karena itu, kedua fitur tersebut tidak dijelaskan sebagai fitur yang dapat digunakan pada panduan ini.

---

# 2. Functional Description of the Software

Bagian ini menjelaskan fungsi utama FinTrack dan tujuan setiap modul.

## 2.1 Autentikasi Pengguna

FinTrack menyediakan registrasi akun, login, dan logout. Pengguna harus memiliki akun untuk mengakses fitur utama aplikasi.

## 2.2 Dashboard

Dashboard menampilkan ringkasan kondisi keuangan pengguna, seperti total saldo, total pemasukan, total pengeluaran, grafik pengeluaran, aktivitas transaksi terbaru, kategori pengeluaran tertinggi, rata-rata pengeluaran, dan ringkasan kategori.

## 2.3 Transaction Management

Modul transaksi digunakan untuk mencatat pemasukan (*Income*) dan pengeluaran (*Expense*). Pengguna dapat menambahkan, melihat, mencari, menyaring, dan menghapus transaksi.

Transaksi yang sudah disimpan tidak dapat diedit. Jika terjadi kesalahan, pengguna perlu menghapus transaksi dan membuat transaksi baru.

## 2.4 Wallet Management

Modul dompet digunakan untuk mengelola beberapa sumber penyimpanan uang. Pengguna dapat menambahkan, melihat, mengubah, dan menghapus dompet serta memperbarui saldo secara manual.

Saldo dompet juga diperbarui secara otomatis berdasarkan transaksi.

## 2.5 Category Management

Modul kategori digunakan untuk mengelompokkan transaksi pemasukan dan pengeluaran. Pengguna dapat mengelola kategori pribadi, sedangkan kategori bawaan sistem tersedia sebagai pilihan kategori.

## 2.6 Budget Management

Modul anggaran digunakan untuk menetapkan batas pengeluaran berdasarkan kategori dan periode bulanan. Sistem menghitung penggunaan anggaran berdasarkan transaksi yang sesuai dan memberikan peringatan ketika batas *Warning Threshold* tercapai.

## 2.7 Reports

Modul laporan menyediakan ringkasan keuangan dan fitur ekspor seluruh riwayat transaksi ke file Excel dengan format `.xlsx`.

## 2.8 Profile Management

Modul profil digunakan untuk melihat dan memperbarui informasi akun, seperti nama lengkap, username, email, nomor telepon, alamat, dan password.

## 2.9 Notifications

FinTrack menyediakan notifikasi sementara (*toast notification*) untuk aktivitas tertentu serta halaman notifikasi untuk menyimpan peringatan anggaran.

---

# 3. Installation Instructions

Bagian ini menjelaskan persiapan lingkungan dan langkah menjalankan FinTrack.

## 3.1 Kebutuhan Perangkat Lunak

Lingkungan pengembangan FinTrack menggunakan komponen berikut:

| Komponen | Teknologi |
|---|---|
| Sistem Operasi | Windows 11 |
| IDE | Apache NetBeans |
| Bahasa Pemrograman | Java |
| Target Kompilasi | Java 8 |
| Java Runtime yang digunakan | OpenJDK Temurin 25.0.2 |
| Backend | Java Servlet dan JSP |
| Frontend | HTML, CSS, Bootstrap 5.3.0 |
| Build Tool | Maven |
| Application Server | Apache Tomcat 8.5.96 |
| Database | MySQL / MariaDB (versi server aktif perlu dikonfirmasi) |
| Database Connector | MySQL Connector/J 8.3.0 |
| Browser | Google Chrome |

## 3.2 Persiapan Sebelum Instalasi

Sebelum menjalankan aplikasi, administrator perlu memastikan:

1. Source code FinTrack sudah tersedia.
2. Java Development Kit (JDK) sudah terpasang.
3. Apache NetBeans sudah tersedia.
4. Apache Tomcat sudah dikonfigurasi.
5. Maven dapat digunakan untuk membangun aplikasi.
6. Database server sudah terpasang dan dapat dijalankan.
7. File SQL database tersedia untuk proses pembuatan struktur database.

## 3.3 Persiapan Database

1. Jalankan database server.
2. Buka aplikasi pengelola database, seperti HeidiSQL atau phpMyAdmin.
3. Buat database sesuai nama database yang digunakan pada konfigurasi proyek.
4. Impor file SQL database yang disediakan oleh tim pengembang.
5. Periksa apakah seluruh tabel berhasil dibuat.
6. Pastikan konfigurasi koneksi database pada aplikasi sudah sesuai.

**Nama database:** TODO — Isi sesuai database aktual.

**File SQL:** TODO — Masukkan nama file SQL final yang disertakan dalam repository.

## 3.4 Konfigurasi Koneksi Database

Administrator perlu memeriksa konfigurasi koneksi database pada source code.

Informasi yang perlu disesuaikan:

| Parameter | Nilai |
|---|---|
| Host | TODO |
| Port | TODO |
| Database Name | TODO |
| Username Database | TODO |
| Password Database | TODO |

Nilai konfigurasi harus mengikuti pengaturan database pada komputer yang menjalankan aplikasi. Jangan memasukkan password database pribadi ke dokumentasi publik.

## 3.5 Menjalankan Aplikasi

1. Buka Apache NetBeans.
2. Buka proyek FinTrack.
3. Pastikan konfigurasi database sudah sesuai.
4. Pastikan Apache Tomcat telah dikonfigurasi sebagai server aplikasi.
5. Jalankan proses build menggunakan Maven.
6. Jalankan aplikasi melalui server Tomcat.
7. Buka browser Google Chrome.
8. Akses alamat aplikasi yang ditampilkan atau dikonfigurasi pada server.

**URL aplikasi:** TODO — Isi alamat lokal aplikasi yang digunakan.

## 3.6 Menghentikan Aplikasi

1. Kembali ke Apache NetBeans.
2. Hentikan proses aplikasi yang sedang berjalan.
3. Pastikan server dihentikan sesuai kebutuhan.
4. Jika database tidak lagi digunakan, administrator dapat menghentikan layanan database melalui pengelola server.

---

# 4. Introductory Manual

Bagian ini memberikan pengenalan dan langkah awal bagi pengguna FinTrack.

## 4.1 Mengakses Aplikasi

1. Pastikan aplikasi FinTrack sudah dijalankan oleh administrator.
2. Buka Google Chrome.
3. Masukkan URL aplikasi.
4. Halaman awal FinTrack akan ditampilkan.

**Screenshot:** TODO — Tambahkan gambar halaman awal aplikasi.

## 4.2 Membuat Akun

Pengguna yang belum memiliki akun perlu melakukan registrasi.

Langkah-langkah:

1. Buka halaman registrasi.
2. Isi nama lengkap.
3. Masukkan username.
4. Masukkan alamat email.
5. Masukkan nomor telepon.
6. Masukkan password.
7. Masukkan kembali password pada kolom konfirmasi.
8. Tekan tombol registrasi.
9. Setelah registrasi berhasil, pengguna dapat melakukan login.

Username dan email harus belum digunakan oleh akun lain. Password dan konfirmasi password harus sesuai.

**Screenshot:** TODO — Tambahkan gambar halaman registrasi.

## 4.3 Login

1. Buka halaman login.
2. Masukkan email atau username.
3. Masukkan password.
4. Tekan tombol Login.
5. Jika informasi benar, pengguna akan diarahkan ke Dashboard.

**Screenshot:** TODO — Tambahkan gambar halaman login.

## 4.4 Mengenal Dashboard

Setelah login, pengguna akan melihat Dashboard sebagai halaman utama.

Pada halaman ini, pengguna dapat melihat ringkasan saldo, pemasukan, pengeluaran, grafik keuangan, dan aktivitas transaksi terbaru.

**Screenshot:** TODO — Tambahkan gambar Dashboard.

## 4.5 Navigasi Aplikasi

Gunakan menu navigasi yang tersedia untuk membuka fitur berikut:

| Menu | Kegunaan |
|---|---|
| Dashboard | Melihat ringkasan keuangan |
| Transactions | Mengelola transaksi |
| Wallets | Mengelola dompet |
| Categories | Mengelola kategori |
| Budget | Mengatur anggaran |
| Reports | Melihat dan mengekspor laporan |
| Profile | Mengelola informasi akun |
| Notifications | Melihat peringatan anggaran |

Nama menu pada tabel perlu dicocokkan kembali dengan tampilan aplikasi final.

---

# 5. Reference Manual

Bagian ini menjelaskan penggunaan masing-masing fitur secara lebih terperinci.

## 5.1 Dashboard

Dashboard menampilkan informasi:

| Komponen | Fungsi |
|---|---|
| Total Balance | Menampilkan total saldo pengguna |
| Total Earnings | Menampilkan total pemasukan |
| Total Spending | Menampilkan total pengeluaran |
| Spending Overview | Menampilkan grafik pengeluaran |
| Recent Activity | Menampilkan aktivitas transaksi terbaru |
| Highest Spending Category | Menampilkan kategori pengeluaran tertinggi |
| Average Expenses | Menampilkan rata-rata pengeluaran |
| Category Breakdown | Menampilkan ringkasan transaksi per kategori |
| Transaction Overview | Menampilkan grafik transaksi tahunan |

Data dashboard bulanan mengikuti bulan berjalan secara otomatis. Jika belum terdapat transaksi, dashboard tetap ditampilkan dengan nilai Rp0.

## 5.2 Transactions

### A. Menambahkan Transaksi

1. Buka menu Transactions.
2. Pilih fitur tambah transaksi.
3. Tentukan jenis transaksi Income atau Expense.
4. Isi nama transaksi.
5. Masukkan nominal transaksi.
6. Tentukan tanggal transaksi.
7. Pilih kategori.
8. Pilih dompet.
9. Tambahkan deskripsi atau catatan jika diperlukan.
10. Simpan transaksi.

Saldo dompet akan diperbarui berdasarkan transaksi yang berhasil disimpan.

### B. Melihat Riwayat Transaksi

Buka menu Transactions untuk melihat daftar transaksi yang telah dicatat.

### C. Mencari dan Menyaring Transaksi

Pencarian dilakukan berdasarkan nama transaksi. Pengguna juga dapat menggunakan pilihan berikut:

| Pilihan | Kegunaan |
|---|---|
| Income | Menampilkan pemasukan |
| Expense | Menampilkan pengeluaran |
| Newest | Mengurutkan transaksi terbaru |
| Oldest | Mengurutkan transaksi terlama |
| Highest | Mengurutkan nominal tertinggi |
| Lowest | Mengurutkan nominal terendah |

### D. Menghapus Transaksi

1. Cari transaksi yang akan dihapus.
2. Pilih tombol hapus pada transaksi.
3. Lakukan konfirmasi jika diminta.
4. Sistem menghapus transaksi dan menyesuaikan saldo dompet.

**Perhatian:** Transaksi yang sudah disimpan tidak dapat diedit. Penghapusan transaksi akan memengaruhi saldo dompet terkait.

**Screenshot:** TODO — Tambahkan gambar halaman Transactions.

## 5.3 Wallets

### A. Menambahkan Dompet

1. Buka menu Wallets.
2. Pilih tambah dompet.
3. Isi Wallet Name.
4. Isi Account Number / Phone Number jika diperlukan.
5. Pilih Wallet Type.
6. Isi Provider Name.
7. Masukkan Initial Balance.
8. Simpan dompet.

Jenis dompet yang tersedia:
- E-Wallet / Digital.
- Physical Card / Cash.

Saldo awal harus lebih besar dari Rp0.

### B. Mengubah Informasi Dompet

1. Buka menu Wallets.
2. Pilih dompet yang ingin diperbarui.
3. Pilih fitur edit.
4. Ubah informasi yang diperlukan.
5. Simpan perubahan.

### C. Mengubah Saldo Manual

Pengguna dapat mengubah saldo dompet secara langsung melalui fitur yang tersedia. Perubahan ini tidak menghasilkan catatan transaksi baru.

### D. Menghapus Dompet

1. Pilih dompet yang ingin dihapus.
2. Tekan tombol hapus.
3. Periksa kembali dompet yang akan dihapus.
4. Lanjutkan penghapusan.

**Perhatian:** Menghapus dompet juga menghapus riwayat transaksi yang terkait dengan dompet tersebut.

**Screenshot:** TODO — Tambahkan gambar halaman Wallets.

## 5.4 Categories

### A. Melihat Kategori

Buka menu Categories untuk melihat kategori pemasukan dan pengeluaran.

### B. Menambahkan Kategori

1. Buka menu Categories.
2. Pilih tambah kategori.
3. Masukkan nama kategori.
4. Pilih jenis Income atau Expense.
5. Simpan kategori.

### C. Mengubah Kategori

1. Pilih kategori pribadi.
2. Pilih fitur edit.
3. Ubah informasi kategori.
4. Simpan perubahan.

### D. Menghapus Kategori

1. Pilih kategori pribadi.
2. Tekan tombol hapus.
3. Konfirmasi penghapusan jika diminta.

Nama kategori yang sudah digunakan pada transaksi sebelumnya tetap ditampilkan pada riwayat transaksi.

**Screenshot:** TODO — Tambahkan gambar halaman Categories.

## 5.5 Budget Management

### A. Membuat Anggaran

1. Buka menu Budget.
2. Pilih tambah anggaran.
3. Pilih kategori pengeluaran.
4. Masukkan nominal anggaran.
5. Tentukan periode bulan.
6. Atur Warning Threshold.
7. Simpan anggaran.

Satu kategori hanya dapat memiliki satu anggaran pada periode bulan yang sama.

### B. Melihat Penggunaan Anggaran

Sistem menghitung penggunaan anggaran berdasarkan transaksi pengeluaran yang sesuai dengan kategori dan periode anggaran.

### C. Mengubah Anggaran

1. Pilih anggaran yang ingin diperbarui.
2. Pilih fitur edit.
3. Ubah informasi yang dapat diperbarui.
4. Simpan perubahan.

### D. Menghapus Anggaran

1. Pilih anggaran.
2. Tekan tombol hapus.
3. Konfirmasi penghapusan jika diminta.

Menghapus anggaran tidak menghapus transaksi yang pernah dihitung dalam anggaran tersebut.

### E. Peringatan Anggaran

Sistem menampilkan notifikasi ketika penggunaan anggaran mencapai Warning Threshold. Peringatan tersebut tersimpan pada halaman Notifications.

**Screenshot:** TODO — Tambahkan gambar halaman Budget.

## 5.6 Reports

### A. Melihat Laporan

1. Buka menu Reports.
2. Lihat ringkasan dan informasi transaksi yang tersedia.

### B. Ekspor Laporan Excel

1. Buka menu Reports.
2. Pilih fitur Export Excel.
3. Sistem menghasilkan file dengan format `.xlsx`.
4. File akan diunduh ke perangkat pengguna.
5. Buka file menggunakan aplikasi spreadsheet yang mendukung format Excel.

File ekspor mencakup seluruh riwayat transaksi dengan kolom:
- Tanggal.
- Waktu.
- Kategori.
- Nama Transaksi.
- Tipe.
- Nominal.
- Catatan.

**Screenshot:** TODO — Tambahkan gambar halaman Reports dan contoh file Excel.

## 5.7 Profile

### A. Melihat Profil

Buka menu Profile untuk melihat informasi akun.

### B. Mengubah Profil

Informasi yang dapat diperbarui meliputi:

- Nama lengkap.
- Username.
- Email.
- Nomor telepon.
- Alamat.
- Password.

Langkah-langkah:

1. Buka menu Profile.
2. Pilih fitur edit.
3. Ubah informasi yang diperlukan.
4. Simpan perubahan.

Aplikasi menggunakan avatar bawaan dan tidak menyediakan fitur unggah foto profil.

**Screenshot:** TODO — Tambahkan gambar halaman Profile.

## 5.8 Notifications

### A. Melihat Notifikasi

Buka menu Notifications untuk melihat notifikasi peringatan anggaran yang tersimpan.

### B. Menandai Notifikasi sebagai Dibaca

1. Pilih notifikasi yang ingin ditandai.
2. Gunakan fitur mark as read.
3. Periksa perubahan status notifikasi.

### C. Menghapus Notifikasi

1. Pilih notifikasi yang ingin dihapus.
2. Tekan tombol hapus.
3. Konfirmasi jika diminta.

Selain halaman Notifications, sistem juga menampilkan toast notification untuk aktivitas tertentu, seperti login dan penambahan transaksi.

**Screenshot:** TODO — Tambahkan gambar halaman Notifications.

## 5.9 Logout

1. Buka menu akun atau navigasi yang menyediakan fitur Logout.
2. Pilih Logout.
3. Sistem mengakhiri sesi pengguna.
4. Pengguna diarahkan kembali ke halaman login.

**Screenshot:** TODO — Tambahkan gambar menu Logout.

---

# 6. System Administrator's Guide

Bagian ini ditujukan kepada administrator atau anggota tim pengembang yang bertanggung jawab menjalankan dan memelihara FinTrack.

## 6.1 Tanggung Jawab Administrator

Administrator bertanggung jawab untuk:

1. Menyiapkan lingkungan aplikasi.
2. Menjalankan server aplikasi.
3. Menjalankan dan memeriksa database.
4. Mengatur konfigurasi koneksi aplikasi.
5. Memastikan aplikasi dapat diakses.
6. Melakukan pemeliharaan dan pencadangan database.
7. Memeriksa kendala yang terjadi pada aplikasi.

## 6.2 Pengelolaan Database

Administrator perlu memastikan database berjalan sebelum aplikasi digunakan.

Langkah pemeriksaan:

1. Jalankan layanan database.
2. Buka HeidiSQL atau phpMyAdmin.
3. Hubungkan ke server database.
4. Periksa keberadaan database FinTrack.
5. Periksa tabel yang digunakan aplikasi.
6. Pastikan aplikasi menggunakan konfigurasi koneksi yang benar.

**Catatan:** Struktur tabel dan relasi database harus mengikuti file SQL dan ERD final proyek.

## 6.3 Pengelolaan Server Aplikasi

1. Buka Apache NetBeans.
2. Periksa konfigurasi Apache Tomcat.
3. Pastikan server dapat dijalankan.
4. Jalankan proyek FinTrack.
5. Periksa log server jika aplikasi gagal dijalankan.
6. Pastikan halaman aplikasi dapat diakses melalui browser.

## 6.4 Pencadangan Database

Administrator disarankan melakukan pencadangan database secara berkala.

Langkah umum:

1. Buka HeidiSQL atau phpMyAdmin.
2. Pilih database FinTrack.
3. Gunakan fitur ekspor database.
4. Pilih format SQL.
5. Simpan file hasil ekspor pada lokasi penyimpanan yang aman.
6. Pastikan file hasil ekspor tersedia dan dapat dibaca.

File cadangan perlu disimpan terpisah dari database aktif agar dapat digunakan ketika terjadi masalah.

## 6.5 Keamanan dan Pengelolaan Akses

Hal-hal yang perlu diperhatikan administrator:

- Password pengguna disimpan menggunakan BCrypt.
- Query database menggunakan PreparedStatement pada bagian yang telah diterapkan.
- Halaman yang memerlukan autentikasi tidak dapat diakses oleh pengguna yang belum login.
- Session digunakan untuk mempertahankan status login pengguna.
- Informasi koneksi database dan kredensial tidak boleh dibagikan secara publik.

## 6.6 Batasan Administrasi

Pada versi aplikasi saat ini, belum tersedia dashboard administrator khusus. Pengelolaan teknis dilakukan melalui lingkungan pengembangan dan database sesuai kewenangan tim pengembang.

---

# 7. Penanganan Kendala

| Kendala | Kemungkinan Penyebab | Penanganan |
|---|---|---|
| Aplikasi tidak dapat dibuka | Server Tomcat belum berjalan | Jalankan server aplikasi |
| Login gagal | Email/username atau password tidak sesuai | Periksa kembali informasi login |
| Registrasi gagal | Username atau email sudah digunakan | Gunakan informasi yang berbeda |
| Data tidak muncul | Data belum tersimpan atau koneksi database bermasalah | Periksa proses penyimpanan dan koneksi |
| Saldo tidak sesuai | Transaksi atau perubahan saldo manual | Periksa riwayat transaksi dan saldo dompet |
| Anggaran tidak dapat dibuat | Anggaran kategori dan bulan tersebut sudah tersedia | Periksa anggaran yang telah dibuat |
| Notifikasi anggaran belum muncul | Warning Threshold belum tercapai | Periksa penggunaan anggaran |
| Ekspor Excel gagal | Terjadi kendala pada proses ekspor | Periksa kembali halaman Reports dan kondisi aplikasi |

Jika kendala tidak dapat diselesaikan, pengguna dapat menghubungi tim pengembang.

---

# 8. Lampiran

## 8.1 Screenshot Aplikasi

Tambahkan screenshot aktual dari setiap halaman berikut:

| No. | Halaman | Screenshot |
|---|---|---|
| 1 | Registrasi | TODO |
| 2 | Login | TODO |
| 3 | Dashboard | TODO |
| 4 | Transactions | TODO |
| 5 | Wallets | TODO |
| 6 | Categories | TODO |
| 7 | Budget | TODO |
| 8 | Reports | TODO |
| 9 | Profile | TODO |
| 10 | Notifications | TODO |

## 8.2 Informasi Tambahan

- Repository GitHub: TODO
- URL aplikasi: TODO
- Nama database: TODO
- File SQL: TODO
- Kontak tim pengembang: TODO

## 8.3 Riwayat Perubahan Dokumen

| Versi | Tanggal Revisi | Deskripsi Perubahan | Penulis |
|---|---|---|---|
| 1.0 | 24 Desember 2026 | Pembuatan awal Manual Pengguna FinTrack. | Kelompok FinTrack |

Setiap perubahan pada isi panduan harus dicatat dengan versi, tanggal revisi aktual, deskripsi perubahan, dan nama anggota yang melakukan revisi.

---

# Penutup

Dokumen Manual Pengguna ini menjelaskan fungsi, instalasi, pengenalan, penggunaan fitur, dan pengelolaan aplikasi FinTrack. Dokumen ini menjadi panduan bagi pengguna akhir maupun administrator dalam menggunakan dan menjalankan aplikasi.

Dokumen perlu diperbarui apabila terdapat perubahan pada fitur, tampilan, konfigurasi, atau prosedur penggunaan aplikasi.