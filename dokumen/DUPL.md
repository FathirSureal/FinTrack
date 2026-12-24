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
| 1.0 | [Isi tanggal] | Pembuatan dokumen pengujian perangkat lunak FinTrack. | [Nama] |

---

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

Dokumen Uji Perangkat Lunak (DUPL) ini disusun untuk mendokumentasikan proses pengujian aplikasi FinTrack: Personal Finance Management System.

Pengujian dilakukan untuk memastikan bahwa setiap fitur yang telah diimplementasikan dapat berjalan sesuai dengan kebutuhan yang telah ditentukan dalam dokumen SKPL dan rancangan DPPL.

## 1.2 Ruang Lingkup Pengujian

Pengujian mencakup fitur FinTrack yang telah diimplementasikan, yaitu:

1. Registrasi akun.
2. Login dan logout.
3. Dashboard.
4. Pengelolaan transaksi.
5. Pengelolaan dompet.
6. Pengelolaan kategori.
7. Pengelolaan anggaran.
8. Laporan dan ekspor Excel.
9. Profil dan pengaturan akun.
10. Notifikasi.

Fitur AI Budget Recommendation dan E-Toll Card Shop tidak termasuk dalam pengujian fungsional versi ini karena belum diimplementasikan sebagai fitur yang dapat digunakan pengguna.

## 1.3 Acuan Pengujian

Pengujian mengacu pada:
- Dokumen Spesifikasi Kebutuhan Perangkat Lunak (SKPL) FinTrack.
- Dokumen Deskripsi Perancangan Perangkat Lunak (DPPL) FinTrack.
- Implementasi aplikasi FinTrack.
- Struktur database FinTrack.

## 1.4 Definisi Status Pengujian

| Status | Keterangan |
|---|---|
| Belum Diuji | Pengujian belum dilakukan. |
| Berhasil (Pass) | Hasil aktual sesuai dengan hasil yang diharapkan. |
| Gagal (Fail) | Hasil aktual tidak sesuai dengan hasil yang diharapkan. |
| Perlu Perbaikan | Ditemukan masalah yang perlu diperbaiki dan diuji ulang. |

---

# 2. Lingkungan Pengujian

## 2.1 Perangkat Keras

| Komponen | Spesifikasi |
|---|---|
| Perangkat | Laptop/Komputer |
| Prosesor | [Isi spesifikasi] |
| RAM | [Isi kapasitas] |
| Penyimpanan | [Isi kapasitas] |

## 2.2 Perangkat Lunak

| Komponen | Teknologi / Versi |
|---|---|
| Sistem Operasi | Windows 11 |
| IDE | Apache NetBeans |
| Bahasa Pemrograman | Java |
| Target Kompilasi | Java 8 |
| JDK Runtime | OpenJDK 25.0.2 Temurin |
| Web Server | Apache Tomcat 8.5.96 |
| Database | MySQL/MariaDB (sesuaikan dengan server aktif) |
| Database Management | HeidiSQL |
| Database Server Control | XAMPP Control Panel |
| Browser | Google Chrome |
| Frontend | JSP, HTML, CSS, Bootstrap 5.3.0 |
| Build Tool | Apache Maven |

## 2.3 Konfigurasi Pengujian

Pengujian dilakukan pada aplikasi FinTrack yang dijalankan secara lokal melalui Apache Tomcat. Database dijalankan melalui lingkungan XAMPP dan dikelola menggunakan HeidiSQL.

Alamat aplikasi:

`http://localhost:[port]/FinTrack/`

Catatan: Sesuaikan port dan context path dengan konfigurasi aplikasi yang digunakan.

---

# 3. Metode Pengujian

## 3.1 Black Box Testing

Pengujian menggunakan metode Black Box Testing, yaitu pengujian yang berfokus pada fungsi aplikasi berdasarkan masukan dan keluaran yang dihasilkan tanpa memeriksa struktur kode program secara langsung.

Pengujian dilakukan dengan memberikan berbagai masukan, termasuk masukan valid dan tidak valid, kemudian membandingkan hasil aktual dengan hasil yang diharapkan.

## 3.2 Jenis Pengujian

Jenis pengujian yang digunakan meliputi:

1. **Functional Testing:** memastikan setiap fitur berjalan sesuai fungsinya.
2. **Validation Testing:** memastikan sistem dapat menangani masukan yang valid maupun tidak valid.
3. **Integration Testing:** memeriksa hubungan antarfungsi, seperti transaksi dengan perubahan saldo dompet.
4. **User Interface Testing:** memeriksa tampilan dan interaksi antarmuka aplikasi.

