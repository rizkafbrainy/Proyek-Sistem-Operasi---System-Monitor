
# Proposal dan Desain Proyek System Monitor

## 1. Identitas Kelompok dan Judul

**Judul:** Implementasi System Monitor Berbasis Bash pada Linux untuk Pemantauan Sumber Daya dan Peringatan Dini

**Mata Kuliah:** Sistem Operasi (TIK103)

**Kelompok:** 6

**Kelas:** RKS 1B

**Program Studi:** D4 Rekayasa Keamanan Siber

**Institusi:** Politeknik Negeri Jakarta

**Repository:** https://github.com/rizkafbrainy/Proyek-Sistem-Operasi---System-Monitor

| Nama | NIM | Peran |
|---|---|---|
| Naveed Putra Abitama | 2607441026 | Ketua |
| Benedictus Marvel Abeta | 2607441019 | Pengembang inti |
| Muhammad Adnan Malik | 2607441023 | Penguji (QA) |
| Rizka Fadillah Brainy | 2607441046 | Dokumentator |

## 2. Latar Belakang

Komputer dan server memiliki sumber daya yang terbatas, seperti CPU, memori (RAM), dan ruang penyimpanan. Penggunaan sumber daya yang berlebihan dapat menyebabkan penurunan performa dan gangguan pada sistem.

Oleh karena itu, diperlukan sistem pemantauan yang mampu membaca penggunaan sumber daya secara berkala, menyimpan riwayat pemantauan, dan memberikan peringatan ketika penggunaan melebihi ambang batas.

System Monitor dikembangkan menggunakan Bash pada Linux sebagai solusi sederhana untuk membantu pengguna dan administrator memantau kondisi sistem.

## 3. Tujuan dan Batasan

### Tujuan

- Memantau penggunaan CPU, RAM, dan disk secara berkala.
- Menyimpan hasil pemantauan dalam berkas log berstempel waktu.
- Memberikan peringatan berdasarkan ambang batas.
- Menerapkan konsep manajemen proses, memori, sistem berkas, dan keamanan sistem operasi.
- Melakukan pengujian terhadap fungsi program.

### Batasan

- Menggunakan bahasa scripting Bash.
- Berjalan pada Linux Ubuntu melalui VMware Workstation.
- Menggunakan antarmuka terminal.
- Hanya memantau satu mesin lokal.
- Pemantauan disk terbatas pada partisi root (/).

## 4. Pemetaan Konsep Sistem Operasi

| Konsep | Implementasi |
|---|---|
| Manajemen proses dan CPU | Pembacaan penggunaan CPU menggunakan vmstat |
| Manajemen memori | Pembacaan penggunaan RAM menggunakan free |
| Sistem berkas | Pembacaan penggunaan disk menggunakan df dan penyimpanan log |
| Keamanan sistem operasi | Pengaturan izin log 640 dan pemeriksaan symlink |
| Proses background | Menjalankan program di latar belakang menggunakan & |
| Penanganan sinyal | Menggunakan trap untuk SIGINT dan SIGTERM |
| System call | Mengakses informasi kernel melalui utilitas Linux |

## 5. Prioritas Fitur (MVP)

| Prioritas | Fitur |
|---|---|
| Must have | Monitoring CPU, RAM, dan disk |
| Must have | Pemantauan berkala dan timestamp |
| Should have | Penyimpanan log otomatis |
| Should have | Peringatan ambang batas |
| Should have | Konfigurasi interval dan ambang batas |
| Should have | Pengaturan izin akses log |
| Could have | Validasi input dan pemeriksaan symlink |
| Could have | Penanganan sinyal |
| Could have | Pengujian otomatis |
| Could have | Grafik dan rotasi log |

Grafik dan rotasi log belum diimplementasikan pada versi ini.

## 6. Desain Sistem

### 6.1 Flowchart

```mermaid
flowchart TD
    A([Mulai]) --> B[Inisialisasi konfigurasi]
    B --> C{Konfigurasi valid?}
    C -- Tidak --> D[Tampilkan pesan kesalahan]
    D --> Z([Selesai])
    C -- Ya --> E[Siapkan file log]
    E --> F[Ambil data CPU, RAM, dan disk]
    F --> G[Tampilkan data dan simpan log]
    G --> H{Melebihi ambang batas?}
    H -- Ya --> I[Tampilkan dan simpan peringatan]
    H -- Tidak --> J[Tunggu sesuai interval]
    I --> J
    J --> F
    F -. Sinyal penghentian .-> Z
    J -. Sinyal penghentian .-> Z
```

