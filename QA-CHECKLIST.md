# QA Checklist — Djakarta Parfum (diperbarui)

Status: **DONE** = dikerjakan & diuji · **PARTIAL** = sebagian · **BLOCKED** = tidak dapat diselesaikan dari lingkungan ini (alasan + kebutuhan dicatat).
Hasil uji rinci: `docs/LAPORAN-PENGUJIAN.md`.

## A. Temuan dari checklist versi sebelumnya
| # | Temuan lama | Status | Tindakan & hasil uji |
|---|---|---|---|
| 1 | Data produk resmi belum ada | **PARTIAL** | Katalog kini berisi **35 produk DEMO** (6 kategori, refill & botol, 129 varian ber-SKU) agar dapat didemonstrasikan. Data bisnis resmi tetap harus diisi pemilik di Admin → Produk; demo bisa dihapus (`clear_demo.php`). |
| 2 | Foto produk beresolusi rendah | **PARTIAL** | Diganti 70 ilustrasi lokal (2 komposisi/produk) + gambar kategori/aroma/brand/banner (`docs/IMAGE-MANIFEST.md`, `tools/check_images.php` = OK). Ini **ilustrasi prosedural, bukan hasil image-generation AI dan bukan foto**; foto asli per SKU tetap disarankan. |
| 3 | Halaman transaksi/akun & admin hanya di-re-skin; Bootstrap dari CDN | **DONE** (akun/transaksi) · **PARTIAL** (admin) | Keranjang, checkout, riwayat, detail, tracking, profil, alamat, favorit **ditulis ulang**; bayar/sukses/struk/notifikasi/retur/ulasan tetap markup lama (di-skin) namun kini memakai Bootstrap **lokal**. Admin: tema disatukan, dasbor ditambah, modul baru; ±30 halaman admin lain masih tata letak lama (berfungsi, 0 galat). Tidak ada lagi CDN/Google Fonts (`grep` bersih). |
| 4 | Belum ada buku alamat multi, Favorit, Promo terpisah | **DONE** | `user/alamat.php` (CRUD, alamat utama, dipakai di checkout), `user/favorit.php`, `promo.php`, `aroma.php`, `404.php`, admin `favorit.php`. |
| 5 | `store_breakfast_hours` dorman; ongkir bawaan lama | **PARTIAL** | Dibiarkan dorman (tidak tampil ke pelanggan). Ongkir bawaan (Rp15.000/25.000/12.000) tetap contoh: ubah di Admin → Pengiriman. |
| 6 | QRIS/rekening kosong; Midtrans/Xendit tak diuji | **BLOCKED** (gateway) · **DONE** (mode demo) | Gateway: butuh kredensial & akses gateway milik pemilik. Mode DEMO PAYMENT (rekening fiktif + simulasi) tersedia di `development`. Admin dapat menambah Transfer/E-Wallet nyata di Metode Pembayaran, otomatis tampil di checkout. |
| 7 | S&K / Privasi / FAQ templat | **PARTIAL** | Tetap templat; perlu ditinjau pemilik/hukum. |
| 8 | Tidak ada suite uji otomatis permanen | **PARTIAL** | Skrip uji ada di `tools/` (`check_images.php`) dan dijalankan manual; suite PHPUnit/Playwright permanen belum dibuat. |
| 9 | Admin lama pada dump lama | **DONE** | Dump lama tidak dipakai; `create_admin.php`. |

## B. Persyaratan prompt
| Area | Status | Catatan |
|---|---|---|
| Database `db_parfum` | **DONE** | Default kode, install SQL, seed, migrasi, dokumentasi. Tidak ada instruksi memakai database lama (`grep` bersih pada kode & panduan). |
| `app_settings` tanpa PK/duplikat | **DONE** | PK ada di `djakarta_parfum_install.sql`; catatan perbaikan untuk DB lama. |
| Kompatibel MySQL 8 | **PARTIAL** | Sintaks standar (PREPARE/information_schema, tanpa `ADD COLUMN IF NOT EXISTS`); **diuji pada MariaDB 10.11 saja** — MySQL 8 tidak tersedia di lingkungan uji. |
| Tanpa CDN | **DONE** | Bootstrap/Icons/font lokal di `assets/vendor/`. |
| Tidak ada halaman login paksa untuk pengunjung | **DONE** | Katalog, detail, keranjang (tamu) terbuka; login saat checkout. |
| Brand, Aroma (13, bergambar, jumlah, link filter) | **DONE** | `brand.php`, `aroma.php`, admin Brand & Aroma (unggah gambar). |
| Testimoni dinamis + penanda DEMO | **DONE** | Beranda & detail produk, dari tabel `testimonials`. |
| Data demo + penanda + cara bersih | **DONE** | `is_demo`, `seed_demo.sql`, `clear_demo.php`; produksi menyembunyikan demo dari laporan. |
| Checkout multi-alamat, voucher, ongkir, pembayaran | **DONE** | Diuji end-to-end. |
| Pembayaran Transfer & E-Wallet | **DONE** (demo & admin-config) | |
| Tracking + riwayat status | **DONE** | |
| Admin: dasbor, CRUD, stok per varian, cakupan demo/nyata | **DONE** | CRUD produk diuji (create/edit/hapus). |
| Admin "didesain ulang seluruhnya" | **PARTIAL** | Lihat A.3. |
| Keamanan (CSRF, upload, IDOR, SQLi/XSS) | **DONE** | Diuji; lihat laporan. |
| Callback pembayaran tervalidasi | **BLOCKED** | Tidak ada callback gateway aktif tanpa kredensial gateway. |
| Uji MySQL 8, Apache+XAMPP Windows asli | **BLOCKED** | Diuji dengan PHP built-in server + MariaDB; `.htaccess` tidak dieksekusi. Perlu uji pada XAMPP Anda. |