---

# 4. Skenario dan Kasus Pengujian

## 4.1 Pengujian Registrasi

| ID | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| REG-001 | Registrasi dengan data valid | Mengisi seluruh data registrasi dengan informasi yang valid, kemudian menekan tombol Register. | Akun berhasil dibuat dan dapat digunakan untuk login. | [Isi hasil] | Belum Diuji |
| REG-002 | Registrasi dengan kolom wajib kosong | Mengosongkan salah satu kolom wajib kemudian menekan Register. | Sistem menolak registrasi dan menampilkan validasi. | [Isi hasil] | Belum Diuji |
| REG-003 | Registrasi dengan username yang sudah digunakan | Mengisi username yang telah terdaftar. | Sistem menolak pendaftaran dengan username tersebut. | [Isi hasil] | Belum Diuji |
| REG-004 | Registrasi dengan email yang sudah digunakan | Mengisi email yang telah terdaftar. | Sistem menolak pendaftaran dengan email tersebut. | [Isi hasil] | Belum Diuji |
| REG-005 | Konfirmasi password tidak sesuai | Mengisi Password dan Confirm Password dengan nilai berbeda. | Sistem menolak registrasi. | [Isi hasil] | Belum Diuji |

## 4.2 Pengujian Login dan Logout

| ID | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| AUTH-001 | Login menggunakan email | Memasukkan email dan password yang benar. | Pengguna berhasil masuk ke aplikasi. | [Isi hasil] | Belum Diuji |
| AUTH-002 | Login menggunakan username | Memasukkan username dan password yang benar. | Pengguna berhasil masuk ke aplikasi. | [Isi hasil] | Belum Diuji |
| AUTH-003 | Login menggunakan password salah | Memasukkan email atau username yang benar dengan password salah. | Sistem menolak login dan menampilkan pesan kesalahan. | [Isi hasil] | Belum Diuji |
| AUTH-004 | Login dengan akun tidak terdaftar | Memasukkan email atau username yang tidak terdaftar. | Sistem menolak login. | [Isi hasil] | Belum Diuji |
| AUTH-005 | Logout | Menekan tombol Logout setelah login. | Session berakhir dan pengguna kembali ke halaman login. | [Isi hasil] | Belum Diuji |
| AUTH-006 | Mengakses halaman terlindungi tanpa login | Membuka halaman internal aplikasi tanpa session aktif. | Sistem mengarahkan pengguna ke halaman login. | [Isi hasil] | Belum Diuji |

## 4.3 Pengujian Dashboard

| ID | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| DASH-001 | Menampilkan dashboard | Login dan membuka halaman Dashboard. | Dashboard menampilkan ringkasan kondisi keuangan. | [Isi hasil] | Belum Diuji |
| DASH-002 | Menampilkan total saldo | Memeriksa bagian Total Balance. | Sistem menampilkan nilai saldo sesuai data dompet. | [Isi hasil] | Belum Diuji |
| DASH-003 | Menampilkan pemasukan dan pengeluaran | Memeriksa Total Earnings dan Total Spending. | Nilai ditampilkan sesuai data transaksi pada periode yang digunakan. | [Isi hasil] | Belum Diuji |
| DASH-004 | Menampilkan aktivitas terbaru | Memeriksa bagian Recent Activity. | Sistem menampilkan transaksi terbaru. | [Isi hasil] | Belum Diuji |
| DASH-005 | Menampilkan grafik dan kategori | Memeriksa Spending Overview, Highest Spending Category, Average Expenses, Category Breakdown, dan Transaction Overview. | Informasi dan visualisasi ditampilkan sesuai data yang tersedia. | [Isi hasil] | Belum Diuji |
| DASH-006 | Dashboard tanpa transaksi | Membuka dashboard menggunakan akun yang belum memiliki transaksi. | Dashboard tetap dapat ditampilkan dengan nilai keuangan Rp0 jika belum ada data. | [Isi hasil] | Belum Diuji |

## 4.4 Pengujian Transaksi

