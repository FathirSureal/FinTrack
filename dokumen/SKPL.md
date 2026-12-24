# Spesifikasi Kebutuhan Perangkat Lunak (SKPL)

## FinTrack: Personal Finance Management System

**Mata Kuliah:** Implementasi dan Pengujian Perangkat Lunak  
**Program Studi:** Informatika, Direktorat Kampus Surabaya, Universitas Telkom  
**Dosen Pengampu:** Daud Muhajir, S.Kom., M.Kom.  
**Versi Dokumen:** 1.2.1  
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
| 1.0 | 5 November 2026 | Pembuatan dokumen awal SKPL FinTrack. | Kelompok FinTrack |
| 1.1 | 21 Desember 2026 | Pembaruan kebutuhan data berdasarkan struktur database terbaru, meliputi entitas, atribut, dan relasi antartabel. | Kelompok FinTrack |
| 1.2 | 24 Desember 2026 | Pembaruan ruang lingkup, kebutuhan fungsional, batasan sistem, dan kebutuhan integrasi berdasarkan implementasi Budget Management, AI Budget Recommendation, serta E-Toll Card Shop | Kelompok FinTrack |
| 1.2.1 | 24 Desember 2026 | Penambahan referensi penulisan, Penjelasan antarmuka komunikasi untuk fitur tambahan | Kelompok FinTrack |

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

FinTrack merupakan aplikasi pengelolaan keuangan pribadi berbasis web yang memungkinkan pengguna mencatat pemasukan dan pengeluaran, mengelola beberapa dompet, membuat anggaran bulanan, serta memantau kondisi keuangan melalui dashboard dan visualisasi keuangan.

Selain fungsi pengelolaan keuangan, FinTrack menyediakan fitur AI Budget Recommendation untuk membantu pengguna memperoleh rekomendasi anggaran berdasarkan kondisi keuangannya. Aplikasi juga menyediakan E-Toll Card Shop yang memungkinkan pengguna melihat katalog dan melakukan pembelian kartu e-toll secara langsung melalui aplikasi.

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
12. AI Budget Recommendation.
13. E-Toll Card Shop, termasuk katalog produk, favorit, keranjang, checkout, dan pembayaran.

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
| AI | Artificial Intelligence atau kecerdasan buatan. |
| AI Budget Recommendation | Fitur yang menghasilkan rekomendasi anggaran berdasarkan kondisi keuangan pengguna. |
| E-Toll Card Shop | Fitur toko untuk melihat dan membeli produk kartu e-toll melalui FinTrack. |
| Midtrans | Layanan pihak ketiga yang digunakan untuk memproses pembayaran pesanan. |
| SKPL | Spesifikasi Kebutuhan Perangkat Lunak. |
| DPPL | Deskripsi Perancangan Perangkat Lunak. |

### 1.4 Referensi

[1] ISO/IEC/IEEE, *Systems and Software Engineering — Life Cycle Processes — Requirements Engineering*, ISO/IEC/IEEE 29148:2018, 2018.

[2] IEEE, *IEEE Recommended Practice for Software Requirements Specifications*, IEEE Std 830-1998, 1998.

[3] Kelompok FinTrack, "Dokumen Perancangan Perangkat Lunak (DPPL) FinTrack", 2026.

[4] Java Community Process, "JSR 340: Java Servlet 3.1 Specification." [Online]. Tersedia: https://jcp.org/en/jsr/detail?id=340

[5] Apache Software Foundation, "Apache Tomcat 8.5 Documentation." [Online]. Tersedia: https://tomcat.apache.org/tomcat-8.5-doc/

[6] Oracle, "MySQL 8.0 Reference Manual." [Online]. Tersedia: https://dev.mysql.com/doc/refman/8.0/en/

[7] Bootstrap Team, "Bootstrap Documentation." [Online]. Tersedia: https://getbootstrap.com/docs/

