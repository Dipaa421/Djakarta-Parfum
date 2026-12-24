# Laporan Pengujian

Lingkungan: PHP 8.3.6 (built-in server), MariaDB 10.11, Chromium 158 (Playwright), data dari `djakarta_parfum_install.sql` + `seed_djakarta_parfum.sql` + `seed_demo.sql` pada database `db_parfum` bersih. **Belum diuji:** MySQL 8, Apache/XAMPP Windows, gateway pembayaran sungguhan.

| # | Uji | Hasil |
|---|---|---|
| 1 | `php -l` seluruh 134 berkas PHP | 0 galat |
| 2 | Crawl 111 halaman (45 tamu + produk 1–35, 11 pelanggan, 32 admin) dengan Chromium: galat PHP/SQL, galat JS/console, gambar rusak | 0 galat PHP/SQL, 0 galat JS, 0 gambar rusak (satu "console 404" hanya pada `404.php`, memang 404) |
| 3 | `tools/check_images.php` (DB + manifest) | OK, semua gambar ada |
| 4 | UI interaktif (20 cek): slider, dropdown kategori, search, filter pria+refill, aroma→katalog, brand→koleksi, harga berubah Alcohol vs Non-Alcohol & ukuran, keranjang tamu, favorit→login, keranjang terbawa, voucher AJAX, order→bayar QRIS, simulasi Lunas, halaman favorit, menu mobile | 20/20 lulus |
| 5 | Overflow horizontal pada 360/390/768 px untuk 12 halaman | tidak ada |
| 6 | **Transaksi lengkap**: produk → varian refill 30 ml Alcohol ×3 → keranjang → checkout (alamat tersimpan, Transfer BCA DEMO) → bayar demo "Berhasil" → admin: Diproses → Siap Diantar → Dikirim → Selesai → tracking pelanggan | Lulus. Stok varian 1200 → 1110 ml (−90 ml = 3×30) **sekali saja** sepanjang siklus; mutasi stok tercatat 1 baris; riwayat status lengkap |
| 7 | Pembatalan pesanan Menunggu oleh pelanggan (UI) mengembalikan stok | Lulus: mutasi `pesanan:-2` lalu `batal:+2` (sekali), pembayaran menjadi Gagal |
| 8 | Admin tidak dapat memproses pesanan non-COD yang belum Lunas | Lulus (guard `payAssertOrderCanProceed` kini dipanggil; sebelumnya tidak) |
| 9 | Validasi server: produk bervarian tanpa varian, varian milik produk lain, melebihi stok, stok 0, harga dari browser | Semua ditolak/diabaikan |
| 10 | Keamanan: admin tanpa login, pelanggan di `/admin`, halaman akun tanpa login, IDOR pesanan & alamat orang lain, CSRF (alamat, keranjang), SQLi pada `q`/`sort`/`id`, XSS pada `q` | Semua aman |
| 11 | Upload: `.php` berkedok jpg, `.php.jpg`, SVG ditolak; JPG valid diterima, nama diacak | Lulus |
| 12 | CRUD produk admin: buat (2 varian refill, brand, aroma, audience), tampil publik dengan Alcohol/Non-Alcohol, edit (harga/aktif varian), hapus | Lulus |
| 13 | `clear_demo.php`: hapus semua demo; 1 produk/pesanan/pelanggan "nyata" buatan uji tetap ada; trigger audit terpasang kembali; seed dapat dijalankan ulang | Lulus |
| 14 | Migrasi SQL pada skema lama (2× berturut-turut) + boot aplikasi | Lulus (idempoten) |
| 15 | Seed idempoten (jalankan `seed_demo.sql` 2×) | Tidak menggandakan data |

## Bug yang ditemukan & diperbaiki selama pengujian
* Produk **baru** dari admin menyimpan varian/atribut ke produk yang salah (memakai `lastInsertId()` setelah baris log): diperbaiki.
* Guard pembayaran tidak dipanggil saat admin mengubah status: diperbaiki.
* Checkout JS memanggil `DP` sebelum `dp.js` (defer) termuat: diperbaiki.
* Header mobile melebihi lebar layar: diperbaiki.
* Tombol/teks `<a>` tertimpa warna tautan: diperbaiki.
* `admin/metode_pembayaran.php` fatal (fungsi belum di-include): diperbaiki.
* `cart_action.php` tanpa CSRF: kini wajib token.
