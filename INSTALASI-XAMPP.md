# Instalasi di XAMPP (Windows) — Djakarta Parfum

URL akhir: **http://localhost/Djakarta-Parfum-main/**  (nama folder dapat diganti; aplikasi membaca base path otomatis).

## 1. Prasyarat
* XAMPP dengan **PHP 8.1+** (diuji 8.3) dan **MySQL 8 / MariaDB 10.4+**. Ekstensi aktif di `php.ini`: `pdo_mysql`, `mbstring`, `fileinfo`, `gd` (untuk gambar), `openssl`.
* Tidak ada ketergantungan CDN: Bootstrap, Bootstrap Icons, dan font disertakan di `assets/vendor/` — situs tampil penuh tanpa internet.

## 2. Pasang berkas
1. Ekstrak ZIP, taruh folder `Djakarta-Parfum-main` di `C:\xampp\htdocs\`.
2. Jalankan **Apache** dan **MySQL** dari XAMPP Control Panel.
3. Pastikan folder `uploads\` (dan sub-foldernya) dapat ditulis (default Windows sudah bisa).

## 3. Buat database `db_parfum`
Lewat phpMyAdmin (http://localhost/phpmyadmin → *SQL*) atau CMD (`C:\xampp\mysql\bin`):
```sql
CREATE DATABASE db_parfum CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```
```bat
cd C:\xampp\mysql\bin
mysql -u root -p db_parfum < C:\xampp\htdocs\Djakarta-Parfum-main\database\djakarta_parfum_install.sql
mysql -u root -p db_parfum < C:\xampp\htdocs\Djakarta-Parfum-main\database\seed_djakarta_parfum.sql
mysql -u root -p db_parfum < C:\xampp\htdocs\Djakarta-Parfum-main\database\seed_demo.sql
```
(XAMPP default: user `root`, sandi kosong → tekan Enter saat diminta sandi.) File install **tidak** membuat database sendiri, sehingga tidak terjadi duplikasi. Via phpMyAdmin: pilih `db_parfum` → *Import* → pilih ketiga file berurutan.

## 4. Buat akun admin (tidak ada akun bawaan)
```bat
cd C:\xampp\htdocs\Djakarta-Parfum-main
C:\xampp\php\php.exe database\create_admin.php admin "Nama Anda" email@contoh.com
```
Sandi diminta interaktif (min. 10 karakter, huruf besar, kecil, angka) — disimpan sebagai hash. Login: http://localhost/Djakarta-Parfum-main/admin/login.php

## 5. Konfigurasi (opsional)
Bawaan XAMPP sudah cocok (host `localhost`, db `db_parfum`, user `root`, sandi kosong, env `development`). Untuk mengubah: salin `includes/config.local.example.php` → `includes/config.local.php`. Lihat `docs/ENVIRONMENT.md`.

## 6. Verifikasi
* Beranda terbuka tanpa login, katalog berisi 35 produk bergambar.
* `C:\xampp\php\php.exe tools\check_images.php` → `OK: seluruh gambar yang dirujuk tersedia.`
* Akun pelanggan demo: `docs/AKUN-DEMO.md`.

## 7. Backup & membersihkan data demo
```bat
C:\xampp\php\php.exe database\backup.php           :: simpan dump ke database\backup\
C:\xampp\php\php.exe database\clear_demo.php --yes :: hapus SEMUA data demo (data nyata aman)
```
Jika `mysqldump` tidak ada di PATH, set `DP_MYSQLDUMP=C:\xampp\mysql\bin\mysqldump.exe`.

## 8. Migrasi dari database lama (dari versi sebelumnya yang memakai nama database lain)
1. `php database\backup.php` (dan salin folder `uploads\`).
2. Ganti kode dengan versi baru; buat/ubah konfigurasi agar `db_name` menunjuk database Anda (atau impor dump lama ke `db_parfum`).
3. Buka aplikasi sekali — `includes/parfum_schema.php` menambah tabel/kolom baru secara idempoten dan membuat ulang view; **atau** jalankan `migrations/20261216_djakarta_parfum_schema.sql` (portabel MySQL 8/MariaDB; aman dijalankan berulang).
4. Opsional: `migrations/20261215_retire_legacy_catalog.sql` menonaktifkan (bukan menghapus) katalog lama.
5. Tabel `app_settings` pada dump lama tidak punya PRIMARY KEY dan berisi duplikat: lihat catatan di akhir file migrasi untuk merapikannya. File `djakarta_parfum_install.sql` sudah benar.

## 9. Masalah umum
| Gejala | Solusi |
|---|---|
| "Layanan sedang tidak tersedia" | MySQL belum jalan / nama database bukan `db_parfum` / kredensial di `config.local.php` salah |
| Gambar tidak muncul | Jalankan `tools\check_images.php`; pastikan folder `uploads\products` ikut terekstrak |
| Upload gambar gagal | Periksa `upload_max_filesize`/`post_max_size` (min. 5M) dan izin folder `uploads` |
| Halaman 404 bawaan Apache | URL harus menyertakan nama folder: `/Djakarta-Parfum-main/` |