[8] Google, "Gemini API Documentation." [Online]. Tersedia: https://ai.google.dev/gemini-api/docs

## 2. Deskripsi Umum

### 2.1 Perspektif Produk

FinTrack merupakan aplikasi berbasis web yang dikembangkan menggunakan Java Servlet dan JavaServer Pages (JSP). Aplikasi menggunakan MySQL sebagai sistem manajemen basis data dan Apache Tomcat sebagai application server.

Pengguna mengakses aplikasi melalui browser. Pada tahap pengembangan, aplikasi dijalankan secara lokal dan belum di-deploy ke server online.

Selain menggunakan basis data untuk menyimpan informasi pengguna dan transaksi, FinTrack terintegrasi dengan layanan eksternal untuk mendukung fitur AI Budget Recommendation dan pembayaran pada E-Toll Card Shop.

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
- Menghasilkan rekomendasi anggaran menggunakan layanan AI.
- Memungkinkan pengguna menerapkan rekomendasi AI ke Budget Management.
- Menampilkan katalog produk kartu e-toll.
- Menyimpan produk favorit dan mengelola keranjang belanja.
- Memproses checkout dan pembayaran pesanan melalui Midtrans.
- Menampilkan status pesanan kartu e-toll.

### 2.3 Karakteristik Pengguna

FinTrack memiliki satu jenis pengguna, yaitu User.

| Aktor | Deskripsi |
|---|---|
| User | Pengguna yang memiliki akun dan dapat menggunakan fitur pengelolaan keuangan pribadi serta melakukan pembelian produk melalui FinTrack. |

Sistem belum menyediakan role Admin dengan halaman pengelolaan khusus. Pengelolaan produk dan data toko dilakukan melalui pengelolaan database atau backend oleh tim pengembang.

### 2.4 Batasan Sistem

1. Aplikasi dikembangkan menggunakan Java Servlet dan JSP.
2. Basis data menggunakan MySQL/MariaDB sesuai konfigurasi lingkungan pengembangan.
3. Pengguna harus memiliki akun untuk mengakses fitur utama aplikasi.
4. Satu akun dapat digunakan untuk login melalui beberapa perangkat atau browser secara bersamaan.
5. Aplikasi menggunakan Bahasa Inggris pada antarmukanya.
6. Nominal keuangan menggunakan mata uang Rupiah (IDR).
7. Periode anggaran yang tersedia adalah bulanan.
8. Pengguna tidak dapat menghapus akun sendiri.
9. Transaksi yang telah disimpan tidak dapat diedit; pengguna hanya dapat menambahkan atau menghapus transaksi.
10. Rekomendasi anggaran menggunakan layanan AI eksternal sehingga prosesnya bergantung pada ketersediaan layanan tersebut.
11. Pembayaran pada E-Toll Card Shop menggunakan integrasi Midtrans.
12. Pelacakan pengiriman pesanan ditampilkan melalui informasi nomor resi dan tautan atau situs jasa pengiriman, bukan melalui pelacakan langsung di dalam aplikasi.
13. Pembatalan pesanan hanya dapat dilakukan sebelum pembayaran dilakukan.
14. Sistem belum menyediakan halaman Admin khusus untuk mengelola toko.

### 2.5 Lingkungan Operasi

| Komponen | Teknologi |
|---|---|
| Sistem Operasi Pengembangan | Windows 11 |
| Bahasa Pemrograman Backend | Java |
| Target Kompilasi Java | Java 8 |
| JDK Runtime Pengembangan | OpenJDK 25.0.2 |
| Frontend | JSP, HTML, CSS, Bootstrap 5.3.0 |
| Backend | Java Servlet |
| Database | MySQL/MariaDB |
| Database Management Tool | HeidiSQL |
| Application Server | Apache Tomcat 8.5.96 |
| Build Tool | Maven |
| IDE | Apache NetBeans |
| Version Control | Git |
| Repository Hosting | GitHub |
| Browser Pengujian | Google Chrome |
| Integrasi AI | Google GenAI |
| Integrasi Pembayaran | Midtrans |

