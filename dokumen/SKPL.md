# Spesifikasi Kebutuhan Perangkat Lunak (SKPL)

## FinTrack: Personal Finance Management System

**Mata Kuliah:** Implementasi dan Pengujian Perangkat Lunak  
**Program Studi:** Informatika, Direktorat Kampus Surabaya, Universitas Telkom  
**Dosen Pengampu:** Daud Muhajir, S.Kom., M.Kom.  
**Versi Dokumen:** 1.1  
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

## Riwayat Perubahan Dokumen

| Versi | Tanggal | Deskripsi Perubahan | Penulis |
|---|---|---|---|
| 1.0 |  5 November 2026 | Pembuatan dokumen awal SKPL FinTrack. | Kelompok FinTrack |
| 1.1 | 21 Desember 2026 | Pembaruan kebutuhan data berdasarkan struktur database terbaru, meliputi entitas, atribut, dan relasi antartabel. | Kelompok FinTrack |

---

# Daftar Isi

1. Pendahuluan
2. Deskripsi Umum
3. Kebutuhan Fungsional
4. Kebutuhan Antarmuka Eksternal
5. Kebutuhan Nonfungsional
6. Kebutuhan Data
7. Lampiran

---

## 1. Pendahuluan

### 1.1 Tujuan

Dokumen Spesifikasi Kebutuhan Perangkat Lunak (SKPL) ini disusun untuk menjelaskan kebutuhan perangkat lunak FinTrack, yaitu aplikasi Personal Finance Management System yang digunakan untuk membantu pengguna mengelola dan memantau kondisi keuangan pribadi.

Dokumen ini menjadi acuan dalam proses pengembangan, implementasi, dan pengujian aplikasi FinTrack. Kebutuhan yang dijelaskan mencakup kebutuhan fungsional, kebutuhan antarmuka eksternal, kebutuhan nonfungsional, dan kebutuhan data.

### 1.2 Ruang Lingkup

FinTrack merupakan aplikasi pengelolaan keuangan pribadi yang memungkinkan pengguna mencatat pemasukan dan pengeluaran, mengelola beberapa dompet, membuat anggaran bulanan, serta memantau kondisi keuangan melalui dashboard dan laporan.

Fitur utama FinTrack meliputi:
1. Registrasi, login, dan logout.
2. Dashboard keuangan.
3. Pengelolaan transaksi pemasukan dan pengeluaran.
4. Pengelolaan multiple wallets.
5. Pengelolaan kategori transaksi.
6. Riwayat transaksi.
7. Pengelolaan anggaran bulanan.
8. Laporan dan visualisasi keuangan.
9. Ekspor data transaksi ke Excel.
10. Pengelolaan profil dan pengaturan akun.
11. Notifikasi.

Fitur AI Budget Recommendation dan E-Toll Card Shop termasuk dalam rencana pengembangan, tetapi belum diimplementasikan pada versi aplikasi saat dokumen ini disusun.

### 1.3 Definisi dan Singkatan

| Istilah | Definisi |
|---|---|
| FinTrack | Aplikasi pengelolaan keuangan pribadi. |
| User | Pengguna aplikasi FinTrack. |
| Income | Transaksi pemasukan. |
| Expense | Transaksi pengeluaran. |
| Wallet | Dompet atau sumber dana pengguna. |
| Budget | Anggaran pengeluaran berdasarkan kategori dalam periode tertentu. |
| Dashboard | Halaman yang menampilkan ringkasan kondisi keuangan pengguna. |
| Transaction History | Halaman yang menampilkan riwayat transaksi. |
| Toast Notification | Notifikasi singkat yang muncul sementara pada antarmuka. |
| XLSX | Format berkas Microsoft Excel. |
| SKPL | Spesifikasi Kebutuhan Perangkat Lunak. |
| DPPL | Deskripsi Perancangan Perangkat Lunak. |

### 1.4 Referensi

TODO: Lengkapi referensi dokumen, standar, dan sumber yang digunakan dalam penyusunan SKPL.