| ID | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| TRX-001 | Menambahkan transaksi pemasukan | Mengisi nama transaksi, nominal, tanggal, kategori pemasukan, dompet, dan catatan, kemudian menyimpan. | Transaksi pemasukan berhasil disimpan. | [Isi hasil] | Belum Diuji |
| TRX-002 | Menambahkan transaksi pengeluaran | Mengisi data transaksi pengeluaran secara lengkap, kemudian menyimpan. | Transaksi pengeluaran berhasil disimpan. | [Isi hasil] | Belum Diuji |
| TRX-003 | Menambahkan transaksi dengan nominal tidak valid | Memasukkan nominal kosong, nol, atau nilai yang tidak sesuai aturan input. | Sistem menolak data yang tidak valid. | [Isi hasil] | Belum Diuji |
| TRX-004 | Menambahkan transaksi tanpa kategori | Tidak memilih kategori ketika membuat transaksi. | Sistem menampilkan validasi dan tidak menyimpan transaksi. | [Isi hasil] | Belum Diuji |
| TRX-005 | Menampilkan riwayat transaksi | Membuka halaman Transactions. | Sistem menampilkan riwayat transaksi pengguna. | [Isi hasil] | Belum Diuji |
| TRX-006 | Mencari transaksi | Memasukkan nama transaksi pada kolom pencarian. | Sistem menampilkan transaksi yang sesuai dengan nama pencarian. | [Isi hasil] | Belum Diuji |
| TRX-007 | Menyaring jenis transaksi | Memilih filter Income atau Expense. | Sistem hanya menampilkan transaksi sesuai jenis yang dipilih. | [Isi hasil] | Belum Diuji |
| TRX-008 | Mengurutkan transaksi terbaru | Memilih opsi Newest. | Transaksi ditampilkan dari tanggal terbaru. | [Isi hasil] | Belum Diuji |
| TRX-009 | Mengurutkan transaksi terlama | Memilih opsi Oldest. | Transaksi ditampilkan dari tanggal terlama. | [Isi hasil] | Belum Diuji |
| TRX-010 | Mengurutkan nominal tertinggi | Memilih opsi Highest. | Transaksi diurutkan berdasarkan nominal tertinggi. | [Isi hasil] | Belum Diuji |
| TRX-011 | Mengurutkan nominal terendah | Memilih opsi Lowest. | Transaksi diurutkan berdasarkan nominal terendah. | [Isi hasil] | Belum Diuji |
| TRX-012 | Menghapus transaksi | Memilih transaksi dan menjalankan fungsi Delete. | Transaksi terhapus dari riwayat dan saldo dompet disesuaikan. | [Isi hasil] | Belum Diuji |

## 4.5 Pengujian Dompet

| ID | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| WAL-001 | Menambahkan dompet | Mengisi nama, nomor akun/telepon, jenis dompet, provider, dan saldo awal. | Dompet berhasil ditambahkan. | [Isi hasil] | Belum Diuji |
| WAL-002 | Menambahkan dompet tanpa nama | Mengosongkan Wallet Name kemudian menyimpan. | Sistem menolak input dan menampilkan validasi. | [Isi hasil] | Belum Diuji |
| WAL-003 | Menambahkan dompet dengan saldo awal nol | Mengisi saldo awal Rp0. | Sistem menolak saldo awal yang tidak memenuhi ketentuan. | [Isi hasil] | Belum Diuji |
| WAL-004 | Melihat daftar dompet | Membuka halaman Wallets. | Sistem menampilkan dompet milik pengguna. | [Isi hasil] | Belum Diuji |
| WAL-005 | Mengubah informasi dompet | Mengubah informasi dompet dan menyimpan perubahan. | Informasi dompet berhasil diperbarui. | [Isi hasil] | Belum Diuji |
| WAL-006 | Mengubah saldo secara manual | Mengubah saldo dompet melalui fitur yang tersedia. | Saldo dompet diperbarui tanpa membuat transaksi baru. | [Isi hasil] | Belum Diuji |
| WAL-007 | Menghapus dompet | Menghapus salah satu dompet yang dimiliki pengguna. | Dompet dan riwayat transaksi terkait terhapus sesuai perilaku sistem. | [Isi hasil] | Belum Diuji |
| WAL-008 | Memeriksa saldo setelah transaksi | Menambahkan transaksi pemasukan atau pengeluaran. | Saldo dompet berubah sesuai nominal dan jenis transaksi. | [Isi hasil] | Belum Diuji |

## 4.6 Pengujian Kategori

