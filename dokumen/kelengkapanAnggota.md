# CATATAN PENYELESAIAN DOKUMEN SKPL DAN DPPL FINTRACK

**Proyek:** FinTrack – Personal Finance Management System  
**Mata Kuliah:** Implementasi dan Pengujian Perangkat Lunak  
**Program Studi:** Informatika, Direktorat Kampus Surabaya, Universitas Telkom  
**Versi Dokumen Saat Ini:** 1.0

Dokumen ini berisi daftar bagian yang masih perlu dilengkapi, diperiksa, atau disesuaikan pada dokumen SKPL dan DPPL FinTrack. Setiap anggota kelompok diharapkan memeriksa bagian yang menjadi tanggung jawabnya dan memperbarui dokumen berdasarkan kondisi aplikasi yang sebenarnya.

---

# A. CATATAN UNTUK SKPL

## 1. Pendahuluan
- [ ] Periksa kembali tujuan dan ruang lingkup sistem.
- [ ] Lengkapi daftar referensi yang digunakan dalam penyusunan SKPL.
- [ ] Pastikan definisi dan singkatan sudah mencakup istilah teknis yang digunakan dalam dokumen.

## 2. Deskripsi Umum
- [ ] Periksa kembali perspektif produk dan gambaran umum FinTrack.
- [ ] Lengkapi karakteristik pengguna sistem.
- [ ] Periksa batasan dan asumsi sistem.
- [ ] Pastikan lingkungan operasional sesuai dengan aplikasi yang sebenarnya.

## 3. Kebutuhan Fungsional
- [ ] Periksa seluruh kebutuhan fungsional agar sesuai dengan fitur yang benar-benar tersedia.
- [ ] Pastikan tidak ada kebutuhan yang menyatakan transaksi dapat diedit, karena transaksi hanya dapat ditambahkan, dilihat, dan dihapus.
- [ ] Pastikan pengelolaan dompet, kategori, dan anggaran sudah dijelaskan sesuai fungsi aktual.
- [ ] Periksa kembali kebutuhan dashboard, laporan, ekspor Excel, profil, dan notifikasi.
- [ ] Pastikan fitur AI Budget Recommendation dan E-Toll Card Shop dibedakan sebagai fitur yang direncanakan dan belum diimplementasikan.
- [ ] Periksa konsistensi nomor kebutuhan fungsional dan deskripsinya.

## 4. Kebutuhan Antarmuka Eksternal
- [ ] Periksa kesesuaian deskripsi antarmuka pengguna dengan desain Figma dan tampilan aplikasi.
- [ ] Tambahkan atau perbarui screenshot halaman aplikasi jika diperlukan.
- [ ] Lengkapi kebutuhan antarmuka perangkat lunak yang berhubungan dengan browser, server, dan database.
- [ ] Periksa apakah kebutuhan perangkat keras perlu dijelaskan lebih lanjut.

## 5. Kebutuhan Nonfungsional
- [ ] Periksa kembali kebutuhan keamanan, performa, keandalan, dan kemudahan penggunaan.
- [ ] Pastikan setiap kebutuhan nonfungsional dapat dipahami dan diuji.
- [ ] Hindari mencantumkan klaim keamanan atau performa yang belum diterapkan atau belum diuji.

## 6. Kebutuhan Data
- [ ] Cocokkan entitas dan atribut dengan struktur database terbaru.
- [ ] Lengkapi jenis data setiap atribut.
- [ ] Lengkapi primary key dan foreign key.
- [ ] Periksa relasi antarentitas berdasarkan database aktual.
- [ ] Perbarui ERD menggunakan struktur database terbaru.

## 7. Lampiran
- [ ] Lengkapi tabel pengujian berdasarkan hasil pengujian aktual.
- [ ] Tambahkan bukti screenshot jika diperlukan.
- [ ] Periksa kembali konsistensi isi lampiran dengan kebutuhan fungsional.

---

# B. CATATAN UNTUK DPPL

## 1. Pendahuluan
- [ ] Periksa tujuan dan ruang lingkup DPPL.
- [ ] Lengkapi referensi teknis yang digunakan.
- [ ] Pastikan isi DPPL konsisten dengan SKPL.