## 2. Deskripsi Umum

### 2.1 Perspektif Produk

FinTrack merupakan aplikasi berbasis web yang dikembangkan menggunakan Java Servlet dan JavaServer Pages (JSP). Aplikasi menggunakan MySQL sebagai sistem manajemen basis data dan Apache Tomcat sebagai application server.

Pengguna mengakses aplikasi melalui browser. Pada tahap pengembangan, aplikasi dijalankan secara lokal dan belum di-deploy ke server online.

### 2.2 Fungsi Produk

Fungsi utama aplikasi FinTrack adalah:
- Mengelola akun pengguna.
- Mencatat pemasukan dan pengeluaran.
- Mengelola beberapa dompet beserta saldo masing-masing.
- Mengelola kategori transaksi.
- Mengatur anggaran pengeluaran bulanan.
- Menampilkan ringkasan dan visualisasi keuangan.
- Mencari dan mengurutkan riwayat transaksi.
- Mengekspor riwayat transaksi ke Excel.
- Menampilkan notifikasi peringatan anggaran.

### 2.3 Karakteristik Pengguna

FinTrack memiliki satu jenis pengguna, yaitu User.

| Aktor | Deskripsi |
|---|---|
| User | Pengguna yang memiliki akun dan dapat menggunakan fitur pengelolaan keuangan pribadi pada FinTrack. |

Sistem belum menyediakan role Admin dengan halaman pengelolaan khusus.

### 2.4 Batasan Sistem

1. Aplikasi dikembangkan menggunakan Java Servlet dan JSP.
2. Basis data menggunakan MySQL.
3. Pengguna harus memiliki akun untuk mengakses fitur utama aplikasi.
4. Satu akun dapat digunakan untuk login melalui beberapa perangkat atau browser secara bersamaan.
5. Aplikasi menggunakan Bahasa Inggris pada antarmukanya.
6. Nominal keuangan menggunakan mata uang Rupiah (IDR).
7. Periode anggaran yang tersedia adalah bulanan.
8. Pengguna tidak dapat menghapus akun sendiri.
9. Fitur AI Budget Recommendation dan E-Toll Card Shop belum diimplementasikan.

### 2.5 Lingkungan Operasi

| Komponen | Teknologi |
|---|---|
| Sistem Operasi Pengembangan | Windows 11 |
| Bahasa Pemrograman Backend | Java |
| Target Kompilasi Java | Java 8 |
| JDK Runtime Pengembangan | OpenJDK 25.0.2 |
| Frontend | JSP, HTML, CSS, Bootstrap 5.3.0 |
| Backend | Java Servlet |
| Database | MySQL 8.0.30 |
| Database Management Tool | HeidiSQL |
| Application Server | Apache Tomcat 8.5.96 |
| Build Tool | Maven |
| IDE | Apache NetBeans |
| Version Control | Git |
| Repository Hosting | GitHub |
| Browser Pengujian | Google Chrome |

## 3. Kebutuhan Fungsional

### 3.1 Manajemen Akun

| ID | Kebutuhan Fungsional |
|---|---|
| FR-001 | Sistem menyediakan fitur registrasi akun pengguna. |
| FR-002 | Sistem menyediakan fitur login menggunakan email atau username dan password. |
| FR-003 | Sistem menyediakan fitur logout. |
| FR-004 | Sistem memvalidasi keunikan username dan email saat registrasi. |
| FR-005 | Sistem memvalidasi kesesuaian password dan confirm password. |
| FR-006 | Sistem melakukan hashing password menggunakan BCrypt sebelum disimpan ke database. |
| FR-007 | Sistem memverifikasi password menggunakan BCrypt saat login. |
| FR-008 | Sistem mempertahankan status login menggunakan session. |
| FR-009 | Sistem membatasi akses halaman yang memerlukan autentikasi bagi pengguna yang belum login. |

### 3.2 Dashboard

