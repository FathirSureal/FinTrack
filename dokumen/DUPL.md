# DOKUMEN UJI PERANGKAT LUNAK (DUPL)

## FinTrack: Personal Finance Management System

**Mata Kuliah:** Implementasi dan Pengujian Perangkat Lunak  
**Program Studi:** Informatika, Direktorat Kampus Surabaya, Universitas Telkom  
**Dosen Pengampu:** Daud Muhajir, S.Kom., M.Kom.  
**Versi Dokumen:** 1.4  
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
| 1.1 | 24 Desember 2026 | Pembaruan spesifikasi perangkat pengujian. | Kelompok FinTrack |
| 1.2 | 24 Desember 2026 | Penyesuaian ruang lingkup dan skenario pengujian Budget Management, AI Budget Recommendation, dan E-Toll Card Shop sesuai implementasi terbaru. | Kelompok FinTrack |
| 1.3 | 25 Desember 2026 | Dokumentasi pengujian proses fitur E-Toll Card Shop . | Kelompok FinTrack |
| 1.4 | 25 Desember 2026 | Dokumentasi pengujian proses fitur AI Budget Recomendation, & Update hasil uji fitur Budgeting . | Kelompok FinTrack |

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

Pengujian mencakup seluruh fitur aplikasi FinTrack yang telah diimplementasikan, yaitu:

1. Registrasi, login, dan logout.
2. Dashboard.
3. Pengelolaan transaksi.
4. Pengelolaan dompet.
5. Pengelolaan kategori.
6. Budget Management.
7. AI Budget Recommendation.
8. Laporan dan ekspor Excel.
9. Profil dan pengaturan akun.
10. Notifikasi.
11. E-Toll Card Shop.

Pengujian dilakukan terhadap fungsi utama, validasi masukan, interaksi antarmodul, serta keluaran yang dihasilkan oleh aplikasi.

## 1.3 Acuan Pengujian

- Dokumen Spesifikasi Kebutuhan Perangkat Lunak (SKPL) FinTrack.
- Dokumen Deskripsi Perancangan Perangkat Lunak (DPPL) FinTrack.
- Implementasi aplikasi FinTrack.
- Database aplikasi FinTrack.

## 1.4 Definisi Status Pengujian

| Status | Keterangan |
|---|---|
| Pass | Hasil aktual sesuai dengan hasil yang diharapkan. |
| Fail | Hasil aktual tidak sesuai dengan hasil yang diharapkan. |
| Belum Diuji | Pengujian belum dilakukan atau hasil aktual belum didokumentasikan. |
| Perlu Perbaikan | Ditemukan kekurangan yang perlu diperbaiki atau ditinjau kembali. |

---

# 2. Lingkungan Pengujian

## 2.1 Perangkat Keras

| Komponen | Spesifikasi |
|---|---|
| Perangkat | Laptop MSI Sword 16 HX |
| Prosesor | Intel Core i7-13700HX |
| RAM | 16 GB DDR5 4800 MT/s |
| Penyimpanan | 1 TB SSD |

## 2.2 Perangkat Lunak

| Komponen | Teknologi / Versi |
|---|---|
| Sistem Operasi | Windows 11 |
| IDE | Apache NetBeans / Visual Studio Code |
| Bahasa Pemrograman | Java |
| Target Kompilasi | Java 8 |
| JDK Runtime | OpenJDK 25.0.2 Temurin |
| Web Server | Apache Tomcat 8.5.96 |
| Database | MariaDB 10.4.32 / MySQL-compatible |
| Database Management | HeidiSQL |
| Database Server Control | XAMPP dan Windows PowerShell |
| Browser | Google Chrome dan Brave |
| Frontend | JSP, HTML, CSS, Bootstrap 5.3.0 |
| Build Tool | Apache Maven |

## 2.3 Konfigurasi Pengujian

Pengujian dilakukan pada aplikasi FinTrack yang dijalankan secara lokal melalui Apache Tomcat. Database dijalankan melalui XAMPP dan dikelola menggunakan HeidiSQL.

Alamat aplikasi:

`http://localhost:[port]/FinTrack/`

Alamat tersebut disesuaikan dengan konfigurasi aplikasi yang digunakan.

---

# 3. Metode Pengujian

## 3.1 Black Box Testing

Pengujian menggunakan metode Black Box Testing, yaitu pengujian yang berfokus pada masukan dan keluaran aplikasi tanpa memeriksa struktur kode program secara langsung.