### 6.2 Konfigurasi Program

| Variabel | Nilai bawaan |
|---|---|
| INTERVAL | 5 detik |
| CPU_LIMIT | 80% |
| MEM_LIMIT | 80% |
| DISK_LIMIT | 90% |

### 6.3 Format Log

Contoh keluaran berdasarkan pengujian aktual:

```text
2026-12-10 19:57:00 cpu=9% mem=26% disk=57%
2026-12-10 19:57:00 PERINGATAN: CPU tinggi (9%, batas 1%)
2026-12-10 19:57:00 PERINGATAN: Memori tinggi (26%, batas 1%)
2026-12-10 19:57:00 PERINGATAN: Disk hampir penuh (57%, batas 1%)
```

Ambang batas 1% digunakan khusus untuk pengujian fitur peringatan.

### 6.4 Struktur Repository

```text
.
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

## 7. Rencana dan Hasil Pengujian

| No. | Skenario | Hasil yang diharapkan | Status |
|---|---|---|---|
| 1 | Kondisi normal | Data dan timestamp tampil | PASS |
| 2 | Izin log | File memiliki izin 640 | PASS |
| 3 | Peringatan CPU | Peringatan CPU muncul | PASS |
| 4 | Peringatan RAM | Peringatan memori muncul | PASS |
| 5 | Peringatan disk | Peringatan disk muncul | PASS |
| 6 | Penghentian SIGTERM | Program berhenti dengan baik | PASS |
| 7 | Validasi interval | Interval tidak valid ditolak | PASS |
| 8 | Pemeriksaan symlink | Log berupa symlink ditolak | PASS |

Pengujian dilakukan pada mesin virtual Ubuntu tanggal 10 Desember 2026.

Seluruh delapan pemeriksaan otomatis berhasil. Pengujian manual menggunakan data sumber daya asli juga berhasil dilakukan.

Dokumentasi lengkap tersedia pada [Hasil Pengujian](../tests/hasil-pengujian.md).

## 8. Jadwal Proyek

| Tahapan | Target kegiatan |
|---|---|
| Pertemuan 12 | Penentuan topik, proposal, desain, dan MVP |
| Pertemuan 13 | Pengembangan monitoring dan pencatatan log |
| Pertemuan 14 | Pengembangan peringatan, keamanan, dan pengujian |
| Pertemuan 15 | Demonstrasi, presentasi, dan pengumpulan laporan |

Jadwal tersebut merupakan rencana tahapan proyek, bukan catatan tanggal penyelesaian aktual.

## 9. Risiko dan Mitigasi

| Risiko | Mitigasi |
|---|---|
| Penggunaan sumber daya berlebihan saat pengujian | Menurunkan ambang batas sementara |
| Skrip gagal dieksekusi | Mengatur izin eksekusi menggunakan chmod +x |
| Akses log oleh pengguna tidak berwenang | Mengatur izin log menjadi 640 |
| Konflik penulisan log | Menjalankan satu instance per direktori |
| Ukuran log terus bertambah | Memeriksa ukuran log secara berkala |
| Anggota belum memahami kode | Mempelajari dan mendemonstrasikan program bersama |

## 10. Referensi

- Silberschatz, A., Galvin, P. B., & Gagne, G. (2018). Operating System Concepts (10th ed.). Wiley. https://os-book.com/OS10/
- Stallings, W. (2018). Operating Systems: Internals and Design Principles (9th ed.). Pearson.
- Materi Ajar Pertemuan 12 — Proyek Sistem Operasi (TIK103).
- Dokumentasi vmstat: https://man7.org/linux/man-pages/man8/vmstat.8.html
- Dokumentasi free: https://man7.org/linux/man-pages/man1/free.1.html
- Dokumentasi df: https://man7.org/linux/man-pages/man1/df.1.html
- Dokumentasi Bash: https://man7.org/linux/man-pages/man1/bash.1.html

Penyusunan dokumen dan implementasi program dibantu oleh AI. Pengujian pada VM dilakukan oleh anggota kelompok.

