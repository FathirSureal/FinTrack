# Deskripsi Perancangan Perangkat Lunak (DPPL)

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

## Riwayat Perubahan Dokumen

| Versi | Tanggal | Deskripsi Perubahan | Penulis |
|---|---|---|---|
| 1.0 | 6 November 2026 | Pembuatan dokumen awal DPPL FinTrack. | Kelompok FinTrack |
| 1.1 | - | Belum ada revisi. | - |

---

# Daftar Isi

1. Pendahuluan
2. Perancangan Arsitektur Perangkat Lunak
3. Perancangan Modul
4. Perancangan Antarmuka
5. Perancangan Data
6. Perancangan Keamanan
7. Lingkungan Implementasi dan Pengujian
8. Fitur yang Direncanakan
9. Lampiran

---

# 1. Pendahuluan

## 1.1 Tujuan

Dokumen Deskripsi Perancangan Perangkat Lunak (DPPL) ini menjelaskan rancangan teknis sistem FinTrack berdasarkan kebutuhan yang telah dijelaskan dalam dokumen SKPL. Dokumen ini mencakup rancangan arsitektur, modul, antarmuka, pengelolaan data, keamanan, serta lingkungan implementasi dan pengujian.

DPPL digunakan sebagai acuan dalam proses implementasi dan pengujian agar pengembangan sistem sesuai dengan kebutuhan yang telah ditentukan.

## 1.2 Ruang Lingkup

FinTrack merupakan aplikasi pengelolaan keuangan pribadi yang membantu pengguna mencatat pemasukan dan pengeluaran, mengelola beberapa dompet, mengatur anggaran berdasarkan kategori pengeluaran, serta memantau kondisi keuangan melalui dashboard dan laporan.

Fitur yang telah diimplementasikan meliputi autentikasi pengguna, dashboard, pengelolaan transaksi, dompet, kategori, anggaran, laporan, profil, dan notifikasi peringatan anggaran.

Fitur AI Budget Recommendation dan E-Toll Card Shop termasuk dalam rancangan pengembangan, tetapi belum diimplementasikan pada versi sistem yang didokumentasikan.

## 1.3 Definisi dan Singkatan

| Istilah | Keterangan |
|---|---|
| DPPL | Deskripsi Perancangan Perangkat Lunak |
| SKPL | Spesifikasi Kebutuhan Perangkat Lunak |
| UI | User Interface |
| JSP | JavaServer Pages |
| Servlet | Komponen Java untuk menangani permintaan HTTP |
| DAO | Data Access Object |
| JDBC | Java Database Connectivity |
| CRUD | Create, Read, Update, Delete |
| BCrypt | Algoritma hashing untuk menyimpan password |
| DBMS | Database Management System |

# 2. Perancangan Arsitektur Perangkat Lunak

## 2.1 Gambaran Arsitektur

FinTrack menggunakan arsitektur aplikasi web dengan pemisahan antara antarmuka pengguna, pemrosesan aplikasi, dan penyimpanan data. Pengguna berinteraksi dengan aplikasi melalui browser. Permintaan diproses oleh komponen Java Servlet dan JSP, sedangkan akses ke database dilakukan menggunakan JDBC melalui pola DAO.

Secara umum, alur arsitektur sistem adalah sebagai berikut:

```mermaid
flowchart TD
    A[Pengguna] --> B[Web Browser]
    B --> C[Apache Tomcat]
    C --> D[JSP dan HTML/CSS/Bootstrap]
    D --> E[Java Servlet]
    E --> F[DAO]
    F --> G[JDBC]
    G --> H[(MySQL Database)]
    H --> G
    G --> F
    F --> E
    E --> D
    D --> B
```

## 2.2 Komponen Arsitektur

| Komponen | Teknologi | Tanggung Jawab |
|---|---|---|
| Client | Google Chrome | Menampilkan aplikasi dan menerima interaksi pengguna |
| Presentation Layer | JSP, HTML, CSS, Bootstrap | Menampilkan halaman dan komponen antarmuka |
| Application Layer | Java Servlet | Memproses permintaan dan menjalankan logika aplikasi |
| Data Access Layer | DAO dan JDBC | Mengelola komunikasi antara aplikasi dan database |
| Database Layer | MySQL | Menyimpan data pengguna dan aktivitas keuangan |
| Web Server | Apache Tomcat | Menjalankan aplikasi web Java |

