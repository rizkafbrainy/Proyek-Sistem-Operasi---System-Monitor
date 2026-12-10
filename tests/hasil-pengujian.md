
# Hasil Pengujian System Monitor

## Lingkungan Pengujian

- Kelompok: 6
- Kelas: RKS 1B
- Sistem operasi: Ubuntu
- Virtualisasi: VMware Workstation
- Tanggal: 10 Desember 2026

## Pengujian Manual

| Skenario | Hasil Aktual | Status |
|---|---|---|
| Monitoring CPU | 3–44% pada kondisi normal | PASS |
| Monitoring RAM | 26% | PASS |
| Monitoring disk | 57% | PASS |
| Peringatan CPU, RAM, disk | Muncul pada ambang 1% | PASS |
| Penyimpanan log | Data dan timestamp tersimpan | PASS |
| Izin akses log | 640 | PASS |
| Penghentian Ctrl+C | Program berhenti | PASS |

## Pengujian Otomatis

| No. | Skenario | Status |
|---|---|---|
| 1 | Data normal dan timestamp | PASS |
| 2 | Izin log 640 | PASS |
| 3 | Peringatan CPU tinggi | PASS |
| 4 | Peringatan memori tinggi | PASS |
| 5 | Peringatan disk hampir penuh | PASS |
| 6 | Penghentian SIGTERM | PASS |
| 7 | Validasi interval | PASS |
| 8 | Penolakan symlink | PASS |

## Kendala dan Solusi

Pengujian otomatis sempat gagal karena skrip belum memiliki izin eksekusi. Kendala diatasi menggunakan:

chmod +x src/sysmon.sh tests/run_all.sh

## Kesimpulan

Seluruh fitur utama berhasil dijalankan pada VM kelompok. Delapan dari delapan pemeriksaan otomatis dinyatakan lulus pada pukul 20.17 WIB.

Pengujian otomatis menggunakan data tiruan, sedangkan pengujian manual menggunakan data sumber daya asli dari VM Ubuntu.
