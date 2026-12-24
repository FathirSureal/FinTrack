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

1. Pendahuluan
2. Persiapan Penggunaan Aplikasi
3. Registrasi Akun
4. Login dan Logout
5. Dashboard
6. Pengelolaan Transaksi
7. Pengelolaan Dompet
8. Pengelolaan Kategori
9. Pengelolaan Anggaran
10. Laporan Keuangan
11. Profil dan Pengaturan Akun
12. Notifikasi
13. Penanganan Kendala
14. Penutup

---

# 1. Pendahuluan

## 1.1 Tujuan Dokumen

Dokumen Manual Pengguna ini disusun sebagai panduan bagi pengguna dalam mengoperasikan aplikasi FinTrack. Dokumen ini menjelaskan langkah-langkah penggunaan setiap fitur yang tersedia agar pengguna dapat memahami dan menggunakan aplikasi dengan baik.

## 1.2 Deskripsi Aplikasi

FinTrack merupakan aplikasi pengelolaan keuangan pribadi berbasis web yang membantu pengguna mencatat pemasukan dan pengeluaran, mengelola beberapa dompet, mengatur anggaran bulanan, serta memantau kondisi keuangan melalui dashboard dan laporan.

Aplikasi ini dirancang agar pengguna dapat mengelola aktivitas keuangan secara lebih terstruktur dan mudah dipantau.

## 1.3 Fitur Aplikasi

Fitur yang tersedia pada FinTrack meliputi:

1. Registrasi dan login akun.
2. Dashboard keuangan.
3. Pencatatan pemasukan dan pengeluaran.
4. Pengelolaan beberapa dompet.
5. Pengelolaan kategori transaksi.
6. Pengelolaan anggaran bulanan.
7. Laporan dan ekspor transaksi ke Excel.
8. Pengelolaan profil akun.
9. Notifikasi aktivitas dan peringatan anggaran.

## 1.4 Pengguna Aplikasi

Aplikasi FinTrack ditujukan bagi pengguna yang ingin mencatat dan memantau pemasukan serta pengeluaran keuangan pribadi.

---

# 2. Persiapan Penggunaan Aplikasi

## 2.1 Kebutuhan Perangkat

Untuk menggunakan FinTrack, pengguna memerlukan:

- Komputer atau laptop.
- Browser, seperti Google Chrome.
- Koneksi ke server tempat aplikasi dijalankan.

## 2.2 Mengakses Aplikasi

FinTrack merupakan aplikasi web yang saat ini dijalankan pada lingkungan lokal.

Langkah mengakses aplikasi:

1. Pastikan server aplikasi dan database telah dijalankan.
2. Buka browser Google Chrome.
3. Masukkan alamat aplikasi FinTrack pada kolom URL.

**Alamat aplikasi:** `TODO: Isi URL aplikasi yang digunakan saat demo atau pengujian.`

---

# 3. Registrasi Akun

Registrasi digunakan oleh pengguna yang belum memiliki akun FinTrack.

## 3.1 Langkah Registrasi

1. Buka halaman registrasi FinTrack.
2. Isi formulir pendaftaran dengan informasi berikut:
   - Full Name: nama lengkap pengguna.
   - Username: nama pengguna yang akan digunakan untuk login.
   - Email: alamat email pengguna.
   - Phone Number: nomor telepon pengguna.
   - Password: kata sandi akun.
   - Confirm Password: konfirmasi kata sandi.
3. Pastikan seluruh informasi telah diisi dengan benar.
4. Pastikan username dan email belum digunakan oleh akun lain.
5. Pastikan password dan confirm password sesuai.
6. Tekan tombol registrasi untuk mengirimkan data.
7. Apabila registrasi berhasil, pengguna dapat melanjutkan ke halaman login.

**Catatan:** Akun yang berhasil didaftarkan dapat langsung digunakan tanpa proses verifikasi email.