## 2.3 Alur Komunikasi Sistem

1. Pengguna mengakses halaman FinTrack melalui browser.
2. Browser mengirimkan permintaan HTTP kepada Apache Tomcat.
3. Servlet menerima permintaan dan menjalankan proses sesuai kebutuhan.
4. Apabila membutuhkan data, Servlet berinteraksi dengan kelas DAO.
5. DAO menjalankan perintah SQL melalui JDBC.
6. MySQL memproses permintaan dan mengembalikan hasilnya.
7. Hasil pemrosesan diteruskan kepada halaman JSP untuk ditampilkan kepada pengguna.

# 3. Perancangan Modul

## 3.1 Modul Autentikasi

Modul autentikasi bertanggung jawab dalam proses registrasi, login, dan logout pengguna.

**Fungsi utama:**
- Mendaftarkan akun pengguna.
- Memvalidasi data registrasi.
- Melakukan login menggunakan email atau username dan password.
- Membuat session setelah login berhasil.
- Mengakhiri session ketika pengguna melakukan logout.
- Membatasi akses halaman tertentu bagi pengguna yang belum login.

**Perancangan keamanan password:**

Password tidak disimpan dalam bentuk teks biasa. Sistem menggunakan BCrypt untuk menghasilkan hash password dengan cost factor 12.

```java
String hashedPassword = BCrypt.hashpw(
    user.getPassword(),
    BCrypt.gensalt(12)
);
```

Pada proses login, password yang dimasukkan pengguna diverifikasi menggunakan `BCrypt.checkpw()` terhadap hash yang tersimpan di database.

## 3.2 Modul Dashboard

Modul dashboard menampilkan ringkasan kondisi keuangan pengguna.

Informasi yang ditampilkan meliputi:
- Total Balance.
- Total Earnings.
- Total Spending.
- Spending Overview.
- Recent Activity.
- Highest Spending Category.
- Average Expenses.
- Category Breakdown.
- Transaction Overview tahunan.

Data dashboard diperoleh dari transaksi dan dompet yang dimiliki pengguna. Dashboard bulanan menampilkan data berdasarkan bulan berjalan secara otomatis.

## 3.3 Modul Transaksi

Modul transaksi digunakan untuk mencatat dan mengelola pemasukan serta pengeluaran pengguna.

**Data transaksi:**

| Atribut | Keterangan |
|---|---|
| Transaction Name | Nama transaksi |
| Amount | Nominal transaksi |
| Transaction Date | Tanggal transaksi |
| Category | Kategori transaksi |
| Wallet | Dompet yang digunakan |
| Type | Income atau Expense |
| Description | Deskripsi atau catatan |

**Operasi modul:**
- Menambahkan transaksi.
- Menampilkan riwayat transaksi.
- Menghapus transaksi.
- Mencari transaksi berdasarkan nama.
- Menyaring transaksi berdasarkan jenis Income atau Expense.
- Mengurutkan transaksi berdasarkan nama, waktu terbaru, waktu terlama, nominal tertinggi, dan nominal terendah.

Transaksi yang ditambahkan atau dihapus akan memengaruhi saldo dompet secara otomatis. Sistem tidak menyediakan fungsi untuk mengubah transaksi yang sudah tersimpan.

## 3.4 Modul Dompet

Modul dompet digunakan untuk mengelola beberapa sumber penyimpanan uang milik pengguna.

**Jenis dompet:**
- E-Wallet / Digital.
- Physical Card / Cash.

**Atribut dompet:**

| Atribut | Keterangan |
|---|---|
| Wallet Name | Nama dompet |
| Account Number / Phone Number | Nomor rekening atau nomor telepon |
| Wallet Type | Jenis dompet |
| Provider Name | Nama penyedia |
| Initial Balance | Saldo awal |

**Operasi modul:**
- Menambahkan dompet.
- Melihat daftar dompet.
- Mengubah informasi dompet.
- Menghapus dompet.
- Mengubah saldo dompet secara langsung.