Catatan: Versi database yang digunakan perlu disesuaikan kembali dengan hasil pemeriksaan konfigurasi database aktual.

---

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
| FR-034 | Sistem memperbolehkan pengguna mengisi saldo awal sebesar Rp0 atau lebih. |
| FR-035 | Sistem memperbarui saldo dompet berdasarkan transaksi. |
| FR-036 | Sistem memungkinkan pengguna mengubah saldo dompet secara langsung. |
| FR-037 | Sistem memperbolehkan saldo dompet bernilai negatif. |

Penghapusan dompet dapat memengaruhi informasi dompet yang ditampilkan pada riwayat transaksi sebelumnya. Perilaku penghapusan dan relasi data mengikuti implementasi database yang digunakan.

### 3.5 Manajemen Kategori

| ID | Kebutuhan Fungsional |
|---|---|
| FR-038 | Sistem menyediakan kategori transaksi bawaan. |
| FR-039 | Sistem memungkinkan pengguna menambahkan kategori pribadi. |
| FR-040 | Sistem memungkinkan pengguna mengubah kategori pribadi. |
| FR-041 | Sistem memungkinkan pengguna menghapus kategori pribadi. |
| FR-042 | Sistem membatasi akses kategori pribadi hanya kepada pemiliknya. |
| FR-043 | Sistem memperbarui informasi kategori pada riwayat transaksi apabila kategori terkait dihapus sesuai mekanisme relasi database. |

### 3.6 Manajemen Budget

| ID | Kebutuhan Fungsional |
|---|---|
| FR-044 | Sistem menyediakan pembuatan budget berdasarkan kategori pengeluaran. |
| FR-045 | Sistem menggunakan periode anggaran bulanan. |
| FR-046 | Sistem mencegah pembuatan budget duplikat untuk kategori dan bulan yang sama. |
| FR-047 | Sistem menyediakan perubahan pengaturan warning threshold pada budget. |
| FR-048 | Sistem menyediakan fitur penghapusan budget. |
| FR-049 | Sistem menghitung penggunaan budget berdasarkan transaksi pengeluaran yang sesuai dengan kategori dan periode. |
| FR-050 | Sistem menyediakan pengaturan warning threshold. |
| FR-051 | Sistem menampilkan notifikasi ketika penggunaan budget mencapai warning threshold. |
| FR-052 | Sistem menampilkan satu notifikasi ketika threshold tercapai. |

Penghapusan budget tidak menghapus transaksi yang sebelumnya digunakan dalam perhitungan anggaran. Pengaturan nominal budget mengikuti mekanisme yang tersedia pada implementasi aplikasi.

### 3.7 Laporan dan Ekspor Data

| ID | Kebutuhan Fungsional |
|---|---|
| FR-053 | Sistem menyediakan ringkasan dan visualisasi keuangan melalui Dashboard. |
| FR-054 | Sistem menyediakan ekspor seluruh riwayat transaksi ke format XLSX. |
| FR-055 | Sistem mengunduh file hasil ekspor langsung ke perangkat pengguna. |

Kolom pada file ekspor meliputi Tanggal, Waktu, Kategori, Nama Transaksi, Tipe, Nominal, dan Catatan.

Visualisasi keuangan, termasuk Transaction Overview tahunan, ditampilkan pada Dashboard. Ekspor transaksi dilakukan melalui fitur ekspor dan tidak memerlukan halaman Reports tersendiri.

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

### 3.10 AI Budget Recommendation