| ID | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| CAT-001 | Menampilkan kategori | Membuka halaman Categories. | Sistem menampilkan kategori pemasukan dan pengeluaran. | [Isi hasil] | Belum Diuji |
| CAT-002 | Menambahkan kategori pribadi | Mengisi nama kategori dan jenis kategori. | Kategori berhasil ditambahkan. | [Isi hasil] | Belum Diuji |
| CAT-003 | Mengubah kategori pribadi | Memilih kategori pribadi dan mengubah namanya. | Informasi kategori berhasil diperbarui. | [Isi hasil] | Belum Diuji |
| CAT-004 | Menghapus kategori pribadi | Menghapus kategori yang dibuat pengguna. | Kategori berhasil dihapus dari daftar pengelolaan. | [Isi hasil] | Belum Diuji |
| CAT-005 | Memeriksa riwayat setelah kategori dihapus | Menghapus kategori yang telah digunakan transaksi, kemudian memeriksa riwayat transaksi. | Nama kategori tetap ditampilkan pada transaksi sebelumnya. | [Isi hasil] | Belum Diuji |

## 4.7 Pengujian Budget Management

| ID | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| BUD-001 | Membuat anggaran | Memilih kategori pengeluaran, nominal anggaran, periode, dan threshold. | Anggaran berhasil dibuat. | [Isi hasil] | Belum Diuji |
| BUD-002 | Membuat anggaran dengan kategori dan bulan yang sama | Membuat anggaran kedua pada kategori dan periode yang sama. | Sistem mencegah duplikasi anggaran. | [Isi hasil] | Belum Diuji |
| BUD-003 | Melihat daftar anggaran | Membuka halaman Budget. | Sistem menampilkan anggaran yang dimiliki pengguna. | [Isi hasil] | Belum Diuji |
| BUD-004 | Mengubah anggaran | Mengubah nominal atau threshold sesuai fungsi yang tersedia. | Perubahan anggaran berhasil disimpan. | [Isi hasil] | Belum Diuji |
| BUD-005 | Menghapus anggaran | Menghapus anggaran yang telah dibuat. | Anggaran terhapus tanpa menghapus riwayat transaksi. | [Isi hasil] | Belum Diuji |
| BUD-006 | Menghitung penggunaan anggaran | Menambahkan transaksi pengeluaran pada kategori dan periode anggaran. | Penggunaan anggaran bertambah sesuai transaksi. | [Isi hasil] | Belum Diuji |
| BUD-007 | Memunculkan peringatan threshold | Menambahkan transaksi hingga mencapai ambang batas yang ditentukan. | Sistem menghasilkan notifikasi peringatan anggaran. | [Isi hasil] | Belum Diuji |
| BUD-008 | Mengubah threshold | Mengubah nilai Warning Threshold pada anggaran. | Nilai threshold berhasil diperbarui. | [Isi hasil] | Belum Diuji |

## 4.8 Pengujian Laporan dan Ekspor Excel

| ID | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| REP-001 | Membuka laporan | Membuka halaman Reports. | Sistem menampilkan laporan keuangan yang tersedia. | [Isi hasil] | Belum Diuji |
| REP-002 | Mengekspor transaksi | Menekan tombol ekspor Excel. | Sistem menghasilkan file dengan format `.xlsx`. | [Isi hasil] | Belum Diuji |
| REP-003 | Memeriksa isi file ekspor | Membuka file hasil ekspor. | File memuat Tanggal, Waktu, Kategori, Nama Transaksi, Tipe, Nominal, dan Catatan. | [Isi hasil] | Belum Diuji |
| REP-004 | Mengekspor ketika belum ada transaksi | Melakukan ekspor pada akun tanpa riwayat transaksi. | Sistem menangani kondisi tanpa data tanpa menyebabkan kesalahan aplikasi. | [Isi hasil] | Belum Diuji |

## 4.9 Pengujian Profil dan Pengaturan Akun

| ID | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| PROF-001 | Melihat profil | Membuka halaman Profile. | Sistem menampilkan informasi profil pengguna. | [Isi hasil] | Belum Diuji |
| PROF-002 | Mengubah nama lengkap | Mengubah Full Name dan menyimpan perubahan. | Nama lengkap berhasil diperbarui. | [Isi hasil] | Belum Diuji |
| PROF-003 | Mengubah username | Mengubah username menggunakan nilai yang belum digunakan. | Username berhasil diperbarui. | [Isi hasil] | Belum Diuji |
| PROF-004 | Mengubah email | Mengubah email menggunakan alamat yang valid dan belum digunakan. | Email berhasil diperbarui. | [Isi hasil] | Belum Diuji |
| PROF-005 | Mengubah nomor telepon dan alamat | Memperbarui nomor telepon dan alamat. | Informasi berhasil diperbarui. | [Isi hasil] | Belum Diuji |
| PROF-006 | Mengubah password | Mengganti password melalui fitur pengaturan akun. | Password berhasil diperbarui dan dapat digunakan untuk login. | [Isi hasil] | Belum Diuji |

