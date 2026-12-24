# Deskripsi Perancangan Perangkat Lunak (DPPL)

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
| 1.0 | 6 November 2026 | Pembuatan dokumen awal DPPL FinTrack. | Kelompok FinTrack |
| 1.1 | 21 Desember 2026 | Pembaruan perancangan database, meliputi ERD terbaru, struktur tabel, atribut, primary key, foreign key, dan relasi antartabel. | Kelompok FinTrack |

---

# Daftar Isi

1. [Pendahuluan](#1-pendahuluan)
2. [Perancangan Arsitektur Perangkat Lunak](#2-perancangan-arsitektur-perangkat-lunak)
3. [Perancangan Modul](#3-perancangan-modul)
4. [Perancangan Antarmuka](#4-perancangan-antarmuka)
5. [Perancangan Data](#5-perancangan-data)
6. [Perancangan Keamanan](#6-perancangan-keamanan)
7. [Lingkungan Implementasi dan Pengujian](#7-lingkungan-implementasi-dan-pengujian)
8. [Fitur yang Direncanakan](#8-fitur-yang-direncanakan)
9. [Lampiran](#9-lampiran)

---

# 1. Pendahuluan

## 1.1 Tujuan

Dokumen Deskripsi Perancangan Perangkat Lunak (DPPL) ini menjelaskan rancangan teknis sistem FinTrack berdasarkan kebutuhan yang telah dijelaskan dalam dokumen SKPL. Dokumen ini mencakup rancangan arsitektur, modul, antarmuka, pengelolaan data, keamanan, serta lingkungan implementasi dan pengujian.

DPPL digunakan sebagai acuan dalam proses implementasi dan pengujian agar pengembangan sistem sesuai dengan kebutuhan yang telah ditentukan.

## 1.2 Ruang Lingkup

FinTrack merupakan aplikasi pengelolaan keuangan pribadi yang membantu pengguna mencatat pemasukan dan pengeluaran, mengelola beberapa dompet, mengatur anggaran berdasarkan kategori pengeluaran, serta memantau kondisi keuangan melalui dashboard dan laporan.

Fitur yang telah diimplementasikan meliputi:
- Autentikasi pengguna.
- Dashboard.
- Pengelolaan transaksi.
- Pengelolaan dompet.
- Pengelolaan kategori.
- Pengelolaan anggaran.
- Laporan dan ekspor data.
- Profil dan pengaturan akun.
- Notifikasi peringatan anggaran.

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
| ERD | Entity Relationship Diagram |
| PK | Primary Key |
| FK | Foreign Key |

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
    G --> H[(Database)]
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
| Database Layer | MySQL/MariaDB | Menyimpan data pengguna dan aktivitas keuangan |
| Web Server | Apache Tomcat | Menjalankan aplikasi web Java |

## 2.3 Alur Komunikasi Sistem

1. Pengguna mengakses halaman FinTrack melalui browser.
2. Browser mengirimkan permintaan HTTP kepada Apache Tomcat.
3. Servlet menerima permintaan dan menjalankan proses sesuai kebutuhan.
4. Apabila membutuhkan data, Servlet berinteraksi dengan kelas DAO.
5. DAO menjalankan perintah SQL melalui JDBC.
6. Database memproses permintaan dan mengembalikan hasilnya.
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
- Mencari transaksi berdasarkan nama transaksi.
- Menyaring transaksi berdasarkan jenis Income atau Expense.
- Mengurutkan transaksi berdasarkan Newest, Oldest, Highest, dan Lowest.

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

Sistem menyediakan fitur ekspor seluruh riwayat transaksi ke dalam format Excel (`.xlsx`).

Kolom pada file hasil ekspor meliputi:

1. Tanggal.
2. Waktu.
3. Kategori.
4. Nama Transaksi.
5. Tipe.
6. Nominal.
7. Catatan.

File diunduh langsung ke perangkat pengguna.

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

FinTrack dijalankan melalui browser dan berkomunikasi dengan server aplikasi menggunakan protokol HTTP. Server aplikasi berkomunikasi dengan database melalui JDBC.

# 5. Perancangan Data

## 5.1 Gambaran Umum Database

FinTrack menggunakan database relasional untuk menyimpan informasi akun pengguna, dompet, transaksi, kategori, anggaran, notifikasi, laporan, analisis keuangan, serta data pendukung fitur toko kartu e-toll.

Berdasarkan struktur database yang didokumentasikan, database terdiri atas 20 tabel. Akses database dilakukan menggunakan JDBC melalui kelas DAO.

**Catatan versi database:** Versi server perlu disesuaikan dengan hasil pemeriksaan database yang digunakan pada lingkungan final. Header SQL Dump yang diperiksa sebelumnya menunjukkan MariaDB 10.4.32, sedangkan konfigurasi dokumen sebelumnya mencantumkan MySQL 8.0.30.

## 5.2 Rancangan Entitas

Database FinTrack terdiri atas 20 tabel yang dikelompokkan berdasarkan fungsi sebagai berikut:

| Kelompok | Tabel |
|---|---|
| Pengguna dan dompet | `users`, `profiles`, `account_wallets`, `physical_wallet`, `ewallet` |
| Keuangan pribadi | `categories`, `transactions`, `budgets`, `notifications`, `reports`, `analysis`, `analysis_category_percentage` |
| Toko kartu e-toll | `banks`, `products`, `favorites`, `carts`, `cart_details`, `sales`, `sale_details`, `shop_payments` |

Tabel yang berkaitan dengan toko kartu e-toll sudah tercantum dalam struktur database, tetapi fitur E-Toll Card Shop belum diimplementasikan sebagai fitur yang dapat digunakan pengguna pada versi aplikasi ini.

## 5.3 Entity Relationship Diagram (ERD)

ERD FinTrack menggambarkan 20 entitas beserta atribut dan hubungan antartabel. Diagram mencakup entitas pengguna dan dompet, transaksi dan anggaran, laporan dan analisis, serta katalog dan transaksi pembelian pada fitur toko kartu e-toll.

**Gambar 5.1 Entity Relationship Diagram (ERD) FinTrack**

![Entity Relationship Diagram FinTrack](images/ERD_FinTrack.svg)

## 5.4 Struktur Tabel Database

Struktur berikut disusun berdasarkan definisi tabel yang dicantumkan pada dokumen database terbaru. Penanda PK menunjukkan Primary Key, FK menunjukkan Foreign Key, dan UNIQUE menunjukkan atribut atau kombinasi atribut dengan batasan nilai unik.

### 5.4.1 Tabel `users`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `user_id` | `int` | PK |
| `username` | `varchar(100)` | — |
| `email` | `varchar(30)` | UNIQUE |
| `password` | `varchar(255)` | — |

### 5.4.2 Tabel `profiles`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `profile_id` | `int` | PK |
| `user_id` | `int` | FK → users.user_id, UNIQUE |
| `full_name` | `varchar(50)` | — |
| `phone_number` | `varchar(30)` | — |
| `address` | `varchar(30)` | — |

### 5.4.3 Tabel `categories`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `category_id` | `int` | PK |
| `name` | `varchar(50)` | Bagian dari UNIQUE gabungan |
| `type` | `enum('income','expense')` | Bagian dari UNIQUE gabungan |

### 5.4.4 Tabel `account_wallets`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `account_id` | `int` | PK |
| `user_id` | `int` | FK → users.user_id |
| `account_name` | `varchar(100)` | — |
| `balance` | `decimal(18,2)` | — |

### 5.4.5 Tabel `physical_wallet`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `account_id` | `int` | PK, FK → account_wallets.account_id |
| `account_number` | `varchar(20)` | — |
| `provider_name` | `varchar(50)` | — |

### 5.4.6 Tabel `ewallet`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `account_id` | `int` | PK, FK → account_wallets.account_id |
| `provider_name` | `varchar(50)` | Bagian dari UNIQUE gabungan |
| `account_number` | `varchar(20)` | Bagian dari UNIQUE gabungan |

### 5.4.7 Tabel `transactions`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `transaction_id` | `int` | PK |
| `user_id` | `int` | FK → users.user_id |
| `account_id` | `int` | FK → account_wallets.account_id |
| `category_id` | `int` | FK → categories.category_id |
| `transaction_name` | `varchar(100)` | — |
| `amount` | `decimal(18,2)` | — |
| `transaction_type` | `enum('income','expense')` | — |
| `transaction_date` | `datetime` | — |
| `note` | `varchar(50)` | — |

### 5.4.8 Tabel `budgets`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `budget_id` | `int` | PK |
| `user_id` | `int` | FK → users.user_id, bagian UNIQUE gabungan |
| `category_id` | `int` | FK → categories.category_id, bagian UNIQUE gabungan |
| `category_budget` | `decimal(18,2)` | — |
| `threshold` | `decimal(5,2)` | — |
| `start_date` | `date` | — |
| `end_date` | `date` | — |

### 5.4.9 Tabel `notifications`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `notification_id` | `int` | PK |
| `user_id` | `int` | FK → users.user_id |
| `budget_id` | `int` | FK → budgets.budget_id |
| `message` | `varchar(50)` | — |
| `notification_date` | `datetime` | — |
| `is_read` | `tinyint(1)` | — |

### 5.4.10 Tabel `reports`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `report_id` | `int` | PK |
| `user_id` | `int` | FK → users.user_id |
| `account_id` | `int` | FK → account_wallets.account_id |
| `report_type` | `enum('daily','weekly','monthly')` | — |
| `start_date` | `date` | — |
| `end_date` | `date` | — |
| `total_income` | `decimal(18,2)` | — |
| `total_expense` | `decimal(18,2)` | — |
| `ending_balance` | `decimal(18,2)` | — |
| `generated_at` | `datetime` | — |

### 5.4.11 Tabel `analysis`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `analysis_id` | `int` | PK |
| `user_id` | `int` | FK → users.user_id |
| `start_date` | `date` | — |
| `end_date` | `date` | — |
| `total_expense` | `decimal(18,2)` | — |
| `largest_category_id` | `int` | FK → categories.category_id |
| `average_expense` | `decimal(18,2)` | — |
| `generated_at` | `datetime` | — |

### 5.4.12 Tabel `analysis_category_percentage`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `id` | `int` | PK |
| `analysis_id` | `int` | FK → analysis.analysis_id, bagian UNIQUE gabungan |
| `category_id` | `int` | FK → categories.category_id, bagian UNIQUE gabungan |
| `percentage` | `decimal(5,2)` | — |
| `total_amount` | `decimal(18,2)` | — |

### 5.4.13 Tabel `banks`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `bank_id` | `int` | PK |
| `bank_name` | `varchar(50)` | UNIQUE |

### 5.4.14 Tabel `products`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `product_id` | `varchar(20)` | PK |
| `product_name` | `varchar(100)` | — |
| `unit` | `varchar(20)` | — |
| `unit_price` | `decimal(18,2)` | — |
| `min_stock` | `int` | — |
| `stock` | `int` | — |
| `bank_id` | `int` | FK → banks.bank_id |

### 5.4.15 Tabel `favorites`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `user_id` | `int` | PK, FK → users.user_id |
| `product_id` | `varchar(20)` | PK, FK → products.product_id |
| `added_at` | `datetime` | — |

### 5.4.16 Tabel `carts`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `cart_id` | `int` | PK |
| `user_id` | `int` | FK → users.user_id |
| `created_at` | `datetime` | — |

### 5.4.17 Tabel `cart_details`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `cart_id` | `int` | PK, FK → carts.cart_id |
| `product_id` | `varchar(20)` | PK, FK → products.product_id |
| `quantity` | `int` | — |

### 5.4.18 Tabel `sales`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `sale_id` | `int` | PK |
| `sale_date` | `datetime` | — |
| `total` | `decimal(18,2)` | — |
| `user_id` | `int` | FK → users.user_id |

### 5.4.19 Tabel `sale_details`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `sale_id` | `int` | PK, FK → sales.sale_id |
| `product_id` | `varchar(20)` | PK, FK → products.product_id |
| `quantity` | `int` | — |
| `sale_price` | `decimal(18,2)` | — |

### 5.4.20 Tabel `shop_payments`

| Atribut | Tipe Data | Keterangan / Constraint |
|---|---|---|
| `order_id` | `varchar(50)` | PK |
| `user_id` | `int` | FK → users.user_id |
| `active_user` | `int` | UNIQUE |
| `account_id` | `int` | — |
| `cart_id` | `int` | — |
| `gross_amount` | `decimal(18,2)` | — |
| `items_json` | `mediumtext` | — |
| `state` | `varchar(16)` | — |
| `started_ms` | `bigint` | — |
| `snap_token` | `varchar(150)` | — |
| `redirect_url` | `varchar(1024)` | — |
| `sale_id` | `int` | UNIQUE |
| `created_at` | `datetime` | — |
| `updated_at` | `datetime` | — |

## 5.5 Relasi Antartabel

| Tabel Asal | Atribut FK | Tabel Tujuan | Atribut Tujuan | Aturan Penghapusan |
|---|---|---|---|---|
| `profiles` | `user_id` | `users` | `user_id` | CASCADE |
| `account_wallets` | `user_id` | `users` | `user_id` | CASCADE |
| `physical_wallet` | `account_id` | `account_wallets` | `account_id` | CASCADE |
| `ewallet` | `account_id` | `account_wallets` | `account_id` | CASCADE |
| `transactions` | `user_id` | `users` | `user_id` | CASCADE |
| `transactions` | `account_id` | `account_wallets` | `account_id` | CASCADE |
| `transactions` | `category_id` | `categories` | `category_id` | NO ACTION |
| `budgets` | `user_id` | `users` | `user_id` | CASCADE |
| `budgets` | `category_id` | `categories` | `category_id` | SET NULL |
| `notifications` | `user_id` | `users` | `user_id` | CASCADE |
| `notifications` | `budget_id` | `budgets` | `budget_id` | CASCADE |
| `reports` | `user_id` | `users` | `user_id` | CASCADE |
| `reports` | `account_id` | `account_wallets` | `account_id` | CASCADE |
| `analysis` | `user_id` | `users` | `user_id` | CASCADE |
| `analysis` | `largest_category_id` | `categories` | `category_id` | SET NULL |
| `analysis_category_percentage` | `analysis_id` | `analysis` | `analysis_id` | CASCADE |
| `analysis_category_percentage` | `category_id` | `categories` | `category_id` | CASCADE |
| `products` | `bank_id` | `banks` | `bank_id` | NO ACTION |
| `favorites` | `user_id` | `users` | `user_id` | CASCADE |
| `favorites` | `product_id` | `products` | `product_id` | CASCADE |
| `carts` | `user_id` | `users` | `user_id` | CASCADE |
| `cart_details` | `cart_id` | `carts` | `cart_id` | CASCADE |
| `cart_details` | `product_id` | `products` | `product_id` | NO ACTION |
| `sales` | `user_id` | `users` | `user_id` | CASCADE |
| `sale_details` | `sale_id` | `sales` | `sale_id` | CASCADE |
| `sale_details` | `product_id` | `products` | `product_id` | NO ACTION |
| `shop_payments` | `user_id` | `users` | `user_id` | CASCADE |

Relasi dengan kardinalitas satu-ke-satu terjadi pada `users`–`profiles`, `account_wallets`–`physical_wallet`, dan `account_wallets`–`ewallet`, karena foreign key pada tabel anak juga menjadi primary key atau memiliki batasan UNIQUE. Relasi lainnya mengikuti keunikan primary key dan foreign key masing-masing tabel.

**Catatan implementasi:** Tabel `shop_payments` memiliki atribut `account_id`, `cart_id`, dan `sale_id`, tetapi pada struktur SQL yang didokumentasikan atribut tersebut belum didefinisikan sebagai foreign key. Oleh karena itu, atribut tersebut dicantumkan sebagai atribut biasa dan tidak dihitung sebagai relasi FK pada bagian ini. `active_user` dan `sale_id` memiliki UNIQUE constraint, sedangkan hanya `user_id` yang memiliki FK ke `users`.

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
| Database | MySQL/MariaDB (versi server perlu dikonfirmasi) |
| Database Connector | MySQL Connector/J 8.3.0 |
| Database Management Tool | HeidiSQL |
| Database Server Management | XAMPP Control Panel |
| Browser | Google Chrome |
| Version Control | Git dan GitHub |

## 7.2 Dependensi Aplikasi

Dependensi utama yang digunakan berdasarkan konfigurasi `pom.xml` meliputi:

| Library | Versi | Kegunaan |
|---|---|---|
| MySQL Connector/J | 8.3.0 | Koneksi aplikasi dengan database |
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

Hasil pengujian dicatat berdasarkan kondisi yang diharapkan dan hasil aktual pada dokumen pengujian perangkat lunak (DUPL).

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

**Status:** Belum diimplementasikan.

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

**Status:** Belum diimplementasikan sebagai fitur aplikasi yang dapat digunakan pengguna.

# 9. Lampiran

## 9.1 Daftar Pekerjaan yang Masih Perlu Dilengkapi

| No. | Bagian | Keterangan |
|---|---|---|
| 1 | ERD | Memastikan file ERD tersedia dan path gambar sesuai repository. |
| 2 | Struktur tabel | Memastikan seluruh atribut dan constraint sesuai SQL final. |
| 3 | Relasi database | Memastikan foreign key dan aturan penghapusan sesuai database aktif. |
| 4 | Diagram modul | Menyesuaikan diagram dengan struktur kode aktual jika diperlukan. |
| 5 | Diagram aktivitas | Ditambahkan apabila diperlukan untuk menjelaskan alur proses. |
| 6 | Dokumentasi pengujian | Melengkapi hasil pengujian aktual pada DUPL. |
| 7 | Versi database | Memastikan versi server database yang benar-benar digunakan. |

## 9.2 Referensi Dokumen

1. Dokumen Spesifikasi Kebutuhan Perangkat Lunak (SKPL) FinTrack.
2. Dokumentasi kode sumber aplikasi FinTrack.
3. Dokumentasi konfigurasi proyek pada `pom.xml`.
4. Struktur database FinTrack.
5. Dokumentasi rancangan antarmuka FinTrack pada Figma.