| ID | Kebutuhan Fungsional |
|---|---|
| FR-064 | Sistem menyediakan fitur AI Budget Recommendation untuk menghasilkan rekomendasi anggaran pengguna. |
| FR-065 | Sistem menyediakan pemilihan kategori pengeluaran sebelum proses pembuatan rekomendasi. |
| FR-066 | Sistem mengirimkan konteks kondisi keuangan pengguna yang diperlukan ke layanan AI untuk menghasilkan rekomendasi. |
| FR-067 | Sistem menampilkan hasil rekomendasi anggaran berdasarkan kategori yang dipilih. |
| FR-068 | Sistem memungkinkan pengguna memilih rekomendasi yang ingin diterapkan. |
| FR-069 | Sistem memungkinkan pengguna menerapkan rekomendasi ke Budget Management. |
| FR-070 | Sistem mendukung penerapan rekomendasi untuk lebih dari satu kategori sesuai pilihan pengguna. |

Fitur AI Budget Recommendation menggunakan layanan Google GenAI sebagai layanan eksternal untuk membantu menghasilkan rekomendasi anggaran. Pengguna tetap memiliki kendali untuk memilih rekomendasi yang akan diterapkan ke dalam Budget Management.

### 3.11 E-Toll Card Shop

| ID | Kebutuhan Fungsional |
|---|---|
| FR-071 | Sistem menyediakan katalog produk kartu e-toll. |
| FR-072 | Sistem menampilkan informasi produk, termasuk nama, gambar, harga, dan deskripsi. |
| FR-073 | Sistem menyediakan produk kartu e-toll dari penerbit Mandiri e-money, BRIZZI, BCA Flazz, dan BNI TapCash. |
| FR-074 | Sistem menyediakan fitur menambahkan dan menghapus produk dari daftar favorit. |
| FR-075 | Sistem menyediakan fitur menambahkan produk ke keranjang belanja. |
| FR-076 | Sistem menampilkan daftar produk dan jumlah produk pada keranjang. |
| FR-077 | Sistem menyediakan fitur pembelian langsung melalui Buy Now. |
| FR-078 | Sistem menyediakan proses checkout untuk produk yang dipilih. |
| FR-079 | Sistem mewajibkan pengguna mengisi alamat pengiriman pada proses pemesanan. |
| FR-080 | Sistem menyediakan pemilihan produk dan jumlah produk sebelum pesanan dibuat. |
| FR-081 | Sistem mengintegrasikan proses pembayaran pesanan dengan Midtrans. |
| FR-082 | Sistem menyimpan informasi pesanan dan pembayaran. |
| FR-083 | Sistem menampilkan status pesanan kepada pengguna. |
| FR-084 | Sistem menyediakan status pesanan Menunggu Pembayaran, Diproses, Dikirim, dan Selesai. |
| FR-085 | Sistem menyediakan informasi nomor resi untuk pesanan yang dikirim. |
| FR-086 | Sistem menyediakan akses ke situs jasa pengiriman untuk membantu pengguna memeriksa pengiriman berdasarkan nomor resi. |
| FR-087 | Sistem memungkinkan pembatalan pesanan sebelum pembayaran dilakukan. |
| FR-088 | Sistem membedakan status pembayaran dengan status pemrosesan pesanan. |

Pembayaran dilakukan melalui layanan Midtrans. Informasi pengiriman ditampilkan melalui nomor resi dan akses ke situs jasa pengiriman. Sistem belum menyediakan pelacakan pengiriman secara langsung di dalam aplikasi.

---

## 4. Kebutuhan Antarmuka Eksternal

### 4.1 Antarmuka Pengguna

FinTrack menyediakan antarmuka berbasis web yang dapat diakses melalui browser. Antarmuka dikembangkan menggunakan JSP, HTML, CSS, dan Bootstrap 5.3.0.

Antarmuka menggunakan Bahasa Inggris dan menerapkan responsive design agar dapat menyesuaikan ukuran layar laptop, tablet, dan smartphone.

Antarmuka aplikasi mencakup halaman atau bagian untuk:
- Registrasi dan login.
- Dashboard.
- Transactions.
- Wallets.
- Categories.
- Budget Management.
- AI Budget Recommendation.
- Notifications.
- Profile dan pengaturan akun.
- E-Toll Card Shop.
- Favorites dan Shopping Cart.
- Checkout dan informasi pesanan.

