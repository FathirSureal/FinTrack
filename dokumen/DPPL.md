# DESKRIPSI PERANCANGAN PERANGKAT LUNAK (DPPL)

## FinTrack: Personal Finance Management System

**Mata Kuliah:** Implementasi dan Pengujian Perangkat Lunak  
**Program Studi:** Informatika, Direktorat Kampus Surabaya, Universitas Telkom  
**Dosen Pengampu:** Daud Muhajir, S.Kom., M.Kom.  
**Versi Dokumen:** 1.2  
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
| 1.2 | 24 Desember 2026 | Pembaruan rancangan modul dan ruang lingkup implementasi, termasuk Budget Management, AI Budget Recommendation, dan E-Toll Card Shop yang telah diimplementasikan. | Kelompok FinTrack |

---

# Daftar Isi

1. Pendahuluan
2. Perancangan Arsitektur Perangkat Lunak
3. Perancangan Modul
4. Perancangan Antarmuka
5. Perancangan Data
6. Perancangan Keamanan
7. Lingkungan Implementasi dan Pengujian
8. Perancangan Fitur AI dan E-Toll Card Shop
9. Lampiran

---

# 1. Pendahuluan

## 1.1 Tujuan

Dokumen Deskripsi Perancangan Perangkat Lunak (DPPL) ini menjelaskan rancangan teknis sistem FinTrack berdasarkan kebutuhan yang telah dijelaskan dalam dokumen SKPL. Dokumen ini mencakup rancangan arsitektur, modul, antarmuka, pengelolaan data, keamanan, serta lingkungan implementasi dan pengujian.

DPPL digunakan sebagai acuan dalam proses implementasi dan pengujian agar pengembangan sistem sesuai dengan kebutuhan yang telah ditentukan.

## 1.2 Ruang Lingkup

FinTrack merupakan aplikasi pengelolaan keuangan pribadi yang membantu pengguna mencatat pemasukan dan pengeluaran, mengelola beberapa dompet, mengatur anggaran berdasarkan kategori pengeluaran, serta memantau kondisi keuangan melalui dashboard dan laporan.

Selain pengelolaan keuangan pribadi, FinTrack menyediakan fitur AI Budget Recommendation untuk membantu pengguna memperoleh rekomendasi anggaran berdasarkan kondisi keuangannya serta E-Toll Card Shop untuk melakukan pembelian kartu e-toll melalui aplikasi.

Fitur yang telah diimplementasikan meliputi:

- Autentikasi pengguna.
- Dashboard.
- Pengelolaan transaksi.
- Pengelolaan dompet.
- Pengelolaan kategori.
- Pengelolaan anggaran.
- Laporan dan ekspor data.
- Profil dan pengaturan akun.
- Notifikasi.
- AI Budget Recommendation.
- E-Toll Card Shop.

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
| AI | Artificial Intelligence |
| API | Application Programming Interface |
| Midtrans | Layanan payment gateway untuk memproses pembayaran |
| E-Toll | Kartu elektronik untuk melakukan pembayaran tol |

# 2. Perancangan Arsitektur Perangkat Lunak

## 2.1 Gambaran Arsitektur

FinTrack menggunakan arsitektur aplikasi web dengan pemisahan antara antarmuka pengguna, pemrosesan aplikasi, dan penyimpanan data. Pengguna berinteraksi dengan aplikasi melalui browser. Permintaan diproses oleh komponen Java Servlet dan JSP, sedangkan akses ke database dilakukan menggunakan JDBC melalui pola DAO.

Pada fitur AI Budget Recommendation, aplikasi menggunakan layanan AI eksternal untuk menghasilkan rekomendasi anggaran berdasarkan informasi keuangan pengguna. Sementara itu, fitur E-Toll Card Shop menggunakan layanan Midtrans sebagai payment gateway untuk memproses pembayaran pesanan.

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

    E --> I[External AI API]
    I --> E

    E --> J[Midtrans Payment Gateway]
    J --> E
