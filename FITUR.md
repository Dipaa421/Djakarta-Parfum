# Daftar Fitur — Selesai & Belum

## Selesai (diuji)
**Public:** beranda 15 section (hero slider, keunggulan, kategori bergambar + jumlah, koleksi aroma, brand, best seller, new arrival, koleksi pria/wanita, refill, botol, promo, testimoni dinamis, tentang) · navbar konsisten + dropdown kategori + search · katalog (search, kategori, cocok-untuk, format, brand, aroma, koleksi, konsentrasi, harga, promo, sorting, pagination, empty state) · detail produk (galeri, varian dinamis, harga/stok/SKU per varian, tester, ulasan, terkait) · Koleksi Aroma (13) · Brand (listing + detail) · Promo · Tentang/Kontak/FAQ/S&K/Privasi/Blog · 404.
**Pelanggan:** register, login/logout (generik, throttle, redirect aman), profil + ubah password, **buku alamat multi**, favorit, keranjang (tamu→akun, per varian), checkout (alamat tersimpan/baru, pickup/delivery, voucher, ongkir, diskon, total, QRIS/Transfer/E-Wallet/COD), halaman bayar + **mode pembayaran DEMO** (simulasi), riwayat, detail pesanan, batalkan pesanan (stok kembali), beli lagi, tracking + riwayat status.
**Admin:** login terpisah + RBAC, dasbor (KPI, pembayaran menunggu, grafik, penjualan per kategori, stok menipis, produk terlaris, **cakupan demo/nyata**), produk (CRUD, galeri, brand, kategori, audience, aroma, koleksi, label, promo, **varian/SKU**), Brand & Aroma & Koleksi (unggah gambar), kategori, **stok per varian (ml/pcs) + riwayat**, pesanan (alur status, guard pembayaran), pembayaran, pengiriman, voucher, promo, pelanggan, favorit, testimoni/ulasan, laporan, pengaturan toko & pembayaran, blog, pesan kontak, pengembalian, pengguna admin.
**Teknis:** database `db_parfum` · config development/production · tanpa CDN · data demo bertanda `is_demo` + pembersih · migrasi idempoten · manifest & pemeriksa gambar.

## Belum / terbatas (lihat `docs/QA-CHECKLIST.md`)
* Gambar = ilustrasi prosedural, bukan foto/AI; foto produk asli per SKU belum ada.
* Gateway Midtrans/Xendit & callback: tidak diuji (butuh kredensial). QRIS dinamis memakai konfigurasi yang ada.
* Halaman bayar-sukses/struk/notifikasi/retur/ulasan & ±30 halaman admin sekunder masih tata letak lama (di-skin, berfungsi).
* Uji MySQL 8 & XAMPP Windows asli belum dilakukan di lingkungan pembuatan.
* Teks hukum (S&K, Privasi) templat.
