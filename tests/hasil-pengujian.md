# Hasil pengujian awal
Dijalankan 10 Desember 2026 di lingkungan Linux bantuan AI, bukan VM kelompok.
## Uji otomatis (data tiruan)
```
PASS 1: data normal dan timestamp
PASS 2: izin log 640
PASS: peringatan CPU tinggi
PASS: peringatan Memori tinggi
PASS: peringatan Disk hampir penuh
PASS 6: penghentian SIGTERM
PASS 7: validasi interval
PASS 8: penolakan symlink
```
## Uji nyata
```
System Monitor berjalan (jeda 5s). Ctrl+C untuk berhenti.
2026-12-10 11:25:18 cpu=0% mem=19% disk=1%
2026-12-10 11:25:24 cpu=0% mem=19% disk=1%
Pemantauan dihentikan. Log: sysmon_2026-12-10.log
```
## Verifikasi VM kelompok (belum dilakukan)
| Skenario | Hasil aktual |
|---|---|
| Monitoring normal dan log | Isi setelah uji |
| Ambang rendah dan peringatan | Isi setelah uji |
| Ctrl+C dan izin log | Isi setelah uji |
| Uji otomatis | Isi setelah uji |