Saldo dompet diperbarui berdasarkan transaksi yang dilakukan. Pengguna juga dapat mengubah saldo secara manual tanpa membuat transaksi baru. Penghapusan dompet turut menghapus riwayat transaksi yang terkait dengan dompet tersebut.

## 3.5 Modul Kategori

Modul kategori digunakan untuk mengelompokkan transaksi berdasarkan jenis pemasukan dan pengeluaran.

Kategori terdiri atas kategori bawaan sistem dan kategori yang dibuat oleh pengguna.

**Operasi modul:**
- Menampilkan kategori.
- Menambahkan kategori pribadi.
- Mengubah kategori pribadi.
- Menghapus kategori pribadi.

Kategori pribadi hanya dapat dilihat dan dikelola oleh pemiliknya. Apabila kategori dihapus, nama kategori tersebut tetap ditampilkan pada riwayat transaksi yang sebelumnya menggunakan kategori tersebut.

## 3.6 Modul Budget Management

Modul Budget Management digunakan untuk mengatur batas anggaran pengeluaran berdasarkan kategori dan periode bulanan.

**Operasi modul:**
- Membuat anggaran.
- Menampilkan anggaran.
- Mengubah anggaran.
- Menghapus anggaran.
- Mengatur Warning Threshold.
- Menampilkan peringatan ketika penggunaan anggaran mencapai ambang batas.

Satu kategori pengeluaran hanya dapat memiliki satu anggaran dalam periode bulan yang sama. Penggunaan anggaran dihitung berdasarkan transaksi pengeluaran yang sesuai dengan kategori dan periode anggaran.

Peringatan anggaran disimpan pada halaman notifikasi dan dapat ditandai sebagai telah dibaca atau dihapus oleh pengguna.

## 3.7 Modul Laporan dan Ekspor Data

Modul laporan digunakan untuk membantu pengguna melihat informasi keuangan berdasarkan data transaksi.

Sistem menyediakan fitur ekspor riwayat transaksi ke dalam format Excel (`.xlsx`).

Kolom pada file hasil ekspor meliputi:

1. Tanggal.
2. Waktu.
3. Kategori.
4. Nama Transaksi.
5. Tipe.
6. Nominal.
7. Catatan.

File diunduh langsung ke perangkat pengguna dan mencakup seluruh riwayat transaksi.

## 3.8 Modul Profil dan Pengaturan Akun

Modul profil digunakan untuk menampilkan dan memperbarui informasi akun pengguna.

Informasi yang dapat dikelola meliputi:
- Nama lengkap.
- Username.
- Email.
- Nomor telepon.
- Alamat.
- Password.

Sistem menggunakan avatar bawaan dan tidak menyediakan fitur unggah foto profil.

## 3.9 Modul Notifikasi

Modul notifikasi menangani pemberitahuan aktivitas pengguna dan peringatan anggaran.

Terdapat dua bentuk notifikasi:

1. **Toast Notification:** pemberitahuan sementara yang muncul ketika pengguna melakukan aktivitas tertentu, seperti login atau menambahkan transaksi.
2. **Budget Warning Notification:** notifikasi yang tersimpan pada halaman notifikasi ketika penggunaan anggaran mencapai Warning Threshold.

Notifikasi peringatan anggaran dapat dibaca kembali setelah pengguna berpindah halaman atau melakukan login kembali.

# 4. Perancangan Antarmuka

## 4.1 Antarmuka Pengguna

Antarmuka FinTrack dirancang sebagai aplikasi web dengan tampilan desktop. Perancangan visual dilakukan menggunakan Figma dengan ukuran desain 1440 × 1024 piksel.

Implementasi antarmuka menggunakan:
- HTML untuk struktur halaman.
- CSS untuk pengaturan tampilan.
- Bootstrap 5.3.0 untuk komponen dan tata letak.
- JSP untuk menampilkan data dinamis dari sisi server.

## 4.2 Halaman Aplikasi

| Halaman | Fungsi |
|---|---|
| Register | Pendaftaran akun baru |
| Login | Autentikasi pengguna |
| Dashboard | Menampilkan ringkasan keuangan |
| Transactions | Mengelola dan melihat riwayat transaksi |
| Wallets | Mengelola dompet pengguna |
| Categories | Mengelola kategori transaksi |
| Budget | Mengelola anggaran bulanan |
| Reports | Menampilkan laporan keuangan |
| Profile | Menampilkan dan mengubah informasi akun |
| Notifications | Menampilkan peringatan anggaran |