## 4.10 Pengujian Notifikasi

| ID | Skenario | Langkah Pengujian | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|
| NOT-001 | Menampilkan toast notification | Melakukan aktivitas yang menghasilkan notifikasi sementara, seperti menambahkan transaksi. | Toast notification muncul setelah aktivitas berhasil. | [Isi hasil] | Belum Diuji |
| NOT-002 | Menampilkan peringatan anggaran | Mencapai Warning Threshold pada anggaran. | Notifikasi peringatan tersimpan dan ditampilkan pada halaman Notifications. | [Isi hasil] | Belum Diuji |
| NOT-003 | Membuka notifikasi setelah berpindah halaman | Membuka halaman lain kemudian kembali ke Notifications. | Notifikasi yang tersimpan tetap dapat dilihat. | [Isi hasil] | Belum Diuji |
| NOT-004 | Menandai notifikasi sebagai dibaca | Menekan fungsi Mark as Read. | Status notifikasi berubah menjadi telah dibaca. | [Isi hasil] | Belum Diuji |
| NOT-005 | Menghapus notifikasi | Menekan fungsi Delete pada notifikasi. | Notifikasi terhapus dari daftar. | [Isi hasil] | Belum Diuji |

---

# 5. Rekapitulasi Hasil Pengujian

Bagian ini diisi setelah seluruh pengujian selesai dilakukan.

| Modul | Jumlah Kasus Uji | Berhasil | Gagal | Belum Diuji |
|---|---:|---:|---:|---:|
| Registrasi | 5 | - | - | 5 |
| Login dan Logout | 6 | - | - | 6 |
| Dashboard | 6 | - | - | 6 |
| Transaksi | 12 | - | - | 12 |
| Dompet | 8 | - | - | 8 |
| Kategori | 5 | - | - | 5 |
| Budget Management | 8 | - | - | 8 |
| Laporan dan Ekspor | 4 | - | - | 4 |
| Profil | 6 | - | - | 6 |
| Notifikasi | 5 | - | - | 5 |
| **Total** | **65** | **-** | **-** | **65** |

Catatan: Jumlah kasus uji dan rekapitulasi ini merupakan rancangan awal. Sesuaikan apabila ada skenario yang tidak relevan dengan implementasi aktual.

---

# 6. Kesimpulan Pengujian

Kesimpulan pengujian ditulis setelah seluruh kasus uji dilaksanakan dan hasil aktual dicatat.

Hal-hal yang perlu dievaluasi meliputi:

1. Kesesuaian fungsi aplikasi dengan kebutuhan yang ditetapkan.
2. Keberhasilan proses pengolahan data.
3. Kesesuaian perubahan saldo dengan aktivitas transaksi.
4. Ketepatan pengelolaan anggaran dan notifikasi.
5. Ketepatan hasil laporan dan ekspor data.
6. Kendala atau kesalahan yang ditemukan selama pengujian.

**Kesimpulan akhir:** [Diisi setelah pengujian selesai.]

---

# 7. Lampiran

## 7.1 Bukti Pengujian

Lampirkan screenshot untuk setiap pengujian yang telah dilakukan. Bukti dapat berupa:

- Tampilan halaman sebelum pengujian.
- Data yang dimasukkan saat pengujian.
- Pesan keberhasilan atau kegagalan.
- Hasil perubahan data.
- Tampilan hasil akhir setelah pengujian.

Format penamaan gambar yang disarankan:

`TC-[ID Pengujian].png`

Contoh:

- `TC-REG-001.png`
- `TC-AUTH-001.png`
- `TC-TRX-001.png`
- `TC-BUD-001.png`

## 7.2 Catatan Temuan dan Perbaikan

| No. | ID Pengujian | Temuan / Kesalahan | Perbaikan yang Dilakukan | Tanggal Perbaikan | Penguji |
|---|---|---|---|---|---|
| 1 | [ID] | [Isi temuan] | [Isi perbaikan] | [Tanggal] | [Nama] |

## 7.3 Identitas Pelaksanaan Pengujian

| Keterangan | Isi |
|---|---|
| Tanggal Mulai Pengujian | [Tanggal] |
| Tanggal Selesai Pengujian | [Tanggal] |
| Penguji | [Nama anggota] |
| Versi Aplikasi | [Versi aplikasi] |
| Versi Dokumen DUPL | 1.0 |