| ID | Kebutuhan Fungsional |
|---|---|
| FR-010 | Sistem menampilkan total saldo pengguna. |
| FR-011 | Sistem menampilkan total pemasukan. |
| FR-012 | Sistem menampilkan total pengeluaran. |
| FR-013 | Sistem menampilkan Spending Overview dalam bentuk grafik. |
| FR-014 | Sistem menampilkan Recent Activity. |
| FR-015 | Sistem menampilkan kategori dengan pengeluaran tertinggi. |
| FR-016 | Sistem menampilkan rata-rata pengeluaran. |
| FR-017 | Sistem menampilkan Category Breakdown. |
| FR-018 | Sistem menampilkan Transaction Overview dalam bentuk grafik tahunan. |
| FR-019 | Sistem menampilkan ringkasan bernilai nol apabila pengguna belum memiliki transaksi. |

### 3.3 Manajemen Transaksi

| ID | Kebutuhan Fungsional |
|---|---|
| FR-020 | Sistem menyediakan pencatatan transaksi pemasukan. |
| FR-021 | Sistem menyediakan pencatatan transaksi pengeluaran. |
| FR-022 | Sistem menyediakan daftar riwayat transaksi. |
| FR-023 | Sistem menyediakan fitur penghapusan transaksi. |
| FR-024 | Sistem memperbarui saldo dompet secara otomatis berdasarkan transaksi yang ditambahkan. |
| FR-025 | Sistem menyesuaikan saldo dompet ketika transaksi dihapus. |
| FR-026 | Sistem menyediakan pencarian transaksi berdasarkan Transaction Name. |
| FR-027 | Sistem menyediakan pengurutan transaksi berdasarkan Newest, Oldest, Highest, dan Lowest. |
| FR-028 | Sistem menyediakan pemilihan jenis transaksi Income dan Expense. |

Transaksi yang telah disimpan tidak dapat diedit. Pengguna hanya dapat menambahkan dan menghapus transaksi.

### 3.4 Manajemen Dompet

| ID | Kebutuhan Fungsional |
|---|---|
| FR-029 | Sistem menyediakan fitur penambahan dompet. |
| FR-030 | Sistem menyediakan fitur melihat daftar dompet. |
| FR-031 | Sistem menyediakan fitur perubahan data dompet. |
| FR-032 | Sistem menyediakan fitur penghapusan dompet. |
| FR-033 | Sistem menyediakan jenis dompet E-Wallet/Digital dan Physical Card/Cash. |
| FR-034 | Sistem mewajibkan pengguna mengisi saldo awal lebih dari Rp0. |
| FR-035 | Sistem memperbarui saldo dompet berdasarkan transaksi. |
| FR-036 | Sistem memungkinkan pengguna mengubah saldo dompet secara langsung. |
| FR-037 | Sistem memperbolehkan saldo dompet bernilai negatif. |

Penghapusan dompet juga menghapus riwayat transaksi yang berkaitan dengan dompet tersebut.

### 3.5 Manajemen Kategori

| ID | Kebutuhan Fungsional |
|---|---|
| FR-038 | Sistem menyediakan kategori transaksi bawaan. |
| FR-039 | Sistem memungkinkan pengguna menambahkan kategori pribadi. |
| FR-040 | Sistem memungkinkan pengguna mengubah kategori pribadi. |
| FR-041 | Sistem memungkinkan pengguna menghapus kategori pribadi. |
| FR-042 | Sistem membatasi akses kategori pribadi hanya kepada pemiliknya. |
| FR-043 | Sistem tetap menampilkan nama kategori yang telah dihapus pada riwayat transaksi terkait. |

### 3.6 Manajemen Budget