Pengujian dilakukan dengan memasukkan data valid dan tidak valid, kemudian membandingkan hasil aktual dengan hasil yang diharapkan.

## 3.2 Jenis Pengujian

1. **Functional Testing:** menguji apakah fitur berjalan sesuai fungsinya.
2. **Validation Testing:** menguji validasi masukan pengguna.
3. **Integration Testing:** menguji hubungan antarfitur, seperti transaksi dengan perubahan saldo dompet serta rekomendasi AI dengan Budget Management.
4. **User Interface Testing:** menguji tampilan dan interaksi antarmuka.
5. **Transaction Testing:** menguji proses pemesanan dan pembayaran pada E-Toll Card Shop.

---

# 4. Skenario dan Kasus Pengujian

Keterangan: Hasil aktual dan status pengujian mengikuti hasil pengujian yang telah dilaporkan. Kasus yang belum memiliki hasil pengujian aktual ditandai dengan status Belum Diuji.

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
| WAL-002 | Menambahkan dompet tanpa nama | Sistem menolak nama dompet yang kosong. | Muncul validasi pada kolom nama. | Pass |
| WAL-003 | Menambahkan dompet dengan saldo awal nol | Sistem menerima saldo awal Rp0. | Dompet dengan saldo awal Rp0 berhasil ditambahkan. | Pass |
| WAL-004 | Melihat daftar dompet | Sistem menampilkan daftar dompet pengguna. | Daftar dompet berhasil ditampilkan. | Pass |
| WAL-005 | Mengubah informasi dompet | Informasi dompet berhasil diperbarui. | Perubahan informasi dompet berhasil. | Pass |
| WAL-006 | Mengubah saldo secara manual | Saldo dompet berhasil diperbarui. | Perubahan saldo secara manual berhasil. | Pass |
| WAL-007 | Menghapus dompet | Dompet dihapus sesuai ketentuan sistem dan informasi riwayat tetap dapat dipahami. | Riwayat transaksi tetap ada, tetapi nama dompet tidak ditampilkan. | Perlu Perbaikan |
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

Pengujian Budget Management dilakukan untuk memastikan pengguna dapat mengelola anggaran bulanan berdasarkan kategori pengeluaran, memantau penggunaan anggaran, serta memperoleh peringatan ketika batas penggunaan yang ditentukan tercapai.

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| BUD-001 | Membuat anggaran | Anggaran berhasil dibuat berdasarkan kategori dan periode yang dipilih. | Anggaran berhasil dibuat. | Pass |
| BUD-002 | Membuat anggaran dengan kategori dan bulan yang sama | Sistem mencegah pembuatan anggaran duplikat. | Muncul pesan "Failed to set budget.". | Pass |
| BUD-003 | Melihat daftar anggaran | Sistem menampilkan daftar anggaran pengguna. | Daftar anggaran berhasil ditampilkan. | Pass |
| BUD-004 | Mengubah pengaturan threshold | Sistem menyimpan perubahan nilai threshold peringatan. | Perubahan threshold berhasil. | Pass |
| BUD-005 | Menghapus anggaran | Anggaran berhasil dihapus tanpa menghapus transaksi terkait. | Penghapusan anggaran berhasil. | Pass |
| BUD-006 | Menghitung penggunaan anggaran | Penggunaan anggaran dihitung berdasarkan transaksi pengeluaran yang sesuai dengan kategori dan periode anggaran. | Perhitungan penggunaan anggaran berhasil. | Pass |
| BUD-007 | Memunculkan peringatan threshold | Sistem menampilkan notifikasi ketika penggunaan anggaran mencapai threshold. | Peringatan threshold berhasil muncul. | Pass |
| BUD-008 | Memeriksa perubahan threshold | Sistem menggunakan nilai threshold terbaru untuk menentukan peringatan anggaran. | Perubahan threshold berhasil diterapkan. | Pass |

*Catatan BUD-002: Status Pass berlaku apabila anggaran duplikat benar-benar tidak tersimpan. Pesan kesalahan masih perlu diperiksa agar lebih informatif.*

## 4.8 Pengujian AI Budget Recommendation

