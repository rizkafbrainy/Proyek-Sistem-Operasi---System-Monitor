
# Changelog

Seluruh perubahan penting dalam proyek System Monitor dicatat dalam dokumen ini.

## [Unreleased] — 2026-12-10

### Ditambahkan

- Monitoring penggunaan CPU, RAM, dan disk secara berkala.
- Penyimpanan log otomatis dengan timestamp.
- Peringatan penggunaan sumber daya berdasarkan ambang batas.
- Konfigurasi interval dan ambang batas melalui variabel lingkungan.
- Validasi input konfigurasi.
- Pengaturan izin akses file log menjadi 640.
- Pemeriksaan symbolic link.
- Penanganan sinyal SIGINT dan SIGTERM.
- Delapan pemeriksaan otomatis dengan data tiruan.
- README, proposal, dan dokumentasi teknis.

### Diperbaiki

- Merapikan struktur direktori repository.
- Menghapus direktori proyek yang duplikat.
- Menambahkan izin eksekusi pada `sysmon.sh` dan `run_all.sh`.
- Memperbarui tampilan README dan dokumentasi penggunaan program.

### Verifikasi Awal

- Delapan pemeriksaan otomatis lulus di lingkungan Linux dengan bantuan AI.
- Dua sampel pemantauan nyata berhasil dicatat pada lingkungan tersebut.

### Verifikasi VM Kelompok

Pengujian dilakukan pada Ubuntu melalui VMware Workstation, 10 Desember 2026.

- Monitoring CPU, RAM, dan disk berhasil.
- Peringatan ambang batas berhasil ditampilkan.
- Penyimpanan log dan timestamp berhasil.
- Izin akses file log 640 berhasil diverifikasi.
- Penghentian program menggunakan Ctrl+C berhasil.
- Seluruh delapan pemeriksaan otomatis lulus (8/8 PASS).
- Perubahan izin eksekusi berhasil dikirim ke GitHub.

### Keterbatasan

- Belum tersedia antarmuka grafis atau web.
- Belum tersedia rotasi log otomatis.
- Belum menerapkan penguncian file menggunakan flock.

---

Kelompok 6 — RKS 1B
D4 Rekayasa Keamanan Siber
Politeknik Negeri Jakarta

