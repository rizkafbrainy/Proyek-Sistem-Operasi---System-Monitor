# Dokumentasi teknis
1. `export LC_ALL=C` menstabilkan bahasa output perintah. `umask 027` membatasi izin file baru.
2. Variabel lingkungan memberi nilai default dan divalidasi dengan regex serta batas angka.
3. `command -v` memeriksa dependensi; log bernama sesuai tanggal mulai. Skrip menolak symlink atau file yang bukan milik pengguna, lalu menetapkan izin 640.
4. `vmstat 1 2` mengukur CPU selama satu detik; awk mencari kolom id dan menghitung 100-idle dari sampel terakhir.
5. `free` menyediakan total dan available; RAM = (total-available)/total × 100, dibulatkan.
6. `df -P /` mengukur persentase penggunaan filesystem root, bukan semua disk.
7. `date` memberi timestamp; `tee -a` menampilkan dan menambah baris ke log.
8. `if` membandingkan setiap metrik dengan ambangnya. Semua metrik diperiksa secara terpisah.
9. `sleep` menunda siklus, `wait` menunggu proses sleep; `trap` menangani SIGINT/SIGTERM.
10. Batasan: tidak ada locking, rotasi, atau proteksi race condition yang menyeluruh; gunakan direktori tepercaya, satu instance, tanpa sudo.

Uji otomatis mengganti output tiga perintah dengan mock. Ini menguji parsing dan logika peringatan, bukan akurasi pengukuran hardware VM. Pengukuran nyata perlu diuji terpisah.