**Screenshot:** TODO — Tambahkan gambar halaman registrasi.

---

# 4. Login dan Logout

## 4.1 Login

Login digunakan untuk masuk ke akun FinTrack yang telah terdaftar.

Langkah login:

1. Buka halaman login.
2. Masukkan email atau username yang telah didaftarkan.
3. Masukkan password akun.
4. Tekan tombol Login.
5. Jika informasi yang dimasukkan benar, sistem akan mengarahkan pengguna ke halaman Dashboard.

Jika login gagal, periksa kembali email atau username dan password yang dimasukkan.

**Screenshot:** TODO — Tambahkan gambar halaman login.

## 4.2 Logout

Logout digunakan untuk mengakhiri sesi penggunaan akun.

Langkah logout:

1. Buka menu akun atau navigasi yang tersedia.
2. Pilih menu Logout.
3. Sistem akan mengakhiri sesi pengguna.
4. Pengguna akan diarahkan kembali ke halaman login.

**Screenshot:** TODO — Tambahkan gambar tombol atau menu logout.

---

# 5. Dashboard

Dashboard merupakan halaman utama yang menampilkan ringkasan kondisi keuangan pengguna.

Informasi yang ditampilkan meliputi:

| Informasi | Keterangan |
|---|---|
| Total Balance | Total saldo yang dimiliki pengguna |
| Total Earnings | Total pemasukan |
| Total Spending | Total pengeluaran |
| Spending Overview | Grafik ringkasan pengeluaran |
| Recent Activity | Aktivitas transaksi terbaru |
| Highest Spending Category | Kategori dengan pengeluaran tertinggi |
| Average Expenses | Rata-rata pengeluaran |
| Category Breakdown | Ringkasan pengeluaran berdasarkan kategori |
| Transaction Overview | Grafik transaksi tahunan |

## 5.1 Melihat Ringkasan Keuangan

1. Login ke aplikasi FinTrack.
2. Setelah berhasil login, pengguna akan masuk ke halaman Dashboard.
3. Lihat informasi saldo, pemasukan, dan pengeluaran.
4. Perhatikan grafik untuk mengetahui gambaran aktivitas keuangan.
5. Periksa Recent Activity untuk melihat transaksi terbaru.

Dashboard bulanan menampilkan informasi berdasarkan bulan berjalan secara otomatis.

Apabila pengguna belum memiliki transaksi, dashboard tetap ditampilkan dengan nilai transaksi sebesar Rp0.

**Screenshot:** TODO — Tambahkan gambar halaman Dashboard.

---

# 6. Pengelolaan Transaksi

Menu Transactions digunakan untuk mencatat pemasukan dan pengeluaran pengguna.

## 6.1 Menambahkan Transaksi

Langkah menambahkan transaksi:

1. Buka menu Transactions.
2. Pilih fitur untuk menambahkan transaksi.
3. Tentukan jenis transaksi, yaitu Income atau Expense.
4. Isi informasi transaksi:
   - Transaction Name: nama transaksi.
   - Amount: nominal transaksi.
   - Transaction Date: tanggal transaksi.
   - Category: kategori transaksi.
   - Wallet: dompet yang digunakan.
   - Description: catatan tambahan.
5. Periksa kembali data transaksi.
6. Tekan tombol penyimpanan.
7. Transaksi yang berhasil disimpan akan muncul pada riwayat transaksi.

Saldo dompet akan diperbarui secara otomatis berdasarkan transaksi yang ditambahkan.

**Screenshot:** TODO — Tambahkan gambar formulir penambahan transaksi.

## 6.2 Melihat Riwayat Transaksi

1. Buka menu Transactions.
2. Sistem menampilkan daftar transaksi yang telah dicatat.
3. Periksa nama transaksi, nominal, tanggal, kategori, dan jenis transaksi.

## 6.3 Mencari dan Menyaring Transaksi