```

## 2.2 Komponen Arsitektur

| Komponen | Teknologi | Tanggung Jawab |
|---|---|---|
| Client | Google Chrome | Menampilkan aplikasi dan menerima interaksi pengguna |
| Presentation Layer | JSP, HTML, CSS, Bootstrap | Menampilkan halaman dan komponen antarmuka |
| Application Layer | Java Servlet | Memproses permintaan dan menjalankan logika aplikasi |
| Data Access Layer | DAO dan JDBC | Mengelola komunikasi antara aplikasi dan database |
| Database Layer | MySQL/MariaDB | Menyimpan data pengguna dan aktivitas aplikasi |
| Web Server | Apache Tomcat | Menjalankan aplikasi web Java |
| AI Service | Google GenAI | Menghasilkan rekomendasi anggaran berdasarkan data keuangan pengguna |
| Payment Gateway | Midtrans | Memproses pembayaran pesanan pada E-Toll Card Shop |

## 2.3 Alur Komunikasi Sistem

1. Pengguna mengakses halaman FinTrack melalui browser.
2. Browser mengirimkan permintaan HTTP kepada Apache Tomcat.
3. Servlet menerima permintaan dan menjalankan proses sesuai kebutuhan.
4. Apabila membutuhkan data, Servlet berinteraksi dengan kelas DAO.
5. DAO menjalankan perintah SQL melalui JDBC.
6. Database memproses permintaan dan mengembalikan hasilnya.
7. Hasil pemrosesan diteruskan kepada halaman JSP untuk ditampilkan kepada pengguna.
8. Pada fitur AI Budget Recommendation, Servlet mengirimkan informasi yang diperlukan kepada layanan AI dan menerima hasil rekomendasi.
9. Pada fitur E-Toll Card Shop, aplikasi berkomunikasi dengan Midtrans untuk memproses pembayaran pesanan.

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

Saldo dompet diperbarui berdasarkan transaksi yang dilakukan. Pengguna juga dapat mengubah saldo secara manual tanpa membuat transaksi baru. Nilai saldo awal sebesar Rp0 diperbolehkan.

## 3.5 Modul Kategori

Modul kategori digunakan untuk mengelompokkan transaksi berdasarkan jenis pemasukan dan pengeluaran.

Kategori terdiri atas kategori bawaan sistem dan kategori yang dibuat oleh pengguna.

**Operasi modul:**

- Menampilkan kategori.
- Menambahkan kategori pribadi.
- Mengubah kategori pribadi.
- Menghapus kategori pribadi.

Kategori pribadi hanya dapat dikelola oleh pemiliknya. Penghapusan kategori dapat memengaruhi tampilan nama kategori pada riwayat transaksi yang sebelumnya menggunakan kategori tersebut sesuai dengan perilaku relasi data yang diterapkan pada database.

## 3.6 Modul Budget Management

Modul Budget Management digunakan untuk mengatur batas anggaran pengeluaran berdasarkan kategori dan periode bulanan.

**Operasi modul:**

- Membuat anggaran.
- Menampilkan daftar anggaran.
- Mengubah anggaran.
- Menghapus anggaran.
- Mengatur Warning Threshold.
- Menghitung penggunaan anggaran.
- Menampilkan peringatan ketika penggunaan anggaran mencapai ambang batas.

Satu kategori pengeluaran hanya dapat memiliki satu anggaran dalam periode bulan yang sama. Sistem melakukan validasi untuk mencegah pembuatan anggaran ganda pada kategori dan periode yang sama.

Penggunaan anggaran dihitung berdasarkan transaksi pengeluaran yang sesuai dengan kategori dan periode anggaran.

Pengguna dapat mengatur Warning Threshold untuk menentukan batas penggunaan anggaran yang akan memicu pemberitahuan. Ketika penggunaan anggaran mencapai ambang batas tersebut, sistem menghasilkan notifikasi peringatan.

Peringatan anggaran disimpan pada halaman notifikasi dan dapat ditandai sebagai telah dibaca atau dihapus oleh pengguna.

## 3.7 Modul Laporan dan Ekspor Data

Modul laporan digunakan untuk membantu pengguna memperoleh informasi keuangan berdasarkan data transaksi.

Sistem menyediakan fitur ekspor seluruh riwayat transaksi ke dalam format Excel (`.xlsx`). File diunduh langsung ke perangkat pengguna.

Kolom pada file hasil ekspor meliputi:

1. Tanggal.
2. Waktu.
3. Kategori.
4. Nama Transaksi.
5. Tipe.
6. Nominal.
7. Catatan.

Ringkasan grafik Transaction Overview tahunan ditampilkan pada halaman Dashboard. Ekspor data transaksi dilakukan melalui fitur ekspor yang tersedia pada aplikasi.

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

Notifikasi peringatan anggaran dapat dibaca kembali setelah pengguna berpindah halaman atau melakukan login kembali. Pengguna dapat menandai notifikasi sebagai telah dibaca dan menghapus notifikasi yang tersedia.

## 3.10 Modul AI Budget Recommendation

Modul AI Budget Recommendation digunakan untuk memberikan rekomendasi anggaran berdasarkan kondisi keuangan dan kebiasaan pengeluaran pengguna.

Fitur ini memanfaatkan layanan AI eksternal melalui API untuk menganalisis informasi keuangan yang relevan dan menghasilkan rekomendasi anggaran.

**Fungsi utama:**

- Menampilkan pilihan kategori pengeluaran yang dapat dianalisis.
- Memproses permintaan rekomendasi berdasarkan kategori yang dipilih.
- Menggunakan informasi keuangan pengguna sebagai konteks rekomendasi.
- Menghasilkan rekomendasi nominal anggaran.
- Menampilkan hasil rekomendasi kepada pengguna.
- Memungkinkan pengguna menerapkan rekomendasi ke Budget Management.

**Alur proses:**

1. Pengguna membuka fitur AI Budget Recommendation.
2. Pengguna memilih satu atau beberapa kategori pengeluaran yang ingin dianalisis.
3. Sistem mengambil informasi keuangan yang diperlukan sebagai masukan rekomendasi.
4. Sistem mengirimkan permintaan kepada layanan AI melalui API.
5. Layanan AI memproses informasi dan menghasilkan rekomendasi anggaran.
6. Sistem menampilkan hasil rekomendasi kepada pengguna.
7. Pengguna dapat memilih rekomendasi yang ingin diterapkan.
8. Rekomendasi yang dipilih diteruskan ke Budget Management untuk diterapkan sebagai anggaran.

Rekomendasi AI berfungsi sebagai saran bagi pengguna. Pengguna tetap memiliki kendali untuk memilih rekomendasi yang akan diterapkan.

## 3.11 Modul E-Toll Card Shop

Modul E-Toll Card Shop digunakan untuk memungkinkan pengguna melihat dan melakukan pembelian kartu e-toll melalui aplikasi FinTrack.

Produk yang tersedia mencakup:

- Mandiri e-money.
- BRIZZI.
- BCA Flazz.
- BNI TapCash.

**Fungsi utama:**

- Menampilkan daftar produk kartu e-toll.
- Menampilkan informasi produk, gambar, harga, dan deskripsi.
- Menampilkan variasi atau edisi desain kartu yang tersedia.
- Menambahkan produk ke Favorites.
- Menambahkan produk ke Cart.
- Melakukan pembelian langsung melalui Buy Now.
- Mengatur jumlah produk dalam keranjang.
- Memilih produk yang akan dibeli.
- Melakukan checkout.
- Mengisi alamat pengiriman.
- Memproses pembayaran melalui Midtrans.
- Menampilkan status pesanan dan informasi pengiriman.

**Alur proses pembelian:**

1. Pengguna membuka halaman E-Toll Card Shop.
2. Sistem menampilkan daftar produk kartu e-toll.
3. Pengguna memilih produk yang ingin dibeli.
4. Pengguna dapat menambahkan produk ke Favorites, Cart, atau menggunakan Buy Now.
5. Pengguna menentukan jumlah produk dan memilih produk yang akan dibeli apabila menggunakan Cart.
6. Pengguna melanjutkan proses checkout.
7. Pengguna mengisi alamat pengiriman.
8. Sistem menyiapkan transaksi pembayaran dan menghubungkannya dengan Midtrans.
9. Pengguna menyelesaikan pembayaran melalui layanan Midtrans.
10. Sistem memperbarui informasi pembayaran dan status pesanan berdasarkan proses transaksi.
11. Pengguna dapat melihat perkembangan status pesanan melalui halaman pesanan.

**Status pesanan:**

| Status | Keterangan |
|---|---|
| Menunggu Pembayaran | Pesanan telah dibuat dan menunggu penyelesaian pembayaran |
| Diproses | Pembayaran telah berhasil dan pesanan sedang diproses |
| Dikirim | Pesanan telah dikirim kepada pengguna |
| Selesai | Pesanan telah selesai diproses dan diterima |

Informasi pengiriman mencakup nomor resi apabila tersedia. Pengguna dapat menggunakan informasi tersebut untuk melakukan pelacakan melalui situs layanan kurir terkait.

Pembatalan pesanan hanya dapat dilakukan sebelum pembayaran diselesaikan. Pengelolaan produk dan pesanan dilakukan melalui pengelolaan data aplikasi, tanpa menyediakan dashboard admin khusus pada antarmuka pengguna.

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
| AI Budget Recommendation | Menampilkan rekomendasi anggaran dari AI |
| E-Toll Card Shop | Menampilkan produk kartu e-toll |
| Favorites | Menampilkan produk yang disimpan sebagai favorit |
| Cart | Mengelola produk yang akan dibeli |
| Checkout | Mengelola proses checkout dan alamat pengiriman |
| Orders | Menampilkan riwayat dan status pesanan |
| Profile | Menampilkan dan mengubah informasi akun |
| Notifications | Menampilkan peringatan anggaran dan notifikasi aplikasi |

## 4.3 Antarmuka Eksternal

FinTrack dijalankan melalui browser dan berkomunikasi dengan server aplikasi menggunakan protokol HTTP. Server aplikasi berkomunikasi dengan database melalui JDBC.

Selain itu, aplikasi berkomunikasi dengan layanan eksternal untuk mendukung fitur tertentu, yaitu:

1. **Google GenAI API**, digunakan pada fitur AI Budget Recommendation untuk menghasilkan rekomendasi anggaran.
2. **Midtrans**, digunakan pada fitur E-Toll Card Shop untuk memproses pembayaran pesanan.

# 5. Perancangan Data

## 5.1 Gambaran Umum Database

FinTrack menggunakan database relasional untuk menyimpan informasi akun pengguna, dompet, transaksi, kategori, anggaran, notifikasi, laporan, analisis keuangan, serta data pendukung fitur toko kartu e-toll.

Berdasarkan struktur database yang didokumentasikan, database terdiri atas 20 tabel. Akses database dilakukan menggunakan JDBC melalui kelas DAO.

Fitur AI Budget Recommendation memanfaatkan data keuangan yang relevan sebagai masukan proses rekomendasi. Sementara itu, tabel-tabel toko e-toll digunakan untuk mendukung penyimpanan data produk, favorit, keranjang, penjualan, detail penjualan, dan pembayaran.

**Catatan versi database:** Versi server perlu disesuaikan dengan hasil pemeriksaan database yang digunakan pada lingkungan final. Header SQL Dump yang diperiksa sebelumnya menunjukkan MariaDB 10.4.32, sedangkan konfigurasi dokumen sebelumnya mencantumkan MySQL 8.0.30.

## 5.2 Rancangan Entitas

Database FinTrack terdiri atas 20 tabel yang dikelompokkan berdasarkan fungsi sebagai berikut:

| Kelompok | Tabel |
|---|---|
| Pengguna dan dompet | `users`, `profiles`, `account_wallets`, `physical_wallet`, `ewallet` |
| Keuangan pribadi | `categories`, `transactions`, `budgets`, `notifications`, `reports`, `analysis`, `analysis_category_percentage` |
| Toko kartu e-toll | `banks`, `products`, `favorites`, `carts`, `cart_details`, `sales`, `sale_details`, `shop_payments` |

Tabel-tabel toko kartu e-toll digunakan oleh fitur E-Toll Card Shop yang telah diimplementasikan. Data produk, favorit, keranjang, transaksi pembelian, dan pembayaran dikelola melalui tabel-tabel tersebut.

Fitur AI Budget Recommendation menggunakan data keuangan yang telah tersedia pada database, khususnya data transaksi, kategori, dan anggaran, sebagai konteks untuk menghasilkan rekomendasi.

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

Sistem melakukan validasi data pada sisi server sebelum data diproses atau disimpan ke database. Validasi diterapkan pada masukan pengguna, seperti data registrasi, transaksi, dompet, kategori, anggaran, alamat pengiriman, dan data pembelian.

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

## 6.5 Keamanan Integrasi Layanan Eksternal

Integrasi dengan layanan eksternal dilakukan melalui API yang digunakan oleh aplikasi.

Pada fitur AI Budget Recommendation, aplikasi mengirimkan informasi keuangan yang diperlukan kepada layanan AI untuk memperoleh hasil rekomendasi.

Pada fitur E-Toll Card Shop, aplikasi menggunakan Midtrans untuk memproses pembayaran. Informasi transaksi pembayaran dikelola melalui mekanisme integrasi payment gateway agar proses pembayaran dapat dihubungkan dengan pesanan pengguna.

Informasi kredensial layanan eksternal, seperti API key, harus dikelola melalui konfigurasi aplikasi dan tidak ditampilkan kepada pengguna.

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

| Library / Layanan | Versi | Kegunaan |
|---|---|---|
| MySQL Connector/J | 8.3.0 | Koneksi aplikasi dengan database |
| Java EE Web API | 7.0 | Dukungan API aplikasi web Java |
| jBCrypt | 0.4 | Hashing dan verifikasi password |
| JSTL | 1.2 | Tag library pada JSP |
| Google GenAI | 1.72.0 | Integrasi layanan AI untuk rekomendasi anggaran |
| Midtrans | Sesuai konfigurasi integrasi proyek | Pemrosesan pembayaran pada E-Toll Card Shop |

## 7.3 Metode Pengujian

Pengujian dilakukan secara manual melalui browser dengan mencoba berbagai skenario penggunaan aplikasi.

Pengujian mencakup:

- Pengujian registrasi dan login.
- Pengujian validasi input.
- Pengujian penambahan dan penghapusan transaksi.
- Pengujian perubahan saldo dompet.
- Pengujian pengelolaan kategori.
- Pengujian pengelolaan anggaran.
- Pengujian AI Budget Recommendation.
- Pengujian penerapan rekomendasi AI ke Budget Management.
- Pengujian laporan dan ekspor Excel.
- Pengujian profil dan notifikasi.
- Pengujian produk E-Toll Card Shop.
- Pengujian Favorites dan Cart.
- Pengujian proses checkout.
- Pengujian pembayaran melalui Midtrans.
- Pengujian status pesanan.

Hasil pengujian dicatat berdasarkan kondisi yang diharapkan dan hasil aktual pada dokumen pengujian perangkat lunak (DUPL).

# 8. Perancangan Fitur AI dan E-Toll Card Shop

Bagian ini menjelaskan rancangan teknis dua fitur tambahan FinTrack, yaitu AI Budget Recommendation dan E-Toll Card Shop. Kedua fitur telah diimplementasikan dan menjadi bagian dari fungsi aplikasi.

## 8.1 AI Budget Recommendation

AI Budget Recommendation merupakan fitur yang memberikan rekomendasi anggaran berdasarkan kondisi keuangan pengguna.

Fitur ini menggunakan layanan Google GenAI melalui API untuk memproses informasi keuangan yang relevan dan menghasilkan rekomendasi anggaran.

**Masukan sistem:**

- Kategori pengeluaran yang dipilih pengguna.
- Informasi transaksi yang relevan.
- Informasi kondisi anggaran pengguna.
- Informasi keuangan lain yang diperlukan dalam proses rekomendasi.

**Proses sistem:**

1. Pengguna membuka fitur AI Budget Recommendation.
2. Pengguna memilih kategori pengeluaran yang ingin dianalisis.
3. Sistem mengambil data keuangan yang diperlukan.
4. Sistem mengirimkan permintaan analisis kepada layanan AI.
5. Layanan AI memproses masukan dan menghasilkan rekomendasi.
6. Sistem menerima dan menampilkan hasil rekomendasi kepada pengguna.
7. Pengguna memilih rekomendasi yang ingin digunakan.
8. Sistem menerapkan rekomendasi yang dipilih pada Budget Management.

**Keluaran sistem:**

- Rekomendasi nominal anggaran.
- Informasi analisis pengeluaran berdasarkan kategori yang dipilih.
- Saran pengelolaan anggaran berdasarkan hasil analisis AI.

Pengguna dapat memilih rekomendasi untuk lebih dari satu kategori. Rekomendasi yang dihasilkan tidak langsung mengubah anggaran tanpa tindakan pengguna.

**Status implementasi:** Telah diimplementasikan.

## 8.2 E-Toll Card Shop

E-Toll Card Shop merupakan fitur yang memungkinkan pengguna melakukan pembelian kartu e-toll melalui aplikasi FinTrack.

Produk yang tersedia meliputi Mandiri e-money, BRIZZI, BCA Flazz, dan BNI TapCash dengan variasi desain atau edisi produk yang tersedia pada aplikasi.

**Komponen fitur:**

| Komponen | Fungsi |
|---|---|
| Product Catalog | Menampilkan daftar produk kartu e-toll |
| Product Detail | Menampilkan gambar, nama, harga, dan deskripsi produk |
| Favorites | Menyimpan produk yang disukai pengguna |
| Cart | Menyimpan produk yang akan dibeli |
| Buy Now | Memulai pembelian langsung pada produk yang dipilih |
| Checkout | Memproses pilihan produk dan jumlah pembelian |
| Shipping Address | Menyimpan alamat tujuan pengiriman |
| Midtrans Payment | Memproses pembayaran pesanan |
| Order History | Menampilkan riwayat dan status pesanan |
| Tracking Information | Menampilkan informasi nomor resi pengiriman apabila tersedia |

**Alur pembelian:**

1. Pengguna membuka E-Toll Card Shop.
2. Sistem menampilkan katalog produk kartu e-toll.
3. Pengguna memilih produk yang ingin dibeli.
4. Pengguna dapat menyimpan produk ke Favorites.
5. Pengguna dapat memasukkan produk ke Cart atau memilih Buy Now.
6. Pengguna menentukan jumlah produk dan memilih produk yang akan dibeli.
7. Pengguna melanjutkan ke halaman Checkout.
8. Pengguna mengisi alamat pengiriman.
9. Sistem menyiapkan transaksi pembayaran melalui Midtrans.
10. Pengguna menyelesaikan pembayaran.
11. Sistem memperbarui informasi pembayaran dan status pesanan.
12. Pengguna dapat melihat perkembangan pesanan melalui halaman Order History.

**Status pesanan:**

| Status | Keterangan |
|---|---|
| Menunggu Pembayaran | Pesanan menunggu pembayaran dari pengguna |
| Diproses | Pesanan telah dibayar dan sedang diproses |
| Dikirim | Pesanan telah dikirim |
| Selesai | Pesanan telah selesai diproses dan diterima |

Pembatalan pesanan hanya dapat dilakukan sebelum pembayaran diselesaikan. Informasi nomor resi ditampilkan apabila telah tersedia. Pengguna dapat melanjutkan pelacakan melalui situs layanan kurir terkait.

Pengelolaan produk dan pesanan dilakukan melalui pengelolaan data aplikasi tanpa dashboard admin khusus yang tersedia bagi pengguna.

**Status implementasi:** Telah diimplementasikan.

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
| 8 | Dokumentasi integrasi AI | Memastikan alur integrasi API dan konfigurasi layanan AI sesuai implementasi akhir. |
| 9 | Dokumentasi pembayaran | Memastikan alur integrasi Midtrans dan status pembayaran sesuai implementasi akhir. |

## 9.2 Referensi Dokumen

1. Dokumen Spesifikasi Kebutuhan Perangkat Lunak (SKPL) FinTrack.
2. Dokumentasi kode sumber aplikasi FinTrack.
3. Dokumentasi konfigurasi proyek pada `pom.xml`.
4. Struktur database FinTrack.
5. Dokumentasi rancangan antarmuka FinTrack pada Figma.
6. Dokumentasi Google GenAI.
7. Dokumentasi Midtrans.