| ID | Kebutuhan Fungsional |
|---|---|
| FR-044 | Sistem menyediakan pembuatan budget berdasarkan kategori pengeluaran. |
| FR-045 | Sistem menggunakan periode anggaran bulanan. |
| FR-046 | Sistem mencegah pembuatan budget duplikat untuk kategori dan bulan yang sama. |
| FR-047 | Sistem menyediakan fitur perubahan nominal budget. |
| FR-048 | Sistem menyediakan fitur penghapusan budget. |
| FR-049 | Sistem menghitung penggunaan budget berdasarkan transaksi pengeluaran yang sesuai dengan kategori dan periode. |
| FR-050 | Sistem menyediakan pengaturan warning threshold. |
| FR-051 | Sistem menampilkan notifikasi ketika penggunaan budget mencapai warning threshold. |
| FR-052 | Sistem menampilkan satu notifikasi ketika threshold tercapai. |

Penghapusan budget tidak menghapus transaksi yang sebelumnya digunakan dalam perhitungan anggaran.

### 3.7 Laporan dan Ekspor Data

| ID | Kebutuhan Fungsional |
|---|---|
| FR-053 | Sistem menyediakan laporan dan visualisasi keuangan. |
| FR-054 | Sistem menyediakan ekspor seluruh riwayat transaksi ke format XLSX. |
| FR-055 | Sistem mengunduh file hasil ekspor langsung ke perangkat pengguna. |

Kolom pada file ekspor meliputi Tanggal, Waktu, Kategori, Nama Transaksi, Tipe, Nominal, dan Catatan.

### 3.8 Profil dan Pengaturan Akun

| ID | Kebutuhan Fungsional |
|---|---|
| FR-056 | Sistem menampilkan informasi profil pengguna. |
| FR-057 | Sistem memungkinkan pengguna mengubah informasi profil. |
| FR-058 | Sistem memungkinkan pengguna mengubah password. |
| FR-059 | Sistem tidak menyediakan fitur penghapusan akun oleh pengguna. |

### 3.9 Notifikasi

| ID | Kebutuhan Fungsional |
|---|---|
| FR-060 | Sistem menampilkan toast notification setelah aktivitas tertentu. |
| FR-061 | Sistem menyediakan halaman khusus untuk notifikasi Budget Warning Threshold. |
| FR-062 | Sistem memungkinkan pengguna menandai notifikasi sebagai sudah dibaca. |
| FR-063 | Sistem memungkinkan pengguna menghapus notifikasi. |

## 4. Kebutuhan Antarmuka Eksternal

### 4.1 Antarmuka Pengguna

FinTrack menyediakan antarmuka berbasis web yang dapat diakses melalui browser. Antarmuka dikembangkan menggunakan JSP, HTML, CSS, dan Bootstrap 5.3.0.

Antarmuka menggunakan Bahasa Inggris dan menerapkan responsive design agar dapat menyesuaikan ukuran layar laptop, tablet, dan smartphone.

### 4.2 Antarmuka Perangkat Keras

Aplikasi dijalankan melalui perangkat yang dapat mengakses browser dan menjalankan aplikasi web. Pada lingkungan pengembangan, aplikasi diakses melalui komputer atau laptop yang menjalankan Windows 11.

### 4.3 Antarmuka Perangkat Lunak

| Komponen | Keterangan |
|---|---|
| Browser | Google Chrome |
| Application Server | Apache Tomcat 8.5.96 |
| Database Management System | MySQL 8.0.30 |
| Database Access | JDBC |
| Database Management Tool | HeidiSQL |
| Build Tool | Maven |

### 4.4 Antarmuka Komunikasi

Pada tahap pengembangan, aplikasi diakses secara lokal melalui browser dan berkomunikasi dengan application server serta database melalui lingkungan lokal.

TODO: Lengkapi alamat dan konfigurasi koneksi aplikasi jika diperlukan.

## 5. Kebutuhan Nonfungsional