Pengujian AI Budget Recommendation dilakukan untuk memastikan sistem dapat menghasilkan rekomendasi anggaran secara otomatis berdasarkan kondisi keuangan dan kebiasaan transaksi pengguna. Rekomendasi yang dihasilkan dapat dipilih dan diterapkan ke fitur Budget Management.

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| AI-001 | Membuka halaman AI Budget Recommendation | Sistem menampilkan halaman rekomendasi anggaran AI. | Jendela Rekomendasi Budget tampil dengan baik. | Pass |
| AI-002 | Memilih kategori pengeluaran | Pengguna dapat memilih kategori pengeluaran yang akan dianalisis. | Kategori pengeluaran berhasil dipilih. | Pass |
| AI-003 | Menghasilkan rekomendasi anggaran | Sistem menghasilkan rekomendasi anggaran berdasarkan kondisi keuangan dan riwayat transaksi pengguna. | Rekomendasi anggaran berhasil dihasilkan berdasarkan ringkasan pemasukan dan pengeluaran pengguna. | Pass |
| AI-004 | Memeriksa informasi rekomendasi | Sistem menampilkan rekomendasi nominal anggaran dan informasi pendukung yang dihasilkan AI. | Nominal rekomendasi dan informasi pendukung tampil sesuai. | Pass |
| AI-005 | Menerapkan rekomendasi ke Budget Management | Rekomendasi yang dipilih berhasil diterapkan sebagai anggaran pada Budget Management. | Rekomendasi berhasil diterapkan dan anggaran tampil pada Budget Management. | Pass |
| AI-006 | Menghasilkan rekomendasi untuk kategori pengeluaran lainnya secara terpisah. | Sistem menghasilkan rekomendasi baru berdasarkan kategori pengeluaran yang dipilih pengguna. | Rekomendasi baru berhasil dihasilkan sesuai kategori yang dipilih. | Pass |

## 4.9 Pengujian Laporan dan Ekspor Excel

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| REP-001 | Melihat Transaction Overview | Dashboard menampilkan grafik transaksi tahunan. | Transaction Overview tersedia pada Dashboard. Tidak terdapat halaman Reports terpisah. | Pass |
| REP-002 | Mengekspor transaksi | Sistem menghasilkan file Excel berformat `.xlsx`. | Ekspor transaksi berhasil dan file terunduh. | Pass |
| REP-003 | Memeriksa isi file ekspor | File memuat Tanggal, Waktu, Kategori, Nama Transaksi, Tipe, Nominal, dan Catatan. | Isi file ekspor sesuai dengan kolom yang diharapkan. | Pass |
| REP-004 | Mengekspor ketika belum ada transaksi | Sistem dapat menghasilkan file tanpa data transaksi tanpa mengalami kesalahan. | Ekspor berhasil dan file tidak berisi data transaksi. | Pass |

## 4.10 Pengujian Profil dan Pengaturan Akun

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| PROF-001 | Melihat profil | Sistem menampilkan informasi profil pengguna. | Profil berhasil ditampilkan. | Pass |
| PROF-002 | Mengubah nama lengkap | Nama lengkap berhasil diperbarui. | Nama lengkap berhasil diubah. | Pass |
| PROF-003 | Mengubah username | Username berhasil diperbarui. | Username berhasil diubah. | Pass |
| PROF-004 | Mengubah email | Email berhasil diperbarui. | Email berhasil diubah. | Pass |
| PROF-005 | Mengubah nomor telepon dan alamat | Nomor telepon dan alamat berhasil diperbarui. | Nomor telepon dan alamat berhasil diubah. | Pass |
| PROF-006 | Mengubah password | Password berhasil diperbarui dan dapat digunakan untuk login. | Password berhasil diubah. | Pass |

## 4.11 Pengujian Notifikasi

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| NOT-001 | Menampilkan toast notification | Toast muncul setelah aktivitas berhasil dilakukan. | Toast notification berhasil ditampilkan. | Pass |
| NOT-002 | Menampilkan peringatan anggaran | Sistem menghasilkan notifikasi ketika threshold tercapai. | Peringatan anggaran berhasil ditampilkan. | Pass |
| NOT-003 | Membuka notifikasi setelah berpindah halaman | Notifikasi tersimpan dan tetap dapat dilihat. | Notifikasi tetap dapat dilihat setelah berpindah halaman. | Pass |
| NOT-004 | Menandai notifikasi sebagai dibaca | Status notifikasi berubah menjadi telah dibaca. | Notifikasi berhasil ditandai sebagai dibaca. | Pass |
| NOT-005 | Menghapus notifikasi | Notifikasi berhasil dihapus dari daftar. | Notifikasi berhasil dihapus. | Pass |

## 4.12 Pengujian E-Toll Card Shop

