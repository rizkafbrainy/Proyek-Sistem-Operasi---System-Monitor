# Proposal dan Desain Proyek
## 1. Identitas
Judul: Implementasi System Monitor Berbasis Bash pada Linux untuk Pemantauan Sumber Daya dan Peringatan Dini.
Mata kuliah: Sistem Operasi (TIK103), D4 RKS PNJ, Kelas 1B.
Kelompok, nama/NIM/peran dan URL repositori: isi sesuai data kelompok.

## 2. Latar belakang
CPU yang sibuk, RAM yang terbatas dan disk yang hampir penuh dapat menghambat layanan. Administrator membutuhkan pemantauan berkala dan riwayat kondisi agar dapat mengambil tindakan sebelum gangguan memburuk.

## 3. Tujuan dan batasan
Membaca CPU, RAM, disk, mencatat timestamp dan memberi peringatan. Bash pada Linux lokal, partisi root, terminal, tanpa dashboard atau monitoring jarak jauh.

## 4. Pemetaan konsep SO
- Proses/CPU: vmstat membaca statistik aktivitas CPU.
- Memori: free membaca total dan available RAM.
- Sistem berkas: df membaca penggunaan partisi; tee -a menambah log.
- Izin: umask 027, chmod 640 dan pemeriksaan awal symlink.
- Sinyal dan proses: trap INT/TERM, sleep dan wait.
- Sinkronisasi: flock merupakan rencana lanjutan, belum diterapkan.

## 5. Prioritas
Must have: CPU, RAM, disk berkala dan tampilan timestamp. Should have: log, peringatan, konfigurasi, izin log. Could have: flock, rotasi log, grafik. Validasi dan penanganan sinyal juga tersedia pada prototipe.

## 6. Desain
Mulai → validasi konfigurasi → siapkan log → baca metrik → tampilkan dan catat timestamp → cek masing-masing ambang → catat peringatan jika lebih besar → sleep → ulangi. SIGINT/SIGTERM menghentikan program.

Format: `2026-12-10 18:30:00 cpu=12% mem=45% disk=60%` (contoh ilustratif). Default: CPU 80%, RAM 80%, disk 90%, jeda 5 detik setelah pembacaan. Struktur repositori: src, tests, docs, README, CHANGELOG.

## 7. Rencana pengujian
Kondisi normal, peringatan CPU/RAM/disk (turunkan batas atau gunakan mock), izin log, penghentian, input tidak valid, symlink. Uji nyata di VM dan catat hasil aktual.

## 8. Jadwal
Pertemuan 12: proposal dan MVP. Pertemuan 13–14: pengembangan, pengujian dan dokumentasi. Pertemuan 15: verifikasi, demo, laporan akhir. Ini jadwal rencana berdasarkan materi dosen, bukan riwayat aktual; kelompok perlu mencatat realisasi sebenarnya.

## 9. Risiko dan mitigasi
Log membesar: hentikan berkala dan arsipkan manual; rotasi otomatis belum ada. Konflik penulisan: satu instance per direktori. Perbedaan distro: uji di VM yang sama. Beban uji: gunakan mock/ambang rendah. Kontribusi tidak merata: bagi verifikasi, dokumentasi, presentasi dan commit nyata. AI: pahami dan uji semua kode.

## 10. Referensi
Materi Ajar Pertemuan 12 — Proyek Sistem Operasi; manual Linux vmstat/free/df/bash. Bantuan AI digunakan dalam penyusunan draf dan kode.
