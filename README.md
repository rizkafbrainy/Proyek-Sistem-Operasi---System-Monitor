
# System Monitor

![Shell](https://img.shields.io/badge/Shell-Bash-4EAA25?style=flat-square&logo=gnubash&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Linux%20(Ubuntu)-E95420?style=flat-square&logo=ubuntu&logoColor=white)
![Tests](https://img.shields.io/badge/Tests-8%2F8%20Passed-brightgreen?style=flat-square)
![Course](https://img.shields.io/badge/TIK103-Sistem%20Operasi-blue?style=flat-square)
![Group](https://img.shields.io/badge/Kelompok-06-purple?style=flat-square)

**Linux Resource Monitoring & Early Warning System**

Proyek Kelompok 6 — RKS 1B  
D4 Rekayasa Keamanan Siber  
Politeknik Negeri Jakarta

---

## 📖 Tentang Proyek

System Monitor merupakan program berbasis Bash yang dirancang untuk memantau penggunaan sumber daya sistem operasi Linux, meliputi CPU, memori (RAM), dan disk secara berkala.

Program mencatat hasil pemantauan ke dalam berkas log berstempel waktu serta memberikan peringatan otomatis apabila penggunaan sumber daya melebihi ambang batas yang telah ditentukan.

## 🎯 Latar Belakang

Administrator sistem sering kali baru mengetahui adanya penggunaan sumber daya yang berlebihan setelah komputer atau server mengalami gangguan.

System Monitor dikembangkan sebagai solusi sederhana untuk membantu pengguna memantau kondisi sistem, menyimpan riwayat penggunaan sumber daya, dan mendeteksi potensi gangguan lebih awal.

## 🚀 Fitur Utama

| Fitur | Deskripsi |
|---|---|
| CPU Monitoring | Memantau persentase penggunaan CPU |
| Memory Monitoring | Memantau penggunaan RAM |
| Disk Monitoring | Memantau penggunaan disk partisi root |
| Automatic Logging | Menyimpan hasil pemantauan secara otomatis |
| Timestamp | Mencatat tanggal dan waktu pemantauan |
| Threshold Warning | Memberikan peringatan ketika ambang batas terlampaui |
| Configurable Monitoring | Mengatur interval dan ambang batas |
| File Access Security | Mengatur izin berkas log menjadi 640 |
| Input Validation | Memvalidasi nilai konfigurasi |
| Symlink Protection | Menolak berkas log berupa symbolic link |
| Signal Handling | Menangani penghentian melalui SIGINT dan SIGTERM |
| Automated Testing | Menyediakan delapan pemeriksaan otomatis |

## ⚙️ Prasyarat

- Linux (Ubuntu atau distribusi Linux yang kompatibel)
- Bash
- Git
- Utilitas `vmstat`, `free`, `df`, dan `awk`
- VMware Workstation atau mesin virtual lainnya jika diperlukan

> Program tidak berjalan langsung melalui CMD atau PowerShell Windows. Gunakan Linux, mesin virtual Linux, atau WSL.

## 📥 Instalasi

Clone repository:

```bash
git clone https://github.com/rizkafbrainy/Proyek-Sistem-Operasi---System-Monitor.git
```

Masuk ke direktori proyek:

```bash
cd Proyek-Sistem-Operasi---System-Monitor
```

Pastikan skrip memiliki izin eksekusi:

```bash
chmod +x src/sysmon.sh tests/run_all.sh
```

## 💻 Cara Menjalankan

Jalankan System Monitor:

```bash
bash src/sysmon.sh
```

Tekan `Ctrl+C` untuk menghentikan pemantauan.

Untuk menjalankan program di latar belakang:

```bash
bash src/sysmon.sh > /dev/null &
```

Untuk menghentikannya dari terminal yang sama:

```bash
kill %1
```

Untuk melihat isi berkas log:

```bash
cat sysmon_*.log
```

Untuk memeriksa izin berkas log:

```bash
ls -l sysmon_*.log
```

## 🔧 Konfigurasi

| Variabel | Fungsi | Nilai Bawaan |
|---|---|---:|
| `INTERVAL` | Jeda setelah pembacaan | 5 detik |
| `CPU_LIMIT` | Ambang batas CPU | 80% |
| `MEM_LIMIT` | Ambang batas RAM | 80% |
| `DISK_LIMIT` | Ambang batas disk | 90% |

Contoh mengubah konfigurasi:

```bash
CPU_LIMIT=60 INTERVAL=2 bash src/sysmon.sh
```

Interval menerima bilangan bulat 1–3600 detik. Ambang batas menerima bilangan bulat 1–100 persen.

Peringatan muncul apabila nilai penggunaan sumber daya lebih besar dari ambang batas.

Pengambilan data CPU membutuhkan sekitar satu detik tambahan sehingga siklus pemantauan normal berlangsung sekitar enam detik.

## 📊 Contoh Keluaran

Berikut adalah contoh hasil pengujian pada mesin virtual Ubuntu tanggal 10 Desember 2026:

```text
2026-12-10 19:50:19 cpu=44% mem=26% disk=57%
2026-12-10 19:50:25 cpu=6% mem=26% disk=57%
2026-12-10 19:50:32 cpu=3% mem=26% disk=57%
```

Nama berkas log mengikuti tanggal saat program dimulai.

```text
sysmon_2026-12-10.log
```

## ⚠️ Demonstrasi Peringatan

Untuk menguji fitur peringatan tanpa membebani sistem, ambang batas dapat diturunkan sementara menjadi 1%.

```bash
CPU_LIMIT=1 MEM_LIMIT=1 DISK_LIMIT=1 INTERVAL=2 bash src/sysmon.sh
```

Contoh hasil pengujian:

```text
2026-12-10 19:57:00 cpu=9% mem=26% disk=57%
2026-12-10 19:57:00 PERINGATAN: CPU tinggi (9%, batas 1%)
2026-12-10 19:57:00 PERINGATAN: Memori tinggi (26%, batas 1%)
2026-12-10 19:57:00 PERINGATAN: Disk hampir penuh (57%, batas 1%)
```

## 🔒 Keamanan Sistem

System Monitor menerapkan pengaturan izin berkas log menggunakan `umask 027` dan `chmod 640`.

| Pengguna | Hak Akses |
|---|---|
| Owner | Read & Write |
| Group | Read |
| Others | Tidak memiliki akses |

Program juga melakukan validasi konfigurasi dan pemeriksaan symbolic link sebelum menggunakan berkas log.

Pemeriksaan tersebut membantu mengurangi risiko penulisan ke berkas yang tidak semestinya, tetapi bukan jaminan keamanan terhadap seluruh kemungkinan serangan.

## 🧪 Pengujian

Jalankan pengujian otomatis:

```bash
bash tests/run_all.sh
```

### Hasil Pengujian

**Lingkungan:** Ubuntu — VMware Workstation  
**Tanggal:** 10 Desember 2026

| No. | Skenario Pengujian | Status |
|---|---|---|
| 1 | Data normal dan timestamp | ✅ PASS |
| 2 | Izin log 640 | ✅ PASS |
| 3 | Peringatan CPU tinggi | ✅ PASS |
| 4 | Peringatan memori tinggi | ✅ PASS |
| 5 | Peringatan disk hampir penuh | ✅ PASS |
| 6 | Penghentian SIGTERM | ✅ PASS |
| 7 | Validasi interval | ✅ PASS |
| 8 | Penolakan symlink | ✅ PASS |

**Hasil akhir: 8 dari 8 pemeriksaan otomatis berhasil (100%).**

Pengujian otomatis menggunakan data tiruan untuk memeriksa logika program. Pengujian manual dengan data sumber daya asli juga telah dilakukan pada mesin virtual Ubuntu.

Dokumentasi pengujian: [Hasil Pengujian](tests/hasil-pengujian.md).

## 📂 Struktur Repository

```text
Proyek-Sistem-Operasi---System-Monitor/
├── docs/
│   ├── PROPOSAL.md
│   └── DOKUMENTASI-TEKNIS.md
├── src/
│   └── sysmon.sh
├── tests/
│   ├── hasil-pengujian.md
│   └── run_all.sh
├── .gitignore
├── CHANGELOG.md
└── README.md
```

## 🧠 Konsep Sistem Operasi

| Konsep | Implementasi |
|---|---|
| Manajemen proses dan CPU | Menggunakan `vmstat` |
| Manajemen memori | Menggunakan `free` |
| Sistem berkas | Menggunakan `df` dan `tee -a` |
| Keamanan sistem operasi | Menggunakan `chmod`, `umask`, dan pemeriksaan symlink |
| Proses background | Menjalankan proses menggunakan `&` |
| Penanganan sinyal | Menggunakan `trap` untuk SIGINT dan SIGTERM |
| System call | Mengakses informasi kernel melalui utilitas sistem |

## 📚 Dokumentasi

- [Proposal dan Desain Proyek](docs/PROPOSAL.md)
- [Dokumentasi Teknis](docs/DOKUMENTASI-TEKNIS.md)
- [Hasil Pengujian](tests/hasil-pengujian.md)
- [Riwayat Perubahan](CHANGELOG.md)
- [Source Code](src/sysmon.sh)

## 📌 Keterbatasan

- Hanya memantau satu mesin lokal.
- Pemantauan disk terbatas pada partisi root (`/`).
- Belum memiliki antarmuka grafis atau web.
- Belum memiliki rotasi log otomatis.
- Belum menerapkan penguncian berkas menggunakan `flock`.
- Disarankan menjalankan satu instance program per direktori.

## 👥 Anggota Kelompok

**Kelompok 6 — RKS 1B**

| Nama | NIM | Peran |
|---|---|---|
| Naveed Putra Abitama | 2607441026 | Ketua |
| Benedictus Marvel Abeta | 2607441019 | Pengembang inti |
| Muhammad Adnan Al Malik | 2607441023 | Penguji (QA) |
| Rizka Fadillah Brainy | 2607441046 | Dokumentator |

## 📑 Referensi

- Silberschatz, Galvin & Gagne. *Operating System Concepts*. Wiley.
- Stallings. *Operating Systems: Internals and Design Principles*. Pearson.
- Materi Ajar Pertemuan 12 — Proyek Sistem Operasi (TIK103).
- Dokumentasi manual Linux: `man vmstat`, `man free`, `man df`, dan `man bash`.

Penyusunan draf dan implementasi program dibantu oleh AI. Anggota kelompok bertanggung jawab dalam pengujian, pemahaman program, dan dokumentasi kontribusi aktual.

---

**System Monitor — Kelompok 6**

D4 Rekayasa Keamanan Siber  
Politeknik Negeri Jakarta © 2026