### 4.2 Antarmuka Perangkat Keras

Aplikasi dijalankan melalui perangkat yang dapat mengakses browser dan menjalankan aplikasi web. Pada lingkungan pengembangan, aplikasi diakses melalui komputer atau laptop yang menjalankan Windows 11.

### 4.3 Antarmuka Perangkat Lunak

| Komponen | Keterangan |
|---|---|
| Browser | Google Chrome |
| Application Server | Apache Tomcat 8.5.96 |
| Database Management System | MySQL/MariaDB |
| Database Access | JDBC |
| Database Management Tool | HeidiSQL |
| Build Tool | Maven |
| AI Service | Google GenAI |
| Payment Gateway | Midtrans |

### 4.4 Antarmuka Komunikasi

Pada tahap pengembangan, aplikasi diakses secara lokal melalui browser dan berkomunikasi dengan application server serta database melalui lingkungan lokal.

Untuk mendukung fitur tambahan, aplikasi juga melakukan komunikasi dengan layanan eksternal:
| Komunikasi | Protokol | Keterangan |
|---|---|---|
| Browser dengan server Apache Tomcat | HTTP (port 8080) | Mengirim request dan menerima halaman web pada lingkungan lokal. |
| Aplikasi dengan database MySQL | JDBC melalui TCP/IP (port 3306) | Menyimpan dan mengambil data FinTrack. |
| Aplikasi dengan Gemini API | HTTPS | Mengirim ringkasan data kategori dan menerima rekomendasi budget. |
| Aplikasi dengan Midtrans Snap API (Sandbox) | HTTPS, JSON | Membuat dan membatalkan sesi pembayaran. |
| Aplikasi dengan Midtrans Core API (Sandbox) | HTTPS, JSON | Memeriksa dan membatalkan transaksi. |
| Browser dengan halaman pembayaran Midtrans Snap | HTTPS | Pengguna melakukan simulasi pembayaran melalui BCA VA, BNI VA, atau GoPay. |

Komunikasi dengan Gemini dan Midtrans memerlukan koneksi internet. Kunci akses disimpan pada environment variable `GEMINI_API_KEY` dan `MIDTRANS_SANDBOX_SERVER_KEY`.

Permintaan ke API Midtrans dikirim dari server menggunakan autentikasi HTTP Basic dengan Server Key. Batas waktu koneksi adalah 6 detik, batas waktu membaca respons 12 detik, dan sesi pembayaran berlaku selama 15 menit. Status pembayaran diverifikasi oleh server dan tidak diambil dari data yang dikirim browser.

Apabila aplikasi dipublikasikan ke server, komunikasi browser dan server disarankan menggunakan HTTPS.

---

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
| NFR-010 | Integrasi | Fitur AI Budget Recommendation membutuhkan koneksi ke layanan Google GenAI. |
| NFR-011 | Integrasi | Fitur pembayaran E-Toll Card Shop menggunakan layanan Midtrans. |
| NFR-012 | Availability | Proses pembuatan rekomendasi dan pembayaran bergantung pada ketersediaan layanan eksternal yang digunakan. |
| NFR-013 | Data Integrity | Sistem menyimpan informasi transaksi, pesanan, dan pembayaran sesuai relasi data yang diterapkan. |

---

## 6. Kebutuhan Data

Bagian ini menjelaskan data yang dibutuhkan oleh FinTrack untuk mendukung fungsi pengelolaan keuangan pribadi, rekomendasi anggaran, dan fitur toko kartu e-toll. Implementasi penyimpanan data menggunakan MySQL/MariaDB. Struktur tabel dan relasi teknis secara lengkap dijelaskan pada dokumen DPPL Bagian 5.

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

### 6.8 Data Laporan dan Analisis