Pengujian E-Toll Card Shop dilakukan untuk memastikan pengguna dapat melihat katalog kartu e-toll, memilih produk, melakukan pemesanan, mengisi alamat pengiriman, dan mengikuti status pesanan. Produk yang tersedia meliputi Mandiri e-money, BRIZZI, BCA Flazz, dan BNI TapCash.

| ID | Skenario | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|
| SHOP-001 | Membuka halaman E-Toll Card Shop | Sistem menampilkan halaman toko dan daftar produk kartu e-toll. | Halaman toko dan daftar produk tampil dengan baik. | Pass |
| SHOP-002 | Melihat detail produk | Sistem menampilkan informasi produk, seperti nama, gambar, harga, dan deskripsi. | Nama, gambar, harga, dan deskripsi produk tampil sesuai. | Pass |
| SHOP-003 | Menambahkan produk ke favorit | Produk berhasil ditambahkan ke daftar favorit pengguna. | Produk berhasil masuk ke daftar favorit pengguna. | Pass |
| SHOP-004 | Menambahkan produk ke keranjang | Produk berhasil dimasukkan ke keranjang belanja. | Produk berhasil masuk ke keranjang belanja. | Pass |
| SHOP-005 | Melakukan pembelian langsung | Pengguna dapat melanjutkan pembelian melalui fitur Buy Now. | Pengguna berhasil melanjutkan pembelian melalui Buy Now. | Pass |
| SHOP-006 | Melakukan checkout | Sistem menampilkan proses checkout dan meminta informasi alamat pengiriman. | Proses checkout tampil dan sistem meminta alamat pengiriman. | Pass |
| SHOP-007 | Checkout tanpa alamat pengiriman | Sistem meminta pengguna melengkapi alamat pengiriman sebelum melanjutkan pesanan. | Pesanan tidak dilanjutkan dan sistem meminta alamat pengiriman dilengkapi. | Pass |
| SHOP-008 | Melakukan pembayaran melalui Midtrans | Sistem mengarahkan atau memproses pengguna melalui payment gateway Midtrans untuk menyelesaikan pembayaran. | Pengguna diarahkan ke Midtrans Sandbox dan pembayaran berhasil diproses. | Pass |
| SHOP-009 | Melihat status pesanan | Sistem menampilkan status pesanan sesuai proses pemesanan. | Status pesanan tampil sesuai proses pemesanan. | Pass |
| SHOP-010 | Membatalkan pesanan sebelum pembayaran | Pengguna dapat membatalkan pesanan yang belum dibayar. | Pesanan yang belum dibayar berhasil dibatalkan. | Pass |
| SHOP-011 | Melihat informasi pengiriman | Sistem menampilkan nomor resi ketika pesanan telah memasuki proses pengiriman. | Nomor resi tampil pada pesanan yang memasuki proses pengiriman. | Pass |
| SHOP-012 | Melihat riwayat pesanan | Pengguna dapat melihat daftar pesanan yang pernah dilakukan. | Daftar riwayat pesanan tampil dengan baik. | Pass |

Keterangan tambahan: Status pesanan yang digunakan pada proses pemesanan meliputi Menunggu Pembayaran, Diproses, Dikirim, dan Selesai. Informasi pengiriman menggunakan nomor resi yang dapat digunakan pengguna untuk melakukan pelacakan melalui layanan kurir terkait.

---

# 5. Rekapitulasi Hasil Pengujian

Rekapitulasi berikut mencakup seluruh kasus pengujian yang tercantum pada dokumen. Kasus AI Budget Recommendation dan E-Toll Card Shop telah dimasukkan ke dalam ruang lingkup pengujian karena kedua fitur telah diimplementasikan. Namun, statusnya tetap Belum Diuji sampai hasil pengujian aktual didokumentasikan.

| Modul | Jumlah Kasus | Pass | Fail | Perlu Perbaikan | Belum Diuji |
|---|---:|---:|---:|---:|---:|
| Registrasi | 5 | 4 | 1 | 0 | 0 |
| Login dan Logout | 6 | 6 | 0 | 0 | 0 |
| Dashboard | 6 | 6 | 0 | 0 | 0 |
| Transaksi | 12 | 12 | 0 | 0 | 0 |
| Dompet | 8 | 7 | 0 | 1 | 0 |
| Kategori | 5 | 4 | 0 | 1 | 0 |
| Budget Management | 8 | 8* | 0 | 0 | 0 |
| AI Budget Recommendation | 6 | 6 | 0 | 0 | 0 |
| Laporan dan Ekspor | 4 | 4 | 0 | 0 | 0 |
| Profil | 6 | 6 | 0 | 0 | 0 |
| Notifikasi | 5 | 5 | 0 | 0 | 0 |
| E-Toll Card Shop | 12 | 12 | 0 | 0 | 0 |
| **Total** | **83** | **80** | **1** | **2** | **0** |