## 4.3 Antarmuka Eksternal

FinTrack dijalankan melalui browser dan berkomunikasi dengan server aplikasi menggunakan protokol HTTP. Server aplikasi berkomunikasi dengan MySQL melalui JDBC.

# 5. Perancangan Data

## 5.1 Gambaran Umum Database

FinTrack menggunakan MySQL 8.0.30 sebagai sistem manajemen basis data. Database menyimpan informasi akun, dompet, transaksi, kategori, anggaran, dan notifikasi pengguna.

Akses database dilakukan menggunakan JDBC melalui kelas DAO.

## 5.2 Rancangan Entitas

Entitas utama yang digunakan dalam sistem meliputi:

| Entitas | Deskripsi |
|---|---|
| Users | Menyimpan informasi akun pengguna |
| Wallets | Menyimpan informasi dompet pengguna |
| Transactions | Menyimpan data transaksi pemasukan dan pengeluaran |
| Categories | Menyimpan kategori transaksi |
| Budgets | Menyimpan anggaran berdasarkan kategori dan periode |
| Notifications | Menyimpan notifikasi peringatan anggaran |

**Catatan:** Struktur tabel, atribut, primary key, foreign key, dan relasi antartabel akan disesuaikan dengan struktur database terbaru.

## 5.3 Entity Relationship Diagram

TODO: Masukkan ERD terbaru berdasarkan struktur database aktual dari HeidiSQL.

## 5.4 Struktur Tabel Database

TODO: Lengkapi nama tabel, atribut, tipe data, primary key, foreign key, dan constraint berdasarkan hasil ekspor struktur database.

# 6. Perancangan Keamanan

## 6.1 Keamanan Password

Sistem menggunakan BCrypt untuk melakukan hashing password sebelum disimpan ke database. Verifikasi password dilakukan menggunakan fungsi `BCrypt.checkpw()`.

## 6.2 Validasi Input

Sistem melakukan validasi data pada sisi server sebelum data diproses atau disimpan ke database. Validasi diterapkan pada masukan pengguna, seperti data registrasi, transaksi, dompet, kategori, dan anggaran.

## 6.3 Pencegahan SQL Injection

Sistem menggunakan `PreparedStatement` pada proses pengaksesan database. Parameter query diberikan melalui binding parameter, sehingga nilai masukan pengguna tidak langsung digabungkan ke dalam perintah SQL.

Contoh penerapan pada proses autentikasi:

```java
String sql = "SELECT * FROM Users WHERE email = ? OR username = ?";
PreparedStatement stmt = conn.prepareStatement(sql);

stmt.setString(1, emailOrUsername);
stmt.setString(2, emailOrUsername);
```

## 6.4 Pengelolaan Session

Setelah login berhasil, sistem membuat `HttpSession` dan menyimpan objek pengguna pada atribut session dengan nama `user`.

Session digunakan untuk mengidentifikasi pengguna yang sedang login dan membatasi akses terhadap halaman yang memerlukan autentikasi. Proses logout mengakhiri session pengguna.

# 7. Lingkungan Implementasi dan Pengujian

## 7.1 Lingkungan Pengembangan

| Komponen | Teknologi / Versi |
|---|---|
| Sistem Operasi | Windows 11 |
| IDE | Apache NetBeans |
| Bahasa Pemrograman | Java |
| Target Kompilasi Java | Java 8 |
| JDK Runtime Aktif | OpenJDK 25.0.2 Temurin |
| Backend | Java Servlet dan JSP |
| Frontend | HTML, CSS, Bootstrap 5.3.0 |
| Build Tool | Apache Maven |
| Web Server | Apache Tomcat 8.5.96 |
| Database | MySQL 8.0.30 |
| Database Connector | MySQL Connector/J 8.3.0 |
| Database Management Tool | HeidiSQL |
| Database Server Management | XAMPP Control Panel |
| Browser | Google Chrome |
| Version Control | Git dan GitHub |

## 7.2 Dependensi Aplikasi