Selain data utama, database FinTrack menyediakan tabel untuk mendukung penyimpanan ringkasan laporan dan analisis pengeluaran.

| Tabel | Atribut utama | Fungsi |
|---|---|---|
| `reports` | `report_id`, `user_id`, `account_id`, `report_type`, `start_date`, `end_date`, `total_income`, `total_expense`, `ending_balance`, `generated_at` | Menyimpan ringkasan laporan keuangan berdasarkan dompet dan periode. |
| `analysis` | `analysis_id`, `user_id`, `start_date`, `end_date`, `total_expense`, `largest_category_id`, `average_expense`, `generated_at` | Menyimpan hasil analisis pengeluaran pengguna. |
| `analysis_category_percentage` | `id`, `analysis_id`, `category_id`, `percentage`, `total_amount` | Menyimpan persentase dan nominal pengeluaran per kategori pada suatu analisis. |

Data transaksi dan analisis keuangan pengguna dapat digunakan sebagai konteks untuk mendukung proses pembuatan rekomendasi pada fitur AI Budget Recommendation. Hasil rekomendasi yang dipilih pengguna diterapkan melalui modul Budget Management.

### 6.9 Data Toko Kartu E-Toll

Database FinTrack menyediakan tabel untuk mendukung katalog produk, favorit, keranjang belanja, transaksi penjualan, dan pembayaran.

| Tabel | Atribut utama | Fungsi |
|---|---|---|
| `banks` | `bank_id`, `bank_name` | Menyimpan daftar bank atau penerbit kartu. |
| `products` | `product_id`, `product_name`, `unit`, `unit_price`, `min_stock`, `stock`, `bank_id` | Menyimpan katalog produk kartu e-toll. |
| `favorites` | `user_id`, `product_id`, `added_at` | Menyimpan produk favorit pengguna. |
| `carts` | `cart_id`, `user_id`, `created_at` | Menyimpan keranjang pengguna. |
| `cart_details` | `cart_id`, `product_id`, `quantity` | Menyimpan produk dan jumlah produk pada keranjang. |
| `sales` | `sale_id`, `sale_date`, `total`, `user_id` | Menyimpan transaksi penjualan. |
| `sale_details` | `sale_id`, `product_id`, `quantity`, `sale_price` | Menyimpan rincian produk dalam penjualan. |
| `shop_payments` | `order_id`, `user_id`, `active_user`, `account_id`, `cart_id`, `gross_amount`, `items_json`, `state`, `started_ms`, `snap_token`, `redirect_url`, `sale_id`, `created_at`, `updated_at` | Menyimpan informasi proses dan status pembayaran pesanan. |

Produk yang tersedia meliputi kartu Mandiri e-money, BRIZZI, BCA Flazz, dan BNI TapCash beserta pilihan desain atau edisi yang tersedia pada katalog.

Proses pembayaran pesanan terintegrasi dengan Midtrans. Informasi pembayaran disimpan pada tabel `shop_payments`, sedangkan data transaksi penjualan dan rincian produk disimpan pada tabel `sales` dan `sale_details`.

Pada implementasi SQL saat ini, tabel `shop_payments` hanya memiliki foreign key `user_id` yang mengacu pada `users.user_id`. Atribut `account_id`, `cart_id`, dan `sale_id` belum didefinisikan sebagai foreign key. Tabel `favorites`, `cart_details`, dan `sale_details` menggunakan primary key gabungan sesuai pasangan atribut yang tercantum pada struktur database.

---

## 7. Lampiran

### 7.1 Dokumentasi Pengujian

Pengujian aplikasi dilakukan secara manual dengan menggunakan skenario data valid dan tidak valid. Pengujian mencakup fungsi utama pengelolaan keuangan serta fitur AI Budget Recommendation dan E-Toll Card Shop.