Persentase kelulusan: **96,39%** (80 dari 83 kasus).

## 5.1 Temuan Pengujian

Berdasarkan hasil pengujian yang telah dilaporkan, ditemukan beberapa hal yang perlu diperhatikan:

1. **Registrasi email duplikat:** aplikasi masih menampilkan pesan registrasi berhasil ketika email yang sudah digunakan dimasukkan. Validasi email unik perlu diperbaiki.
2. **Penghapusan dompet:** riwayat transaksi tetap tersimpan, tetapi nama dompet tidak lagi ditampilkan. Perlu dipastikan apakah perilaku ini sudah sesuai dengan rancangan sistem.
3. **Penghapusan kategori:** riwayat transaksi tetap tersimpan, tetapi nama kategori ikut hilang. Perlu ditinjau agar informasi riwayat tetap jelas.
4. **Anggaran duplikat:** sistem menampilkan pesan kegagalan ketika kategori dan periode yang sama digunakan. Perlu dipastikan tidak ada data duplikat yang tersimpan dan pesan kesalahan lebih informatif.
5. **AI Budget Recommendation:** pengujian fungsional perlu didokumentasikan untuk memastikan rekomendasi yang dihasilkan dapat diterapkan ke Budget Management.
6. **E-Toll Card Shop:** pengujian perlu dilakukan terhadap proses pemesanan, checkout, pembayaran melalui Midtrans, serta perubahan status pesanan.

---

# 6. Kesimpulan Pengujian

Pengujian aplikasi FinTrack dilakukan menggunakan metode Black Box Testing terhadap fitur-fitur yang telah diimplementasikan.

Berdasarkan hasil pengujian yang telah dilaporkan, sebagian besar fungsi aplikasi telah berjalan sesuai dengan hasil yang diharapkan. Namun, masih ditemukan beberapa ketidaksesuaian, terutama pada validasi email duplikat serta tampilan informasi riwayat transaksi setelah dompet atau kategori dihapus.

Pengujian Budget Management menunjukkan bahwa fungsi pembuatan anggaran, pemantauan penggunaan anggaran, dan peringatan threshold telah berjalan sesuai hasil pengujian yang dilaporkan.

Sementara itu, AI Budget Recommendation dan E-Toll Card Shop telah dimasukkan ke dalam ruang lingkup pengujian karena fitur tersebut telah diimplementasikan. Hasil pengujian kedua fitur perlu dilengkapi berdasarkan pelaksanaan pengujian aktual.

**Kesimpulan akhir:** Kesimpulan akhir pengujian ditetapkan setelah seluruh kasus pengujian, termasuk AI Budget Recommendation dan E-Toll Card Shop, selesai diuji serta temuan yang ada telah ditinjau atau diperbaiki.

---

# 7. Lampiran

## 7.1 Bukti Pengujian

Lampirsn screenshot yang menunjukkan proses dan hasil pengujian aplikasi pada fitur critical (Create New Wallet -> Create New Transaction -> Add Category -> Budget -> AI budgeting -> E-Toll card shop -> Cart -> Profile Address-> Payment -> Purchase History) .

### TC-WAL-001
![TC-WAL-001](images/TC-WAL-001.png)

### TC-WAL-002
![TC-WAL-002](images/TC-WAL-002.png)

### TC-WAL-003
![TC-WAL-003](images/TC-WAL-003.png)

### TC-TRX-001
![TC-TRX-001](images/TC-TRX-001.png)

### TC-TRX-002
![TC-TRX-002](images/TC-TRX-002.png)

### TC-TRX-003
![TC-TRX-003](images/TC-TRX-003.png)

### TC-DASH-001
![TC-DASH-001](images/TC-DASH-001.png)

### TC-TRX-004
![TC-TRX-004](images/TC-TRX-004.png)

### TC-CAT-001
![TC-CAT-001](images/TC-CAT-001.png)

### TC-CAT-002
![TC-CAT-002](images/TC-CAT-002.png)

### TC-CAT-003
![TC-CAT-003](images/TC-CAT-003.png)

### TC-BUD-001
![TC-BUD-001](images/TC-BUD-001.png)

