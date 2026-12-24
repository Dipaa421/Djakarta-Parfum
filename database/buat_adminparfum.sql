-- Djakarta Parfum: buat/reset akun Super Admin awal.
-- Jalankan pada database db_parfum melalui phpMyAdmin > SQL.
-- Username: AdminParfum
-- Password awal: pwAdmin 123
-- Password disimpan sebagai hash, bukan teks biasa.
-- Aman dijalankan ulang; jika username sudah ada, password/role/status dipulihkan.

SET NAMES utf8mb4;
INSERT INTO `admin` (`username`,`password`,`nama_lengkap`,`email`,`role`,`status`,`failed_logins`,`locked_until`)
VALUES ('AdminParfum', '$2y$10$hBQqjgjhEr3eKyFRSi7EV.lPJNQdEfz4OqjcxuLobohJRyXjXxU5i', 'Admin Djakarta Parfum', NULL, 'super_admin', 'aktif', 0, NULL)
ON DUPLICATE KEY UPDATE
  `password` = VALUES(`password`),
  `nama_lengkap` = VALUES(`nama_lengkap`),
  `role` = 'super_admin',
  `status` = 'aktif',
  `failed_logins` = 0,
  `locked_until` = NULL;