| ID | Kategori | Kebutuhan |
|---|---|---|
| NFR-001 | Keamanan | Password pengguna disimpan dalam bentuk hash menggunakan BCrypt. |
| NFR-002 | Keamanan | Sistem melakukan validasi input pada sisi server. |
| NFR-003 | Keamanan | Sistem menggunakan session untuk mempertahankan status autentikasi pengguna. |
| NFR-004 | Keamanan | Sistem membatasi akses halaman tertentu kepada pengguna yang telah login. |
| NFR-005 | Keamanan | Query database menggunakan PreparedStatement. |
| NFR-006 | Usability | Antarmuka menggunakan Bahasa Inggris. |
| NFR-007 | Usability | Antarmuka menerapkan responsive design. |
| NFR-008 | Compatibility | Aplikasi dapat diakses melalui browser Google Chrome. |
| NFR-009 | Maintainability | Pengembangan menggunakan Maven dan version control Git. |

## 6. Kebutuhan Data

Bagian ini menjelaskan data yang dibutuhkan oleh FinTrack untuk mendukung fungsi pengelolaan keuangan pribadi dan fitur toko kartu e-toll. Implementasi penyimpanan data menggunakan MySQL. Struktur tabel dan relasi teknis secara lengkap dijelaskan pada dokumen DPPL Bagian 5.

### 6.1 Data Pengguna

Data pengguna disimpan pada tabel `users` dan digunakan untuk mengidentifikasi akun yang terdaftar serta proses autentikasi.

| Atribut | Tipe Data | Keterangan |
|---|---|---|
| `user_id` | INT | Primary key dan identitas unik pengguna. |
| `username` | VARCHAR(100) | Nama pengguna. |
| `email` | VARCHAR(30) | Alamat email; memiliki UNIQUE constraint. |
| `password` | VARCHAR(255) | Hash password pengguna. |

### 6.2 Data Profil

Data profil disimpan pada tabel `profiles` dan terhubung dengan akun pengguna melalui `user_id`.

| Atribut | Tipe Data | Keterangan |
|---|---|---|
| `profile_id` | INT | Primary key profil. |
| `user_id` | INT | Foreign key ke `users.user_id`; UNIQUE sehingga satu pengguna memiliki maksimal satu profil. |
| `full_name` | VARCHAR(50) | Nama lengkap pengguna. |
| `phone_number` | VARCHAR(30) | Nomor telepon pengguna. |
| `address` | VARCHAR(30) | Alamat pengguna. |

### 6.3 Data Dompet

Data dompet disimpan pada tabel `account_wallets`. Informasi jenis dompet disimpan secara terpisah pada tabel `physical_wallet` atau `ewallet`.

**Tabel `account_wallets`**

| Atribut | Tipe Data | Keterangan |
|---|---|---|
| `account_id` | INT | Primary key dompet. |
| `user_id` | INT | Foreign key ke `users.user_id`. |
| `account_name` | VARCHAR(100) | Nama dompet. |
| `balance` | DECIMAL(18,2) | Saldo dompet, default 0.00. |

**Tabel `physical_wallet`**

| Atribut | Tipe Data | Keterangan |
|---|---|---|
| `account_id` | INT | Primary key sekaligus foreign key ke `account_wallets.account_id`. |
| `account_number` | VARCHAR(20) | Nomor rekening atau akun; dapat bernilai NULL. |
| `provider_name` | VARCHAR(50) | Penyedia dompet; default `Cash`. |

**Tabel `ewallet`**

| Atribut | Tipe Data | Keterangan |
|---|---|---|
| `account_id` | INT | Primary key sekaligus foreign key ke `account_wallets.account_id`. |
| `provider_name` | VARCHAR(50) | Nama penyedia e-wallet. |
| `account_number` | VARCHAR(20) | Nomor akun; dapat bernilai NULL. |

### 6.4 Data Transaksi

Data transaksi disimpan pada tabel `transactions` untuk mencatat pemasukan dan pengeluaran pengguna.

| Atribut | Tipe Data | Keterangan |
|---|---|---|
| `transaction_id` | INT | Primary key transaksi. |
| `user_id` | INT | Foreign key ke `users.user_id`. |
| `account_id` | INT | Foreign key ke `account_wallets.account_id`. |
| `category_id` | INT | Foreign key ke `categories.category_id`. |
| `transaction_name` | VARCHAR(100) | Nama transaksi; dapat NULL. |
| `amount` | DECIMAL(18,2) | Nominal transaksi. |
| `transaction_type` | ENUM('income','expense') | Jenis transaksi. |
| `transaction_date` | DATETIME | Tanggal dan waktu transaksi; default waktu saat ini. |
| `note` | VARCHAR(50) | Catatan transaksi; dapat NULL. |

