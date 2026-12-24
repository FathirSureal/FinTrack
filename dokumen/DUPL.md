# DOKUMEN UJI PERANGKAT LUNAK (DUPL)

## FinTrack: Personal Finance Management System

**Mata Kuliah:** Implementasi dan Pengujian Perangkat Lunak  
**Program Studi:** Informatika, Direktorat Kampus Surabaya, Universitas Telkom  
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

# Riwayat Perubahan Dokumen

| Versi | Tanggal Revisi | Deskripsi Perubahan | Penulis |
|---|---|---|---|
| 1.0 | 5 Desember 2026 | Pembuatan dan pengisian hasil pengujian awal aplikasi FinTrack. | Kelompok FinTrack |
| 1.1 | 24 Desember 2026 | Update spesifikasi device testing. | Kelompok Fintrack|

# Daftar Isi

1. [Pendahuluan](#1-pendahuluan)
2. [Lingkungan Pengujian](#2-lingkungan-pengujian)
3. [Metode Pengujian](#3-metode-pengujian)
4. [Skenario dan Kasus Pengujian](#4-skenario-dan-kasus-pengujian)
5. [Rekapitulasi Hasil Pengujian](#5-rekapitulasi-hasil-pengujian)
6. [Kesimpulan Pengujian](#6-kesimpulan-pengujian)
7. [Lampiran](#7-lampiran)

---

# 1. Pendahuluan

## 1.1 Tujuan

Dokumen Uji Perangkat Lunak (DUPL) disusun untuk mendokumentasikan proses pengujian aplikasi FinTrack: Personal Finance Management System. Pengujian bertujuan memastikan fitur yang telah diimplementasikan berjalan sesuai kebutuhan serta mengidentifikasi kesalahan atau ketidaksesuaian yang ditemukan selama penggunaan aplikasi.

## 1.2 Ruang Lingkup Pengujian

Pengujian mencakup fitur yang telah diimplementasikan:

1. Registrasi, login, dan logout.
2. Dashboard.
3. Pengelolaan transaksi.
4. Pengelolaan dompet.
5. Pengelolaan kategori.
6. Pengelolaan anggaran.
7. Laporan dan ekspor Excel.
8. Profil dan pengaturan akun.
9. Notifikasi.

Fitur AI Budget Recommendation dan E-Toll Card Shop belum diimplementasikan sehingga belum termasuk dalam pengujian fungsional.

## 1.3 Acuan Pengujian

- Dokumen SKPL FinTrack.
- Dokumen DPPL FinTrack.
- Implementasi aplikasi FinTrack.
- Database aplikasi FinTrack.

## 1.4 Definisi Status Pengujian

| Status | Keterangan |
|---|---|
| Pass | Hasil aktual sesuai dengan hasil yang diharapkan. |
| Fail | Hasil aktual tidak sesuai dengan hasil yang diharapkan. |
| Belum Diuji | Pengujian belum dilakukan. |
| Perlu Perbaikan | Ditemukan kekurangan yang perlu diperbaiki. |

---

# 2. Lingkungan Pengujian

## 2.1 Perangkat Keras

| Komponen | Spesifikasi |
|---|---|
| Perangkat | Laptop MSI Sword 16 HX |
| Prosesor | Intel Core i7-13700HX|
| RAM | 16 GB 4800 mega hz |
| Penyimpanan | 1 TB SSD |

## 2.2 Perangkat Lunak

| Komponen | Teknologi / Versi |
|---|---|
| Sistem Operasi | Windows 11 |
| IDE | Apache NetBeans/Visual Studio Code |
| Bahasa Pemrograman | Java |
| Target Kompilasi | Java 8 |
| JDK Runtime | OpenJDK 25.0.2 Temurin |
| Web Server | Apache Tomcat 8.5.96 |
| Database | MariaDB 10.4.32 / MySQL-compatible |
| Database Management | HeidiSQL |
| Database Server Control | XAMPP & Windows PowerShell (manual) |
| Browser | Google Chrome & Brave |
| Frontend | JSP, HTML, CSS, Bootstrap 5.3.0 |
| Build Tool | Apache Maven |

## 2.3 Konfigurasi Pengujian

Pengujian dilakukan pada aplikasi FinTrack yang dijalankan secara lokal melalui Apache Tomcat. Database dijalankan melalui XAMPP dan dikelola menggunakan HeidiSQL.

Alamat aplikasi:

`http://localhost:[port]/FinTrack/`

Sesuaikan alamat tersebut dengan konfigurasi aplikasi yang digunakan.

---

# 3. Metode Pengujian

## 3.1 Black Box Testing

Pengujian menggunakan metode Black Box Testing, yaitu pengujian yang berfokus pada masukan dan keluaran aplikasi tanpa memeriksa struktur kode program secara langsung.

Pengujian dilakukan dengan memasukkan data valid dan tidak valid, kemudian membandingkan hasil aktual dengan hasil yang diharapkan.

## 3.2 Jenis Pengujian

1. **Functional Testing:** menguji apakah fitur berjalan sesuai fungsinya.
2. **Validation Testing:** menguji validasi masukan pengguna.
3. **Integration Testing:** menguji hubungan antarfitur, seperti transaksi dengan perubahan saldo dompet.
4. **User Interface Testing:** menguji tampilan dan interaksi antarmuka.

---

# 4. Skenario dan Kasus Pengujian

Keterangan: Hasil aktual dan status di bawah ini diisi berdasarkan pengujian yang telah dilaporkan. Temuan yang belum sesuai kebutuhan ditandai Fail atau Perlu Perbaikan.

## 4.1 Pengujian Registrasi

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| REG-001 | Registrasi dengan data valid | Akun berhasil dibuat. | Registrasi berhasil. | Pass |
| REG-002 | Registrasi dengan kolom wajib kosong | Sistem menolak data yang belum lengkap. | Browser menampilkan pesan "Please fill out this field". | Pass |
| REG-003 | Registrasi dengan username yang sudah digunakan | Sistem menolak username yang telah terdaftar. | Muncul pesan "Username atau Email sudah terdaftar!". | Pass |
| REG-004 | Registrasi dengan email yang sudah digunakan | Sistem menolak email yang telah terdaftar. | Muncul pesan "Registrasi Berhasil! Silakan login dengan akun Anda." | Fail |
| REG-005 | Konfirmasi password tidak sesuai | Sistem menolak registrasi. | Muncul pesan "Password tidak cocok!". | Pass |

## 4.2 Pengujian Login dan Logout

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| AUTH-001 | Login menggunakan email | Pengguna berhasil masuk. | Login berhasil menggunakan email. | Pass |
| AUTH-002 | Login menggunakan username | Pengguna berhasil masuk. | Login berhasil menggunakan username. | Pass |
| AUTH-003 | Login menggunakan password salah | Sistem menolak login. | Muncul pesan "Email/Username atau Password salah!". | Pass |
| AUTH-004 | Login dengan akun tidak terdaftar | Sistem menolak login. | Muncul pesan "Email/Username atau Password salah!". | Pass |
| AUTH-005 | Logout | Session berakhir dan pengguna kembali ke halaman login. | Setelah logout, pengguna kembali ke halaman login. | Pass |
| AUTH-006 | Mengakses halaman terlindungi tanpa login | Sistem mengarahkan pengguna ke halaman login. | Pengguna tetap berada di halaman login dan tidak dapat mengakses halaman internal. | Pass |

## 4.3 Pengujian Dashboard

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| DASH-001 | Menampilkan dashboard | Dashboard menampilkan kondisi keuangan pengguna saat ini. | Dashboard menampilkan kondisi keuangan saat ini. | Pass |
| DASH-002 | Menampilkan total saldo | Total saldo sesuai dengan jumlah saldo seluruh dompet. | Total saldo sesuai dengan total seluruh dompet. | Pass |
| DASH-003 | Menampilkan pemasukan dan pengeluaran | Nilai pemasukan dan pengeluaran sesuai data transaksi. | Pemasukan dan pengeluaran ditampilkan sesuai data. | Pass |
| DASH-004 | Menampilkan aktivitas terbaru | Sistem menampilkan aktivitas transaksi terbaru. | Aktivitas terbaru ditampilkan sesuai data. | Pass |
| DASH-005 | Menampilkan grafik dan kategori | Grafik dan informasi kategori sesuai data transaksi. | Grafik dan kategori ditampilkan sesuai data. | Pass |
| DASH-006 | Dashboard tanpa transaksi | Dashboard tetap ditampilkan dengan nilai Rp0. | Dashboard tetap tampil dan nilai keuangan menunjukkan Rp0. | Pass |

## 4.4 Pengujian Transaksi

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| TRX-001 | Menambahkan transaksi pemasukan | Transaksi pemasukan berhasil disimpan. | Transaksi pemasukan berhasil ditambahkan. | Pass |
| TRX-002 | Menambahkan transaksi pengeluaran | Transaksi pengeluaran berhasil disimpan. | Transaksi pengeluaran berhasil ditambahkan. | Pass |
| TRX-003 | Menambahkan transaksi dengan nominal kosong | Sistem menolak nominal yang belum diisi. | Browser menampilkan pesan "Please fill out". | Pass |
| TRX-004 | Menambahkan transaksi tanpa kategori | Sistem meminta pengguna memilih kategori. | Muncul pesan "Please select an item in the list". | Pass |
| TRX-005 | Menampilkan riwayat transaksi | Sistem menampilkan riwayat transaksi pengguna. | Seluruh riwayat transaksi ditampilkan. | Pass |
| TRX-006 | Mencari transaksi | Sistem menampilkan transaksi berdasarkan nama yang dicari. | Pencarian transaksi berhasil. | Pass |
| TRX-007 | Menyaring jenis transaksi | Sistem menampilkan transaksi sesuai jenis Income atau Expense. | Penyaringan transaksi berhasil. | Pass |
| TRX-008 | Mengurutkan transaksi terbaru | Transaksi diurutkan dari tanggal terbaru. | Pengurutan Newest berhasil. | Pass |
| TRX-009 | Mengurutkan transaksi terlama | Transaksi diurutkan dari tanggal terlama. | Pengurutan Oldest berhasil. | Pass |
| TRX-010 | Mengurutkan nominal tertinggi | Transaksi diurutkan dari nominal tertinggi. | Pengurutan Highest berhasil. | Pass |
| TRX-011 | Mengurutkan nominal terendah | Transaksi diurutkan dari nominal terendah. | Pengurutan Lowest berhasil. | Pass |
| TRX-012 | Menghapus transaksi | Transaksi dihapus dari riwayat dan saldo dompet disesuaikan. | Penghapusan transaksi berhasil. | Pass |

## 4.5 Pengujian Dompet

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| WAL-001 | Menambahkan dompet | Dompet berhasil ditambahkan. | Dompet berhasil ditambahkan. | Pass |
| WAL-002 | Menambahkan dompet tanpa nama | Sistem menolak nama dompet yang kosong. | Muncul validasi "Please fill..." pada kolom nama. | Pass |
| WAL-003 | Menambahkan dompet dengan saldo awal nol | Sistem menerima saldo awal Rp0 jika diperbolehkan. | Dompet dengan saldo awal Rp0 berhasil ditambahkan. | Pass |
| WAL-004 | Melihat daftar dompet | Sistem menampilkan daftar dompet pengguna. | Daftar dompet berhasil ditampilkan. | Pass |
| WAL-005 | Mengubah informasi dompet | Informasi dompet berhasil diperbarui. | Perubahan informasi dompet berhasil. | Pass |
| WAL-006 | Mengubah saldo secara manual | Saldo dompet berhasil diperbarui. | Perubahan saldo secara manual berhasil. | Pass |
| WAL-007 | Menghapus dompet | Dompet dihapus sesuai ketentuan sistem. | Riwayat transaksi tetap ada, tetapi nama dompet tidak ditampilkan. | Perlu Perbaikan |
| WAL-008 | Memeriksa saldo setelah transaksi | Saldo berubah sesuai jenis dan nominal transaksi. | Perubahan saldo sesuai transaksi. | Pass |

## 4.6 Pengujian Kategori

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| CAT-001 | Menampilkan kategori | Sistem menampilkan kategori pemasukan dan pengeluaran. | Kategori berhasil ditampilkan. | Pass |
| CAT-002 | Menambahkan kategori pribadi | Kategori baru berhasil ditambahkan. | Kategori pribadi berhasil ditambahkan. | Pass |
| CAT-003 | Mengubah kategori pribadi | Informasi kategori berhasil diperbarui. | Kategori pribadi berhasil diubah. | Pass |
| CAT-004 | Menghapus kategori pribadi | Kategori pribadi berhasil dihapus dari daftar. | Kategori pribadi berhasil dihapus. | Pass |
| CAT-005 | Memeriksa riwayat setelah kategori dihapus | Riwayat transaksi tetap menampilkan informasi kategori sebelumnya. | Transaksi tetap ada, tetapi nama kategori ikut hilang. | Perlu Perbaikan |

## 4.7 Pengujian Budget Management

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| BUD-001 | Membuat anggaran | Anggaran berhasil dibuat. | Anggaran berhasil dibuat. | Pass |
| BUD-002 | Membuat anggaran dengan kategori dan bulan yang sama | Sistem mencegah pembuatan anggaran duplikat. | Muncul pesan "Failed to set budget." | Pass* |
| BUD-003 | Melihat daftar anggaran | Sistem menampilkan anggaran pengguna. | Daftar anggaran berhasil ditampilkan. | Pass |
| BUD-004 | Mengubah anggaran | Perubahan anggaran berhasil disimpan. | Perubahan anggaran berhasil. | Pass |
| BUD-005 | Menghapus anggaran | Anggaran berhasil dihapus. | Penghapusan anggaran berhasil. | Pass |
| BUD-006 | Menghitung penggunaan anggaran | Penggunaan anggaran dihitung berdasarkan transaksi terkait. | Perhitungan penggunaan anggaran berhasil. | Pass |
| BUD-007 | Memunculkan peringatan threshold | Sistem menampilkan notifikasi ketika threshold tercapai. | Peringatan threshold berhasil muncul. | Pass |
| BUD-008 | Mengubah threshold | Nilai threshold berhasil diperbarui. | Perubahan threshold berhasil. | Pass |

*Catatan BUD-002: Status Pass berlaku apabila anggaran duplikat benar-benar tidak tersimpan. Pesan kesalahan masih perlu diperiksa agar lebih informatif.*

## 4.8 Pengujian Laporan dan Ekspor Excel

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| REP-001 | Melihat Transaction Overview | Dashboard menampilkan grafik transaksi tahunan. | Transaction Overview tersedia pada Dashboard. Tidak terdapat halaman Reports terpisah. | Pass |
| REP-002 | Mengekspor transaksi | Sistem menghasilkan file Excel berformat `.xlsx`. | Ekspor transaksi berhasil dan file terunduh. | Pass |
| REP-003 | Memeriksa isi file ekspor | File memuat Tanggal, Waktu, Kategori, Nama Transaksi, Tipe, Nominal, dan Catatan. | Isi file ekspor sesuai dengan kolom yang diharapkan. | Pass |
| REP-004 | Mengekspor ketika belum ada transaksi | Sistem dapat menghasilkan file tanpa data transaksi tanpa mengalami kesalahan. | Ekspor berhasil dan file tidak berisi data transaksi. | Pass |

## 4.9 Pengujian Profil dan Pengaturan Akun

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| PROF-001 | Melihat profil | Sistem menampilkan informasi profil pengguna. | Profil berhasil ditampilkan. | Pass |
| PROF-002 | Mengubah nama lengkap | Nama lengkap berhasil diperbarui. | Nama lengkap berhasil diubah. | Pass |
| PROF-003 | Mengubah username | Username berhasil diperbarui. | Username berhasil diubah. | Pass |
| PROF-004 | Mengubah email | Email berhasil diperbarui. | Email berhasil diubah. | Pass |
| PROF-005 | Mengubah nomor telepon dan alamat | Nomor telepon dan alamat berhasil diperbarui. | Nomor telepon dan alamat berhasil diubah. | Pass |
| PROF-006 | Mengubah password | Password berhasil diperbarui dan dapat digunakan untuk login. | Password berhasil diubah. | Pass |

## 4.10 Pengujian Notifikasi

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| NOT-001 | Menampilkan toast notification | Toast muncul setelah aktivitas berhasil dilakukan. | Toast notification berhasil ditampilkan. | Pass |
| NOT-002 | Menampilkan peringatan anggaran | Sistem menghasilkan notifikasi ketika threshold tercapai. | Peringatan anggaran berhasil ditampilkan. | Pass |
| NOT-003 | Membuka notifikasi setelah berpindah halaman | Notifikasi tersimpan dan tetap dapat dilihat. | Notifikasi tetap dapat dilihat setelah berpindah halaman. | Pass |
| NOT-004 | Menandai notifikasi sebagai dibaca | Status notifikasi berubah menjadi telah dibaca. | Notifikasi berhasil ditandai sebagai dibaca. | Pass |
| NOT-005 | Menghapus notifikasi | Notifikasi berhasil dihapus dari daftar. | Notifikasi berhasil dihapus. | Pass |

## 4.11 Fitur yang Belum Diimplementasikan

Fitur berikut belum dapat diuji karena belum tersedia dalam implementasi aplikasi.

| ID | Fitur | Status Implementasi | Keterangan |
|---|---|---|---|
| AI-001 | AI Budget Recommendation | Belum Diimplementasikan | Belum tersedia fungsi untuk menghasilkan rekomendasi anggaran menggunakan AI. |
| SHOP-001 | E-Toll Card Shop | Belum Diimplementasikan | Belum tersedia fungsi pembelian kartu e-toll di dalam aplikasi. |

Kedua fitur tersebut dicatat sebagai fitur yang belum diimplementasikan, bukan sebagai kasus pengujian yang gagal.

---

# 5. Rekapitulasi Hasil Pengujian

Rekapitulasi berikut berdasarkan hasil pengujian yang telah dilaporkan.

| Modul | Jumlah Kasus | Pass | Fail | Perlu Perbaikan |
|---|---:|---:|---:|---:|
| Registrasi | 5 | 4 | 1 | 0 |
| Login dan Logout | 6 | 6 | 0 | 0 |
| Dashboard | 6 | 6 | 0 | 0 |
| Transaksi | 12 | 12 | 0 | 0 |
| Dompet | 8 | 7 | 0 | 1 |
| Kategori | 5 | 4 | 0 | 1 |
| Budget Management | 8 | 8* | 0 | 0 |
| Laporan dan Ekspor | 4 | 4 | 0 | 0 |
| Profil | 6 | 6 | 0 | 0 |
| Notifikasi | 5 | 5 | 0 | 0 |
| **Total** | **65** | **62** | **1** | **2** |

*Status BUD-002 perlu dikonfirmasi dengan memastikan anggaran duplikat memang tidak tersimpan.*

## 5.1 Temuan Pengujian

Berdasarkan pengujian yang dilakukan, ditemukan beberapa hal yang perlu diperhatikan:

1. **Registrasi email duplikat:** aplikasi masih menampilkan pesan registrasi berhasil ketika email yang sudah digunakan dimasukkan. Validasi email unik perlu diperbaiki.
2. **Penghapusan dompet:** riwayat transaksi tetap tersimpan, tetapi nama dompet tidak lagi ditampilkan. Perlu dipastikan apakah perilaku ini memang sesuai rancangan.
3. **Penghapusan kategori:** riwayat transaksi tetap tersimpan, tetapi nama kategori ikut hilang. Perlu ditinjau agar informasi riwayat tetap jelas.
4. **Anggaran duplikat:** sistem menampilkan pesan kegagalan ketika kategori dan periode yang sama digunakan. Perlu dipastikan tidak ada data duplikat yang tersimpan dan pesan kesalahan lebih informatif.

---

# 6. Kesimpulan Pengujian

Pengujian aplikasi FinTrack dilakukan menggunakan metode Black Box Testing terhadap fitur yang telah diimplementasikan.

Berdasarkan hasil pengujian awal, sebagian besar fungsi aplikasi telah berjalan sesuai hasil yang diharapkan. Namun, masih ditemukan beberapa ketidaksesuaian, terutama pada validasi email duplikat serta tampilan informasi riwayat transaksi setelah dompet atau kategori dihapus.

Perbaikan perlu dilakukan pada temuan tersebut, kemudian pengujian ulang dilaksanakan untuk memastikan bahwa perubahan telah menyelesaikan masalah.

**Kesimpulan akhir:** [Perbarui setelah seluruh perbaikan dan pengujian ulang selesai.]

---

# 7. Lampiran

## 7.1 Bukti Pengujian

Lampirkan screenshot yang menunjukkan proses dan hasil pengujian.

Format nama file yang disarankan:

- `TC-REG-001.png`
- `TC-AUTH-001.png`
- `TC-TRX-001.png`
- `TC-WAL-001.png`
- `TC-CAT-001.png`
- `TC-BUD-001.png`
- `TC-REP-001.png`
- `TC-PROF-001.png`
- `TC-NOT-001.png`

## 7.2 Catatan Perbaikan

| No. | ID Pengujian | Temuan | Perbaikan | Tanggal Perbaikan | Penanggung Jawab | Hasil Pengujian Ulang |
|---|---|---|---|---|---|---|
| 1 | REG-004 | Email duplikat masih dapat digunakan untuk registrasi. | [Isi setelah diperbaiki] | [Tanggal] | [Nama] | [Pass/Fail] |
| 2 | WAL-007 | Nama dompet tidak tampil pada riwayat setelah dompet dihapus. | [Isi setelah ditinjau] | [Tanggal] | [Nama] | [Pass/Fail] |
| 3 | CAT-005 | Nama kategori hilang pada riwayat setelah kategori dihapus. | [Isi setelah ditinjau] | [Tanggal] | [Nama] | [Pass/Fail] |
| 4 | BUD-002 | Pesan kegagalan anggaran duplikat kurang informatif. | [Isi setelah diperbaiki] | [Tanggal] | [Nama] | [Pass/Fail] |

## 7.3 Identitas Pelaksanaan Pengujian

| Keterangan | Isi |
|---|---|
| Tanggal Mulai Pengujian | [Tanggal] |
| Tanggal Selesai Pengujian | [Tanggal] |
| Penguji | [Nama anggota] |
| Versi Aplikasi | [Versi aplikasi] |
| Versi Dokumen DUPL | 1.0 |