Pengguna dapat mencari transaksi berdasarkan nama transaksi.

Selain itu, tersedia pilihan penyaringan dan pengurutan berikut:

| Pilihan | Fungsi |
|---|---|
| Income | Menampilkan transaksi pemasukan |
| Expense | Menampilkan transaksi pengeluaran |
| Newest | Mengurutkan transaksi terbaru |
| Oldest | Mengurutkan transaksi terlama |
| Highest | Mengurutkan nominal tertinggi |
| Lowest | Mengurutkan nominal terendah |

## 6.4 Menghapus Transaksi

Langkah menghapus transaksi:

1. Buka menu Transactions.
2. Cari transaksi yang ingin dihapus.
3. Pilih tombol atau ikon hapus pada transaksi.
4. Konfirmasi penghapusan jika sistem menampilkan konfirmasi.
5. Setelah transaksi dihapus, saldo dompet akan disesuaikan kembali secara otomatis.

**Penting:** Transaksi yang sudah disimpan tidak dapat diedit. Jika terdapat kesalahan, pengguna perlu menghapus transaksi tersebut dan membuat transaksi baru dengan informasi yang benar.

**Screenshot:** TODO — Tambahkan gambar riwayat transaksi dan proses penghapusan.

---

# 7. Pengelolaan Dompet

Menu Wallets digunakan untuk mengelola sumber penyimpanan uang yang dimiliki pengguna.

## 7.1 Menambahkan Dompet

Langkah menambahkan dompet:

1. Buka menu Wallets.
2. Pilih fitur penambahan dompet.
3. Isi informasi dompet:
   - Wallet Name: nama dompet.
   - Account Number / Phone Number: nomor rekening atau nomor telepon.
   - Wallet Type: jenis dompet.
   - Provider Name: nama penyedia.
   - Initial Balance: saldo awal.
4. Pastikan saldo awal lebih besar dari Rp0.
5. Simpan informasi dompet.
6. Dompet yang berhasil dibuat akan muncul pada daftar dompet.

Jenis dompet yang tersedia:
- E-Wallet / Digital.
- Physical Card / Cash.

**Screenshot:** TODO — Tambahkan gambar formulir penambahan dompet.

## 7.2 Melihat Dompet

1. Buka menu Wallets.
2. Sistem menampilkan daftar dompet pengguna.
3. Pilih atau lihat dompet untuk mengetahui informasi dan saldo yang tersedia.

## 7.3 Mengubah Informasi Dompet

1. Buka menu Wallets.
2. Pilih dompet yang ingin diubah.
3. Pilih fitur edit.
4. Perbarui informasi dompet yang diperlukan.
5. Simpan perubahan.

## 7.4 Mengubah Saldo Dompet

Pengguna dapat mengubah saldo dompet secara langsung melalui fitur yang tersedia.

Perubahan saldo secara manual tidak membuat catatan transaksi baru.

## 7.5 Menghapus Dompet

1. Buka menu Wallets.
2. Pilih dompet yang ingin dihapus.
3. Pilih tombol atau ikon hapus.
4. Periksa kembali dompet yang akan dihapus.
5. Lanjutkan penghapusan jika sudah yakin.

**Peringatan:** Menghapus dompet juga akan menghapus riwayat transaksi yang terkait dengan dompet tersebut. Pastikan pengguna telah mempertimbangkan dampaknya sebelum melakukan penghapusan.

**Screenshot:** TODO — Tambahkan gambar daftar dompet dan proses penghapusan.

---

# 8. Pengelolaan Kategori

Menu Categories digunakan untuk mengelompokkan transaksi berdasarkan jenis pemasukan dan pengeluaran.

## 8.1 Melihat Kategori

1. Buka menu Categories.
2. Sistem menampilkan kategori yang tersedia.
3. Kategori dibedakan berdasarkan jenis Income dan Expense.

## 8.2 Menambahkan Kategori