### 6.5 Data Kategori

Data kategori disimpan pada tabel `categories`. Kategori digunakan untuk mengelompokkan transaksi pemasukan dan pengeluaran.

| Atribut | Tipe Data | Keterangan |
|---|---|---|
| `category_id` | INT | Primary key kategori. |
| `name` | VARCHAR(50) | Nama kategori. |
| `type` | ENUM('income','expense') | Jenis kategori. |

Kombinasi `name` dan `type` memiliki UNIQUE constraint sehingga kombinasi nama dan jenis kategori tidak dapat diduplikasi.

### 6.6 Data Budget

Data anggaran disimpan pada tabel `budgets` dan digunakan untuk menentukan batas pengeluaran dalam periode tertentu.

| Atribut | Tipe Data | Keterangan |
|---|---|---|
| `budget_id` | INT | Primary key anggaran. |
| `user_id` | INT | Foreign key ke `users.user_id`. |
| `category_id` | INT | Foreign key ke `categories.category_id`; dapat NULL. |
| `category_budget` | DECIMAL(18,2) | Nominal anggaran; dapat NULL. |
| `threshold` | DECIMAL(5,2) | Persentase ambang batas peringatan. |
| `start_date` | DATE | Tanggal awal periode anggaran. |
| `end_date` | DATE | Tanggal akhir periode anggaran. |

Kombinasi `user_id` dan `category_id` memiliki UNIQUE constraint pada database. Constraint tersebut tidak mencakup `start_date` atau `end_date`, sehingga database tidak secara langsung menjamin satu anggaran per kategori untuk setiap bulan yang berbeda. Kolom `category_id` dapat menjadi NULL apabila kategori yang terkait dihapus karena aturan foreign key menggunakan `ON DELETE SET NULL`.

### 6.7 Data Notifikasi

Data notifikasi disimpan pada tabel `notifications` untuk mencatat pemberitahuan yang berkaitan dengan anggaran pengguna.

| Atribut | Tipe Data | Keterangan |
|---|---|---|
| `notification_id` | INT | Primary key notifikasi. |
| `user_id` | INT | Foreign key ke `users.user_id`. |
| `budget_id` | INT | Foreign key ke `budgets.budget_id`. |
| `message` | VARCHAR(50) | Isi pesan notifikasi. |
| `notification_date` | DATETIME | Waktu notifikasi dibuat. |
| `is_read` | TINYINT(1) | Status baca; default 0. |

### 6.8 Data Pendukung Fitur Pengembangan

Selain data utama di atas, database FinTrack juga menyediakan tabel untuk menyimpan laporan, analisis pengeluaran, katalog produk, keranjang, transaksi penjualan, dan pembayaran.

**Tabel laporan dan analisis**

| Tabel | Atribut utama | Fungsi |
|---|---|---|
| `reports` | `report_id`, `user_id`, `account_id`, `report_type`, `start_date`, `end_date`, `total_income`, `total_expense`, `ending_balance`, `generated_at` | Menyimpan ringkasan laporan keuangan berdasarkan dompet dan periode. |
| `analysis` | `analysis_id`, `user_id`, `start_date`, `end_date`, `total_expense`, `largest_category_id`, `average_expense`, `generated_at` | Menyimpan hasil analisis pengeluaran pengguna. |
| `analysis_category_percentage` | `id`, `analysis_id`, `category_id`, `percentage`, `total_amount` | Menyimpan persentase dan nominal pengeluaran per kategori pada suatu analisis. |

**Tabel toko kartu e-toll**