Dependensi utama yang digunakan berdasarkan konfigurasi `pom.xml` meliputi:

| Library | Versi | Kegunaan |
|---|---|---|
| MySQL Connector/J | 8.3.0 | Koneksi aplikasi dengan MySQL |
| Java EE Web API | 7.0 | Dukungan API aplikasi web Java |
| jBCrypt | 0.4 | Hashing dan verifikasi password |
| JSTL | 1.2 | Tag library pada JSP |
| Google GenAI | 1.72.0 | Dependensi yang tercantum dalam proyek; fitur AI belum diimplementasikan |

## 7.3 Metode Pengujian

Pengujian dilakukan secara manual melalui browser dengan mencoba berbagai skenario penggunaan aplikasi.

Pengujian mencakup:
- Pengujian registrasi dan login.
- Pengujian validasi input.
- Pengujian penambahan dan penghapusan transaksi.
- Pengujian perubahan saldo dompet.
- Pengujian pengelolaan kategori.
- Pengujian pengelolaan anggaran.
- Pengujian laporan dan ekspor Excel.
- Pengujian profil dan notifikasi.

Hasil pengujian dicatat berdasarkan kondisi yang diharapkan dan hasil aktual aplikasi.

# 8. Fitur yang Direncanakan

Bagian ini menjelaskan fitur yang telah masuk dalam rancangan pengembangan, tetapi belum diimplementasikan pada versi FinTrack yang didokumentasikan.

## 8.1 AI Budget Recommendation

Fitur AI Budget Recommendation dirancang untuk memberikan rekomendasi anggaran berdasarkan kondisi keuangan pengguna.

Alur penggunaan yang direncanakan:

1. Pengguna membuka fitur rekomendasi anggaran.
2. Pengguna memilih kategori pengeluaran yang ingin dianalisis.
3. Sistem menggunakan informasi kondisi keuangan pengguna sebagai masukan analisis.
4. AI menghasilkan rekomendasi anggaran dan analisis kebiasaan pengeluaran.
5. Pengguna dapat memilih rekomendasi yang ingin diterapkan ke Budget Management.

Rekomendasi yang direncanakan meliputi nominal anggaran, analisis kebiasaan pengeluaran, serta saran penghematan berdasarkan kondisi keuangan pengguna.

## 8.2 E-Toll Card Shop

E-Toll Card Shop dirancang sebagai fitur pembelian kartu e-toll melalui aplikasi FinTrack.

Produk yang direncanakan mencakup:
- Mandiri e-money.
- BRIZZI.
- BCA Flazz.
- BNI TapCash.

Fitur yang direncanakan meliputi:
- Melihat produk dan variasi desain kartu.
- Menambahkan produk ke Favorites.
- Menambahkan produk ke keranjang.
- Mengatur jumlah produk dan memilih produk yang akan dibeli.
- Melakukan checkout.
- Mengisi alamat pengiriman.
- Melakukan pembayaran melalui Midtrans.
- Melihat status pesanan dan nomor resi pengiriman.

Status pesanan yang direncanakan adalah Menunggu Pembayaran, Diproses, Dikirim, dan Selesai. Status pembayaran dikelola secara terpisah dari status pesanan.

# 9. Lampiran

## 9.1 Daftar Pekerjaan yang Masih Perlu Dilengkapi

| No. | Bagian | Keterangan |
|---|---|---|
| 1 | ERD | TODO: Menggunakan ERD terbaru |
| 2 | Struktur tabel | TODO: Disesuaikan dengan database aktual |
| 3 | Relasi database | TODO: Memastikan primary key dan foreign key |
| 4 | Diagram modul | TODO: Disesuaikan dengan struktur kode |
| 5 | Diagram aktivitas | TODO: Ditambahkan jika diperlukan |
| 6 | Dokumentasi pengujian | TODO: Melengkapi hasil pengujian aktual |

## 9.2 Referensi Dokumen

1. Dokumen Spesifikasi Kebutuhan Perangkat Lunak (SKPL) FinTrack.
2. Dokumentasi kode sumber aplikasi FinTrack.
3. Dokumentasi konfigurasi proyek pada `pom.xml`.
4. Struktur database MySQL FinTrack.
5. Dokumentasi rancangan antarmuka FinTrack pada Figma.