### TC-BUD-002
![TC-BUD-002](images/TC-BUD-002.png)

### TC-BUD-003
![TC-BUD-003](images/TC-BUD-003.png)

### TC-AI-001
![TC-AI-001](images/TC-AI-001.png)

### TC-AI-002
![TC-AI-002](images/TC-AI-002.png)

### TC-AI-003
![TC-AI-003](images/TC-AI-003.png)

### TC-AI-004
![TC-AI-004](images/TC-AI-004.png)

### TC-SHOP-001
![TC-SHOP-001](images/TC-SHOP-001.png)

### TC-CART-001
![TC-CART-001](images/TC-CART-001.png)

### TC-CART-002
![TC-CART-002](images/TC-CART-002.png)

### TC-PROF-001
![TC-PROF-001](images/TC-PROF-001.png)

### TC-CART-003
![TC-CART-003](images/TC-CART-003.png)

### TC-CART-004
![TC-CART-004](images/TC-CART-004.png)

### TC-PAY-001
![TC-PAY-001](images/TC-PAY-001.png)

### TC-PAY-002
![TC-PAY-002](images/TC-PAY-002.png)

### TC-HIST-001
![TC-HIST-001](images/TC-HIST-001.png)

### TC-HIST-002
![TC-HIST-002](images/TC-HIST-002.png)

 Singkatan | Kepanjangan | Keterangan |
|---|---|---|
| TC | Test Case | Kasus uji |
| WAL | Wallet | Pengujian fitur dompet |
| TRX | Transaction | Pengujian fitur transaksi |
| DASH | Dashboard | Pengujian halaman dashboard |
| CAT | Category | Pengujian fitur kategori |
| BUD | Budget | Pengujian fitur anggaran |
| AI | Artificial Intelligence | Pengujian rekomendasi anggaran berbasis AI |
| SHOP | Shop | Pengujian halaman toko kartu e-money |
| CART | Shopping Cart | Pengujian keranjang dan checkout |
| PROF | Profile | Pengujian fitur profil |
| PAY | Payment | Pengujian pembayaran melalui Midtrans Sandbox |
| HIST | History | Pengujian riwayat pembelian |

## 7.2 Catatan Temuan Pengujian

Bagian ini berisi dokumentasi temuan atau ketidaksesuaian yang ditemukan selama proses pengujian aplikasi FinTrack. Temuan dicatat sebagai bahan evaluasi dan dokumentasi kondisi aplikasi pada saat pengujian dilakukan. Temuan tidak harus ditindaklanjuti dengan perbaikan selama tidak menjadi persyaratan dari pengujian.

| No. | ID Pengujian | Temuan Pengujian | Keterangan |
|---|---|---|---|
| 1 | REG-004 | Sistem menampilkan pesan registrasi berhasil ketika pengguna memasukkan email yang sudah terdaftar. | Validasi email duplikat belum berjalan sesuai hasil yang diharapkan. |
| 2 | WAL-007 | Setelah dompet dihapus, riwayat transaksi tetap tersimpan, tetapi nama dompet tidak lagi ditampilkan. | Informasi dompet pada riwayat transaksi berubah setelah dompet dihapus. |
| 3 | CAT-005 | Setelah kategori dihapus, riwayat transaksi tetap tersimpan, tetapi nama kategori tidak lagi ditampilkan. | Informasi kategori pada riwayat transaksi berubah setelah kategori dihapus. |


## 7.3 Identitas Pelaksanaan Pengujian

| Keterangan | Isi |
|---|---| 
| Tanggal Mulai Pengujian | 24 Desember 2026 |
| Tanggal Selesai Pengujian | 24 Desember 2026 |
| Penguji | Bethari Nevyta Amaries |
| Versi Aplikasi | 1.2 |
| Versi Dokumen DUPL | 1.2 |

| Keterangan | Isi |
|---|---| 
| Tanggal Mulai Pengujian | 25 Desember 2026 |
| Tanggal Selesai Pengujian | 25 Desember 2026 |
| Penguji | Fathir Al Farih |
| Versi Aplikasi | 1.3 |
| Versi Dokumen DUPL | 1.3 |

| Keterangan | Isi |
|---|---| 
| Tanggal Mulai Pengujian | 25 Desember 2026 |
| Tanggal Selesai Pengujian | 25 Desember 2026 |
| Penguji | Fathir Al Farih |
| Versi Aplikasi | 1.3 |
| Versi Dokumen DUPL | 1.4 |