| Tabel | Atribut utama | Fungsi |
|---|---|---|
| `banks` | `bank_id`, `bank_name` | Menyimpan daftar bank atau penerbit kartu. |
| `products` | `product_id`, `product_name`, `unit`, `unit_price`, `min_stock`, `stock`, `bank_id` | Menyimpan katalog produk kartu e-toll. |
| `favorites` | `user_id`, `product_id`, `added_at` | Menyimpan produk favorit pengguna. |
| `carts` | `cart_id`, `user_id`, `created_at` | Menyimpan keranjang pengguna. |
| `cart_details` | `cart_id`, `product_id`, `quantity` | Menyimpan produk dan jumlah pada keranjang. |
| `sales` | `sale_id`, `sale_date`, `total`, `user_id` | Menyimpan transaksi penjualan. |
| `sale_details` | `sale_id`, `product_id`, `quantity`, `sale_price` | Menyimpan rincian produk dalam penjualan. |
| `shop_payments` | `order_id`, `user_id`, `active_user`, `account_id`, `cart_id`, `gross_amount`, `items_json`, `state`, `started_ms`, `snap_token`, `redirect_url`, `sale_id`, `created_at`, `updated_at` | Menyimpan informasi proses dan status pembayaran pesanan. |

Pada implementasi SQL saat ini, tabel `shop_payments` hanya memiliki foreign key `user_id` yang mengacu pada `users.user_id`. Atribut `account_id`, `cart_id`, dan `sale_id` belum didefinisikan sebagai foreign key. Tabel `favorites`, `cart_details`, dan `sale_details` menggunakan primary key gabungan sesuai pasangan atribut yang tercantum pada struktur database.

## 7. Lampiran

### 7.1 Dokumentasi Pengujian

Pengujian aplikasi dilakukan secara manual dengan menggunakan skenario data valid dan tidak valid.

| ID Test Case | Fitur | Skenario Pengujian | Data Masukan | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|---|
| TC-001 | Login | TODO | TODO | TODO | TODO | TODO |
| TC-002 | Registrasi | TODO | TODO | TODO | TODO | TODO |
| TC-003 | Transaksi | TODO | TODO | TODO | TODO | TODO |
| TC-004 | Dompet | TODO | TODO | TODO | TODO | TODO |
| TC-005 | Budget | TODO | TODO | TODO | TODO | TODO |

### 7.2 Fitur yang Belum Diimplementasikan

#### AI Budget Recommendation

Fitur ini direncanakan untuk menghasilkan rekomendasi anggaran berdasarkan kondisi keuangan pengguna, termasuk pemasukan, pengeluaran, dan kebiasaan transaksi.

Rencana fungsi:
- Analisis kebiasaan pengeluaran.
- Rekomendasi nominal budget berdasarkan kategori.
- Saran penghematan berdasarkan kondisi keuangan.
- Penyesuaian rekomendasi berdasarkan perubahan kondisi keuangan.
- Penerapan rekomendasi terpilih ke dalam Budget Management.

Status: Belum diimplementasikan.

#### E-Toll Card Shop

Fitur ini direncanakan sebagai layanan pembelian kartu e-toll di dalam FinTrack.

Rencana fungsi:
- Katalog kartu Mandiri e-money, BRIZZI, BCA Flazz, dan BNI TapCash.
- Pilihan desain kartu.
- Favorite dan wishlist.
- Shopping cart.
- Checkout dan pembayaran melalui Midtrans.
- Pengiriman pesanan menggunakan jasa kurir.
- Pelacakan status pesanan dan nomor resi.

Status: Belum diimplementasikan.

### 7.3 Catatan Kelengkapan Dokumen

Bagian berikut masih perlu dilengkapi atau diverifikasi:

1. Referensi dokumen dan standar.
2. Aturan detail validasi password.
3. Durasi session timeout.
4. Detail kebutuhan performa dan kompatibilitas.
5. Diagram use case.
6. Struktur tabel database terbaru.
7. ERD terbaru.
8. Diagram arsitektur final.
9. Skenario dan hasil pengujian yang belum terdokumentasi.