1. Buka menu Categories.
2. Pilih fitur tambah kategori.
3. Masukkan nama kategori.
4. Tentukan jenis kategori, Income atau Expense.
5. Simpan kategori.

Kategori yang dibuat pengguna hanya dapat dilihat dan dikelola oleh pemiliknya.

## 8.3 Mengubah Kategori

1. Buka menu Categories.
2. Pilih kategori pribadi yang ingin diubah.
3. Pilih fitur edit.
4. Ubah informasi kategori.
5. Simpan perubahan.

## 8.4 Menghapus Kategori

1. Buka menu Categories.
2. Pilih kategori pribadi yang ingin dihapus.
3. Pilih tombol atau ikon hapus.
4. Konfirmasi penghapusan jika diminta.

**Catatan:** Nama kategori yang telah digunakan pada transaksi sebelumnya tetap ditampilkan pada riwayat transaksi meskipun kategori tersebut dihapus.

**Screenshot:** TODO — Tambahkan gambar halaman Categories.

---

# 9. Pengelolaan Anggaran

Menu Budget digunakan untuk mengatur batas pengeluaran berdasarkan kategori dan periode bulanan.

## 9.1 Membuat Anggaran

1. Buka menu Budget.
2. Pilih fitur tambah anggaran.
3. Pilih kategori pengeluaran.
4. Masukkan nominal anggaran.
5. Tentukan Warning Threshold.
6. Pilih periode bulan yang sesuai.
7. Simpan anggaran.

Satu kategori pengeluaran hanya dapat memiliki satu anggaran pada periode bulan yang sama.

## 9.2 Melihat Penggunaan Anggaran

1. Buka menu Budget.
2. Pilih atau lihat anggaran yang telah dibuat.
3. Sistem menampilkan nominal anggaran dan penggunaan anggaran berdasarkan transaksi yang sesuai dengan kategori dan periode tersebut.

## 9.3 Mengubah Anggaran

1. Buka menu Budget.
2. Pilih anggaran yang ingin diubah.
3. Pilih fitur edit.
4. Perbarui informasi yang dapat diubah.
5. Simpan perubahan.

Pengguna dapat mengatur Warning Threshold sesuai kebutuhan.

## 9.4 Menghapus Anggaran

1. Buka menu Budget.
2. Pilih anggaran yang ingin dihapus.
3. Pilih tombol atau ikon hapus.
4. Konfirmasi penghapusan jika diminta.

Penghapusan anggaran tidak menghapus transaksi yang sebelumnya digunakan dalam perhitungan anggaran.

## 9.5 Peringatan Anggaran

Sistem memberikan notifikasi ketika penggunaan anggaran mencapai Warning Threshold yang telah ditentukan.

**Screenshot:** TODO — Tambahkan gambar halaman Budget dan peringatan anggaran.

---

# 10. Laporan Keuangan

Menu Reports digunakan untuk melihat dan mengekspor data transaksi pengguna.

## 10.1 Melihat Laporan

1. Buka menu Reports.
2. Lihat informasi laporan yang ditampilkan oleh sistem.
3. Periksa data transaksi dan ringkasan keuangan yang tersedia.

## 10.2 Mengekspor Data ke Excel

Langkah ekspor data:

1. Buka menu Reports.
2. Pilih fitur Export Excel.
3. Sistem akan menghasilkan file laporan dalam format `.xlsx`.
4. File akan diunduh langsung ke perangkat pengguna.
5. Buka file menggunakan Microsoft Excel atau aplikasi spreadsheet yang mendukung format tersebut.

Data yang diekspor mencakup seluruh riwayat transaksi dengan kolom:

- Tanggal.
- Waktu.
- Kategori.
- Nama Transaksi.
- Tipe.
- Nominal.
- Catatan.

**Screenshot:** TODO — Tambahkan gambar halaman Reports dan hasil file Excel.

---