## 2. Perancangan Arsitektur Perangkat Lunak
- [ ] Periksa kembali diagram arsitektur sistem.
- [ ] Cocokkan alur komunikasi browser, JSP, Servlet, DAO, JDBC, dan MySQL dengan implementasi aktual.
- [ ] Tambahkan diagram arsitektur yang lebih detail jika diperlukan.
- [ ] Pastikan diagram tidak menggambarkan komponen yang sebenarnya belum digunakan.

## 3. Perancangan Modul
- [ ] Periksa rancangan modul autentikasi.
- [ ] Periksa rancangan modul dashboard.
- [ ] Periksa rancangan modul transaksi.
- [ ] Periksa rancangan modul dompet.
- [ ] Periksa rancangan modul kategori.
- [ ] Periksa rancangan modul Budget Management.
- [ ] Periksa rancangan modul laporan dan ekspor data.
- [ ] Periksa rancangan modul profil dan pengaturan akun.
- [ ] Periksa rancangan modul notifikasi.
- [ ] Tambahkan diagram alur atau activity diagram pada modul penting jika diperlukan.
- [ ] Pastikan operasi setiap modul sesuai dengan implementasi kode sumber.

## 4. Perancangan Antarmuka
- [ ] Tambahkan screenshot desain UI dari Figma.
- [ ] Tambahkan screenshot tampilan aplikasi yang sudah diimplementasikan.
- [ ] Berikan keterangan pada setiap screenshot, seperti nama halaman dan fungsi komponen.
- [ ] Periksa kesesuaian desain Figma dengan tampilan akhir aplikasi.
- [ ] Catat perubahan desain UI yang dilakukan selama proses pengembangan.

## 5. Perancangan Data
- [ ] Perbarui ERD berdasarkan database terbaru.
- [ ] Lengkapi struktur tabel database.
- [ ] Cantumkan nama tabel dan seluruh atribut.
- [ ] Cantumkan tipe data setiap atribut.
- [ ] Cantumkan primary key dan foreign key.
- [ ] Jelaskan relasi antarentitas.
- [ ] Periksa kesesuaian rancangan database dengan implementasi MySQL.

## 6. Perancangan Keamanan
- [ ] Periksa penerapan BCrypt untuk hashing password.
- [ ] Periksa penerapan PreparedStatement pada query database.
- [ ] Periksa mekanisme validasi input.
- [ ] Periksa pengelolaan session dan pembatasan akses halaman.
- [ ] Tambahkan penjelasan mekanisme keamanan lain hanya jika memang diterapkan.

## 7. Lingkungan Implementasi dan Pengujian
- [ ] Periksa kembali versi Java, Tomcat, MySQL, Bootstrap, dan dependensi.
- [ ] Pastikan informasi lingkungan pengembangan sesuai dengan konfigurasi aktual.
- [ ] Lengkapi metode pengujian.
- [ ] Tambahkan skenario pengujian, hasil yang diharapkan, hasil aktual, dan status pengujian.
- [ ] Sertakan bukti pengujian apabila tersedia.

## 8. Fitur yang Direncanakan
- [ ] Periksa kembali deskripsi AI Budget Recommendation.
- [ ] Periksa kembali deskripsi E-Toll Card Shop.
- [ ] Pastikan kedua fitur tersebut tidak ditulis seolah-olah sudah diimplementasikan.
- [ ] Periksa apakah rancangan fitur sudah cukup menjelaskan alur penggunaan dan kebutuhan sistem.

## 9. Lampiran
- [ ] Lengkapi diagram tambahan yang diperlukan.
- [ ] Tambahkan dokumentasi pendukung.
- [ ] Periksa konsistensi seluruh lampiran dengan isi DPPL.

---

# C. CATATAN RIWAYAT PERUBAHAN DOKUMEN

Bagian Riwayat Perubahan Dokumen harus tersedia pada SKPL dan DPPL. Tabel ini digunakan untuk mencatat setiap revisi yang dilakukan setelah dokumen awal dibuat.

## Format tabel

