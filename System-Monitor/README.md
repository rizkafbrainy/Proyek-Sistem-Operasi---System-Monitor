# System Monitor Sederhana
Proyek Sistem Operasi (TIK103) — D4 Rekayasa Keamanan Siber, Politeknik Negeri Jakarta, Kelas 1B.

Skrip Bash untuk memantau CPU, RAM dan disk partisi `/`, mencatat data bertanggal dan memberi peringatan di terminal dan log.

## Anggota
Isi nama, NIM, dan peran anggota sesuai kontribusi aktual sebelum pengumpulan.

## Prasyarat
Linux (Ubuntu VM disarankan), Bash, procps (vmstat/free), coreutils, awk. Git diperlukan jika menggunakan clone. Tidak berjalan langsung di CMD/PowerShell Windows.

## Menjalankan
Buka terminal di folder proyek. Jalankan:
```bash
bash src/sysmon.sh
```
Tekan Ctrl+C untuk berhenti. Baca log dengan `cat sysmon_*.log`.

## Demo peringatan
```bash
CPU_LIMIT=1 MEM_LIMIT=1 DISK_LIMIT=1 INTERVAL=2 bash src/sysmon.sh
```
Peringatan muncul jika nilai terukur benar-benar lebih besar dari ambang; tidak perlu membebani mesin. Jika tidak muncul pada salah satu metrik, gunakan hasil uji otomatis sebagai demonstrasi logika.

| Pengaturan | Bawaan | Rentang |
|---|---:|---|
| INTERVAL (jeda setelah pembacaan) | 5 detik | 1–3600 |
| CPU_LIMIT | 80% | 1–100 |
| MEM_LIMIT | 80% | 1–100 |
| DISK_LIMIT | 90% | 1–100 |

Pengambilan CPU memerlukan sekitar satu detik, sehingga siklus normal sekitar enam detik. Peringatan memakai operator `>` (bukan `>=`).

## Pengujian
```bash
bash tests/run_all.sh
```
Delapan pemeriksaan otomatis memakai data tiruan untuk kondisi normal dan tinggi; tidak mengubah beban mesin. Uji nyata tetap perlu dilakukan pada VM kelompok. Hasil awal: `tests/hasil-pengujian.md`.

## Struktur
- `src/sysmon.sh`: program utama
- `tests/run_all.sh`: pengujian otomatis
- `tests/hasil-pengujian.md`: hasil awal dan rencana uji VM
- `docs/PROPOSAL.md`: proposal dan desain
- `docs/DOKUMENTASI-TEKNIS.md`: penjelasan kode
- `CHANGELOG.md`: perubahan aktual

## Konsep SO
CPU: vmstat (100 dikurangi idle); RAM: free (total dikurangi available); disk: df -P /; file: tee -a; izin: umask 027 dan chmod 640; proses: sleep/wait dan trap INT/TERM. Pengguna pemilik dapat membaca/menulis log, grup dapat membaca, lainnya tidak memiliki izin. Pemeriksaan symlink awal mengurangi risiko, tetapi tidak menjamin keamanan terhadap perubahan path secara bersamaan.

## Keterbatasan
Satu mesin, satu partisi, terminal saja. Log tidak dirotasi otomatis, nama berdasarkan tanggal mulai. Jalankan satu instance per direktori; belum ada flock. Tidak membutuhkan sudo untuk pemantauan normal.

## Referensi dan alat bantu
Materi Ajar Pertemuan 12 — Proyek Sistem Operasi, TIK103; manual Linux (`man vmstat`, `man free`, `man df`, `man bash`). Draf awal dan implementasi dibantu AI; anggota bertanggung jawab menguji, memahami, serta mendokumentasikan kontribusinya.
