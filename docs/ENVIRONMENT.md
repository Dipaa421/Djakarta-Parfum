# Pengaturan Environment

Urutan prioritas: **variabel lingkungan** > `includes/config.local.php` > `includes/config.php` (bawaan XAMPP).

| Kunci | Variabel lingkungan | Bawaan | Keterangan |
|---|---|---|---|
| `db_host` | `HC_DB_HOST` | `localhost` | |
| `db_name` | `HC_DB_NAME` | `db_parfum` | |
| `db_user` | `HC_DB_USER` | `root` | |
| `db_pass` | `HC_DB_PASS` | *(kosong)* | |
| `env` | `DP_ENV` | `development` | `production` ⇒ data DEMO disembunyikan dari dasbor/laporan, pembayaran demo mati, badge "MODE DEMO" hilang |
| `demo_payment` | — | `true` | aktif hanya jika `env` ≠ production |

## Development vs Production
| | development | production |
|---|---|---|
| Data demo | tampil (badge DATA DEMO) | tidak ikut laporan/dasbor (cakupan dipaksa "real") |
| Pembayaran demo & simulasi | aktif | nonaktif |
| Pesanan baru | ditandai `is_demo=1` | `is_demo=0` |
| Rekening/e-wallet | contoh fiktif | hanya metode yang diaktifkan admin (Admin → Metode Pembayaran) |

## Rahasia & kredensial
* Jangan menaruh kredensial produksi/secret payment gateway di kode atau repositori; gunakan `config.local.php` (diabaikan git) atau variabel lingkungan.
* Integrasi Midtrans/Xendit dari proyek asal **tidak diubah dan tidak diuji** (tidak ada kredensial gateway).