# 11. Profil dan Pengaturan Akun

Menu Profile digunakan untuk melihat dan memperbarui informasi akun.

## 11.1 Melihat Profil

1. Buka menu Profile.
2. Sistem menampilkan informasi akun pengguna.

## 11.2 Mengubah Informasi Profil

Informasi yang dapat diperbarui meliputi:

- Nama lengkap.
- Username.
- Email.
- Nomor telepon.
- Alamat.
- Password.

Langkah memperbarui profil:

1. Buka menu Profile.
2. Pilih fitur edit profil.
3. Perbarui informasi yang ingin diubah.
4. Masukkan password baru jika ingin mengganti password.
5. Simpan perubahan.
6. Pastikan informasi yang ditampilkan sudah sesuai.

**Catatan:** FinTrack menggunakan avatar bawaan dan tidak menyediakan fitur unggah foto profil.

**Screenshot:** TODO — Tambahkan gambar halaman Profile.

---

# 12. Notifikasi

Notifikasi digunakan untuk memberikan informasi kepada pengguna mengenai aktivitas dan peringatan anggaran.

## 12.1 Toast Notification

Toast Notification merupakan pemberitahuan sementara yang muncul setelah pengguna melakukan aktivitas tertentu, seperti login atau menambahkan transaksi.

Pengguna tidak perlu membuka halaman khusus untuk melihat pemberitahuan tersebut.

## 12.2 Melihat Notifikasi

1. Buka menu Notifications.
2. Sistem menampilkan notifikasi peringatan anggaran yang tersimpan.
3. Pilih notifikasi untuk melihat informasi yang tersedia.

## 12.3 Menandai Notifikasi sebagai Telah Dibaca

1. Buka menu Notifications.
2. Pilih notifikasi yang ingin ditandai.
3. Gunakan fitur mark as read jika tersedia.
4. Status notifikasi akan diperbarui.

## 12.4 Menghapus Notifikasi

1. Buka menu Notifications.
2. Pilih notifikasi yang ingin dihapus.
3. Tekan tombol atau ikon hapus.
4. Konfirmasi penghapusan jika diminta.

**Screenshot:** TODO — Tambahkan gambar halaman Notifications.

---

# 13. Penanganan Kendala

Berikut beberapa kendala yang mungkin dialami pengguna beserta langkah penanganannya.

| Kendala | Kemungkinan Penyebab | Solusi |
|---|---|---|
| Tidak dapat login | Email/username atau password salah | Periksa kembali informasi login |
| Tidak dapat registrasi | Username atau email telah digunakan | Gunakan username atau email yang berbeda |
| Data transaksi tidak muncul | Transaksi belum berhasil disimpan | Periksa kembali proses penyimpanan dan muat ulang halaman |
| Saldo tidak sesuai | Terdapat perubahan transaksi atau saldo manual | Periksa kembali riwayat transaksi dan saldo dompet |
| Tidak dapat membuat anggaran | Anggaran kategori dan bulan tersebut sudah tersedia | Periksa daftar anggaran yang sudah dibuat |
| Notifikasi tidak muncul | Warning Threshold belum tercapai | Periksa penggunaan anggaran dan nilai threshold |
| Halaman tidak dapat dibuka | Server aplikasi atau database belum berjalan | Pastikan server dan database aktif |

Jika kendala masih terjadi, pengguna dapat menghubungi tim pengembang FinTrack.

---

# 14. Penutup

Manual Pengguna ini diharapkan dapat membantu pengguna memahami dan mengoperasikan aplikasi FinTrack. Dengan mengikuti panduan yang telah dijelaskan, pengguna dapat mencatat aktivitas keuangan, mengelola dompet, mengatur anggaran, serta memantau kondisi keuangan secara lebih terstruktur.

Dokumen ini dapat diperbarui apabila terdapat perubahan fitur, tampilan, atau alur penggunaan aplikasi FinTrack.