| ID Test Case | Fitur | Skenario Pengujian | Data Masukan | Hasil yang Diharapkan | Hasil Aktual | Status |
|---|---|---|---|---|---|---|
| TC-001 | Login | TODO | TODO | TODO | TODO | TODO |
| TC-002 | Registrasi | TODO | TODO | TODO | TODO | TODO |
| TC-003 | Transaksi | TODO | TODO | TODO | TODO | TODO |
| TC-004 | Dompet | TODO | TODO | TODO | TODO | TODO |
| TC-005 | Budget | TODO | TODO | TODO | TODO | TODO |
| TC-006 | AI Budget Recommendation | TODO | TODO | TODO | TODO | TODO |
| TC-007 | E-Toll Card Shop | TODO | TODO | TODO | TODO | TODO |
| TC-008 | Pembayaran Midtrans | TODO | TODO | TODO | TODO | TODO |

Dokumentasi lengkap skenario, hasil aktual, dan status pengujian dicantumkan pada dokumen pengujian perangkat lunak (DUPL).

### 7.2 Integrasi Layanan Eksternal

#### AI Budget Recommendation

AI Budget Recommendation merupakan fitur yang telah diimplementasikan untuk membantu pengguna menentukan anggaran berdasarkan kondisi keuangan pribadi.

Alur penggunaan fitur:
1. Pengguna membuka fitur AI Budget Recommendation.
2. Pengguna memilih kategori pengeluaran yang ingin dibuatkan rekomendasi.
3. Sistem menyiapkan konteks kondisi keuangan pengguna yang diperlukan.
4. Sistem mengirimkan permintaan ke layanan Google GenAI.
5. Sistem menampilkan rekomendasi anggaran yang dihasilkan.
6. Pengguna memilih rekomendasi yang ingin digunakan.
7. Sistem menerapkan rekomendasi terpilih ke Budget Management.

Pengguna dapat memilih lebih dari satu kategori untuk memperoleh dan menerapkan beberapa rekomendasi anggaran. Rekomendasi tidak diterapkan secara otomatis tanpa pilihan pengguna.

**Status: Telah diimplementasikan.**

#### E-Toll Card Shop

E-Toll Card Shop merupakan fitur yang telah diimplementasikan untuk memungkinkan pengguna melakukan pembelian kartu e-toll melalui FinTrack.

Produk yang tersedia meliputi:
- Mandiri e-money.
- BRIZZI.
- BCA Flazz.
- BNI TapCash.

Fungsi yang tersedia:
1. Melihat katalog dan informasi produk.
2. Melihat pilihan desain atau edisi kartu yang tersedia.
3. Menambahkan dan menghapus produk dari daftar favorit.
4. Menambahkan produk ke keranjang belanja.
5. Melakukan pembelian langsung melalui Buy Now.
6. Memilih produk dan jumlah produk pada proses checkout.
7. Mengisi alamat pengiriman.
8. Melakukan pembayaran melalui Midtrans.
9. Melihat status pesanan.
10. Melihat nomor resi dan mengakses situs jasa pengiriman.

Status pesanan yang tersedia:
- Menunggu Pembayaran.
- Diproses.
- Dikirim.
- Selesai.

Status pembayaran dibedakan dari status pemrosesan pesanan. Pembatalan pesanan hanya dapat dilakukan sebelum pembayaran dilakukan. Pelacakan pengiriman dilakukan melalui nomor resi dan situs jasa pengiriman, bukan melalui pelacakan langsung di dalam aplikasi.

Sistem belum menyediakan halaman Admin khusus untuk pengelolaan produk dan pesanan. Pengelolaan data toko dilakukan melalui database atau backend oleh tim pengembang.

**Status: Telah diimplementasikan.**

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
10. Detail konfigurasi integrasi Google GenAI dan Midtrans tanpa mencantumkan API key atau kredensial rahasia.
11. Verifikasi relasi foreign key dan aturan penghapusan data pada database aktual.
12. Verifikasi versi database yang digunakan pada lingkungan implementasi.

