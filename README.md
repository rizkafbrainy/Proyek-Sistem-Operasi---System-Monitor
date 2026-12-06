# System Monitor Sederhana

Proyek Kelompok 6 - Sistem Monitor · Mata Kuliah Sistem Operasi (TIK103)
D4 Rekayasa Keamanan Siber, Politeknik Negeri Jakarta · Kelas RKS 1B

Skrip Bash yang memantau penggunaan **CPU, memori (RAM), dan disk** pada Linux secara berkala, mencatat hasilnya ke berkas log berstempel waktu, dan memberi **peringatan** ketika penggunaan melewati ambang batas.

## Latar Belakang

Administrator sistem sering baru menyadari server kehabisan sumber daya setelah server bermasalah. Skrip ini menjadi "dashboard" sederhana: tiap beberapa detik ia mengecek kondisi sistem, menyimpan riwayatnya, dan memberi tanda jika ada yang hampir habis.

## Fitur

- Membaca penggunaan CPU, memori, dan disk secara berkala
- Menampilkan hasil di terminal sekaligus menyimpannya ke berkas log
- Setiap baris log memiliki stempel waktu
- Peringatan otomatis jika CPU, memori, atau disk melewati ambang batas
- Ambang batas dan interval dapat diubah tanpa mengedit skrip
- Izin berkas log diatur otomatis (`640`)

## Prasyarat

- Linux (diuji pada [nama distro dan versi, misalnya Ubuntu] di mesin virtual)
- Bash
- Perintah bawaan Linux: `vmstat`, `free`, `df`, `awk` (umumnya sudah terpasang)

> Skrip ini tidak berjalan di Windows (CMD/PowerShell). Gunakan mesin virtual Linux atau WSL.

## Instalasi

```bash
git clone https://github.com/rizkafbrainy/Proyek-Sistem-Operasi---System-Monitor.git
cd Proyek-Sistem-Operasi---System-Monitor
chmod +x src/sysmon.sh
```

## Cara Menjalankan

Jalankan dari folder tempat Anda ingin file log dibuat:

```bash
./src/sysmon.sh
```

Tekan **Ctrl+C** untuk menghentikan. Untuk menjalankan di latar belakang:

```bash
./src/sysmon.sh > /dev/null &
```

Lihat log:

```bash
cat sysmon_*.log
```

## Pengaturan

Pengaturan dapat diubah dengan menuliskannya di depan perintah:

```bash
CPU_LIMIT=60 INTERVAL=2 ./src/sysmon.sh
```

| Variabel | Fungsi | Nilai bawaan |
|---|---|---|
| `INTERVAL` | Jeda antar pembacaan (detik) | 5 |
| `CPU_LIMIT` | Batas peringatan CPU (%) | 80 |
| `MEM_LIMIT` | Batas peringatan memori (%) | 80 |
| `DISK_LIMIT` | Batas peringatan disk (%) | 90 |

## Contoh Keluaran

```
System Monitor berjalan (interval 5s). Tekan Ctrl+C untuk berhenti.
2026-11-20 14:30:05 cpu=12% mem=45% disk=40%
2026-11-20 14:30:11 cpu=91% mem=46% disk=40%
2026-11-20 14:30:11 PERINGATAN: CPU tinggi (91%, batas 80%)
```

Nama log mengikuti tanggal saat skrip dimulai, misalnya `sysmon_2026-11-20.log`.

## Struktur Repositori

```
.
├── README.md
├── CHANGELOG.md
├── src/
│   └── sysmon.sh     (skrip pemantau)
├── tests/
│   └── hasil-pengujian.md
└── docs/             (proposal dan diagram)
```

## Konsep Sistem Operasi yang Diterapkan

| Konsep | Penerapan |
|---|---|
| Manajemen proses dan CPU | Pembacaan penggunaan CPU lewat `vmstat` |
| Manajemen memori | Pembacaan penggunaan RAM lewat `free` |
| Sistem berkas | Pembacaan disk lewat `df`, penulisan log dengan `tee -a` dan `>>` |
| Izin akses dan keamanan | Izin berkas log diatur dengan `chmod 640` |
| Proses background | Skrip berjalan terus-menerus dan dapat dijalankan dengan `&` |
| System call | Data dibaca dari kernel melalui perintah sistem |

## Pengujian

Skenario dan hasil pengujian ada di [tests/hasil-pengujian.md](tests/hasil-pengujian.md).

## Keterbatasan

- Hanya memantau satu mesin (lokal) dan partisi utama (`/`)
- Nama log ditentukan saat skrip dimulai, jadi tidak berganti otomatis jika melewati tengah malam
- Belum ada penguncian berkas (`flock`) jika beberapa proses menulis ke log yang sama
- Belum ada grafik, notifikasi email, atau antarmuka web

## Anggota Kelompok

| Nama | NIM | Peran |
|---|---|---|
| [Nama] | [NIM] | Ketua |
| Benedictus Marvel Abeta | 2607441019 | Pengembang inti |
| [Nama] | [NIM] | Penguji (QA) |
| Rizka Fadillah Brainy | 2607441046 | Dokumentator |

## Referensi

- Silberschatz, Galvin & Gagne (2021). *Operating System Concepts*. Wiley.
- Stallings (2018). *Operating Systems: Internals and Design Principles*. Pearson.
- Kerangka awal skrip dari materi ajar Pertemuan 12 (dikembangkan dan dimodifikasi oleh kelompok).