| Versi | Tanggal Revisi | Deskripsi Perubahan | Penulis |
|---|---|---|---|
| 1.0 | 21 Desember 2026 | Pembuatan dokumen awal. | Kelompok FinTrack |
| 1.1 | Diisi saat revisi | Diisi dengan penjelasan perubahan yang dilakukan. | Nama anggota |
| 1.2 | Diisi saat revisi | Diisi dengan penjelasan perubahan yang dilakukan. | Nama anggota |

## Petunjuk Pengisian Riwayat Revisi

1. **Versi:** Gunakan 1.1 untuk revisi pertama setelah versi awal, 1.2 untuk revisi berikutnya, dan seterusnya.
2. **Tanggal Revisi:** Isi dengan tanggal ketika perubahan benar-benar dilakukan atau dokumen hasil revisi diselesaikan. Jangan mengisi tanggal perkiraan.
3. **Deskripsi Perubahan:** Jelaskan bagian yang diperbarui secara singkat dan spesifik. Contoh: "Memperbarui rancangan antarmuka halaman Dashboard dan Transactions."
4. **Penulis:** Isi dengan nama anggota yang melakukan atau bertanggung jawab atas revisi tersebut.
5. **Pembaruan Versi Dokumen:** Jika ada revisi, ubah nomor versi pada halaman identitas dokumen agar sama dengan versi terbaru pada riwayat perubahan.

**Contoh perubahan:**

| Versi | Tanggal Revisi | Deskripsi Perubahan | Penulis |
|---|---|---|---|
| 1.1 | 22 Desember 2026 | Memperbarui desain UI halaman Dashboard dan Wallets serta menyesuaikan dokumentasi antarmuka pada DPPL. | Nama anggota |

Catatan: Jika perubahan hanya terjadi pada DPPL, riwayat versi DPPL saja yang diperbarui. SKPL ikut diperbarui apabila perubahan tersebut juga mengubah kebutuhan sistem.

---

# D. CATATAN PENTING UNTUK SELURUH ANGGOTA

1. **Gunakan implementasi aktual sebagai acuan.** Jangan menambahkan fungsi yang belum tersedia ke bagian implementasi.
2. **Bedakan kebutuhan dan implementasi.** SKPL menjelaskan kebutuhan sistem, sedangkan DPPL menjelaskan rancangan teknis sistem.
3. **Jaga konsistensi kedua dokumen.** Nama fitur, istilah, atribut, dan alur sistem harus sama apabila merujuk pada fungsi yang sama.
4. **Jangan mengarang struktur database.** Gunakan SQL export dan ERD terbaru sebagai sumber utama.
5. **Periksa kembali diagram.** Diagram harus sesuai dengan kode sumber dan database aktual.
6. **Gunakan bahasa Indonesia formal dan konsisten.** Hindari penggunaan istilah yang berbeda untuk fungsi yang sama.
7. **Perbarui riwayat revisi.** Setiap anggota yang melakukan perubahan harus mencatat tanggal, versi, deskripsi perubahan, dan nama penulis.
8. **Periksa format Markdown.** Pastikan heading, tabel, daftar, dan diagram dapat ditampilkan dengan baik di GitHub.

## Prioritas Penyelesaian

| Prioritas | Pekerjaan |
|---|---|
| Tinggi | Memperbarui ERD dan struktur tabel berdasarkan database terbaru |
| Tinggi | Memeriksa kesesuaian kebutuhan fungsional dengan aplikasi |
| Tinggi | Melengkapi dokumentasi desain UI dan screenshot implementasi |
| Tinggi | Melengkapi skenario dan hasil pengujian |
| Sedang | Melengkapi diagram arsitektur dan diagram alur modul |
| Sedang | Memeriksa kebutuhan nonfungsional dan keamanan |
| Sedang | Melengkapi referensi dan dokumentasi pendukung |
| Akhir | Memeriksa konsistensi, format, dan riwayat revisi SKPL serta DPPL |

**Pesan untuk anggota kelompok:** Setiap bagian yang sudah dilengkapi harap diperiksa kembali agar sesuai dengan aplikasi FinTrack yang sebenarnya. Setelah melakukan perubahan, jangan lupa memperbarui riwayat revisi pada dokumen terkait, termasuk tanggal revisi dan nama anggota yang mengerjakannya.