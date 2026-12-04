#!/usr/bin/env bash
#
# sysmon.sh - System Monitor Sederhana
#
# Memantau penggunaan CPU, memori (RAM), dan disk secara berkala,
# mencatat hasilnya ke berkas log berstempel waktu, dan memberi
# peringatan ketika penggunaan melewati ambang batas.
#
# Proyek Sistem Operasi (TIK103) - D4 Rekayasa Keamanan Siber, PNJ
# Kerangka awal dari materi ajar Pertemuan 12, dikembangkan oleh kelompok.
#
# Pemakaian:
#   ./src/sysmon.sh
#   CPU_LIMIT=60 INTERVAL=2 ./src/sysmon.sh
#
# Kode keluar:
#   0  berhenti normal (Ctrl+C atau kill)
#   1  berkas log tidak aman / tidak bisa ditulis
#   2  nilai pengaturan tidak valid
#   3  perintah yang dibutuhkan tidak tersedia

# ----------------------------------------------------------------------
# 1. Pengaturan (bisa diubah dari luar tanpa mengedit skrip)
# ----------------------------------------------------------------------
INTERVAL="${INTERVAL:-5}"      # jeda antar pembacaan (detik)
CPU_LIMIT="${CPU_LIMIT:-80}"   # batas peringatan CPU (%)
MEM_LIMIT="${MEM_LIMIT:-80}"   # batas peringatan memori (%)
DISK_LIMIT="${DISK_LIMIT:-90}" # batas peringatan disk (%)
LOG="sysmon_$(date +%F).log"   # nama log mengikuti tanggal mulai

# ----------------------------------------------------------------------
# 2. Validasi
# ----------------------------------------------------------------------

# cek_angka NAMA NILAI MIN MAKS
# Menolak nilai yang bukan bilangan bulat positif atau di luar rentang.
# Penting karena nilai ini nanti dipakai di perbandingan [ -gt ].
cek_angka() {
    local nama="$1" nilai="$2" min="$3" maks="$4"
    if ! [[ "$nilai" =~ ^[1-9][0-9]{0,5}$ ]] \
        || [ "$nilai" -lt "$min" ] || [ "$nilai" -gt "$maks" ]; then
        echo "Galat: $nama harus bilangan bulat $min sampai $maks (diberikan: '$nilai')." >&2
        exit 2
    fi
}

cek_angka INTERVAL   "$INTERVAL"   1 3600
cek_angka CPU_LIMIT  "$CPU_LIMIT"  1 100
cek_angka MEM_LIMIT  "$MEM_LIMIT"  1 100
cek_angka DISK_LIMIT "$DISK_LIMIT" 1 100

for perintah in vmstat free df awk; do
    if ! command -v "$perintah" > /dev/null 2>&1; then
        echo "Galat: perintah '$perintah' tidak ditemukan. Pasang paket procps/coreutils." >&2
        exit 3
    fi
done

# ----------------------------------------------------------------------
# 3. Siapkan berkas log dengan izin 640 (rw-r-----)
# ----------------------------------------------------------------------

# Tolak log berupa symlink: penyerang bisa membuat symlink bernama sama
# yang menunjuk ke berkas lain, sehingga skrip menulis ke berkas itu.
if [ -L "$LOG" ]; then
    echo "Galat: $LOG adalah symlink. Hapus dulu demi keamanan." >&2
    exit 1
fi
if [ -e "$LOG" ] && { [ ! -f "$LOG" ] || [ ! -O "$LOG" ]; }; then
    echo "Galat: $LOG sudah ada tetapi bukan berkas biasa milik $(id -un)." >&2
    exit 1
fi

# umask 027 membuat berkas baru langsung berizin 640, jadi tidak ada
# jeda waktu ketika log sempat terbaca oleh pengguna lain.
umask 027
if ! touch "$LOG" 2> /dev/null; then
    echo "Galat: tidak bisa membuat $LOG di $(pwd)." >&2
    exit 1
fi
chmod 640 "$LOG"   # juga merapikan log lama yang izinnya terlalu longgar

# ----------------------------------------------------------------------
# 4. Fungsi pembacaan sumber daya
# ----------------------------------------------------------------------

# CPU: vmstat mengambil 2 sampel berjarak 1 detik. Sampel pertama adalah
# rata-rata sejak boot, jadi yang dipakai baris terakhir. Kolom "id"
# (idle) dicari dari judulnya agar tetap benar walau urutan kolom
# berbeda antar versi vmstat. Penggunaan = 100 - idle.
baca_cpu() {
    vmstat 1 2 | awk 'NR == 2 { for (i = 1; i <= NF; i++) if ($i == "id") k = i }
                      END     { if (k) print 100 - $k }'
}

# Memori: dari baris "Mem:" keluaran free, used / total x 100.
baca_mem() {
    free | awk '/^Mem:/ { printf "%.0f\n", $3 / $2 * 100 }'
}

# Disk: kolom kapasitas (%) partisi root "/". Opsi -P menjaga satu
# partisi tetap satu baris walau nama perangkatnya panjang.
baca_disk() {
    df -P / | awk 'NR == 2 { sub("%", "", $5); print $5 }'
}

# ----------------------------------------------------------------------
# 5. Fungsi bantu
# ----------------------------------------------------------------------

# tulis TEKS: tampilkan ke terminal sekaligus tambahkan ke log.
tulis() {
    echo "$1" | tee -a "$LOG"
}

# cek_batas NILAI BATAS PESAN: tulis peringatan bila NILAI > BATAS.
cek_batas() {
    local nilai="$1" batas="$2" pesan="$3"
    if ! [[ "$nilai" =~ ^[0-9]+$ ]]; then
        tulis "$TS GALAT: gagal membaca data untuk '$pesan'"
    elif [ "$nilai" -gt "$batas" ]; then
        tulis "$TS PERINGATAN: $pesan ($nilai%, batas $batas%)"
    fi
}

# Dipanggil saat menerima SIGINT (Ctrl+C) atau SIGTERM (kill).
berhenti() {
    kill "$PID_SLEEP" 2> /dev/null   # bereskan proses sleep yang tersisa
    echo
    echo "Pemantauan dihentikan. Log tersimpan di $(pwd)/$LOG"
    exit 0
}
trap berhenti INT TERM

# ----------------------------------------------------------------------
# 6. Perulangan utama
# ----------------------------------------------------------------------
echo "System Monitor berjalan (interval ${INTERVAL}s). Tekan Ctrl+C untuk berhenti."

while true; do
    TS=$(date '+%F %T')
    CPU=$(baca_cpu)
    MEM=$(baca_mem)
    DISK=$(baca_disk)

    tulis "$TS cpu=${CPU:-?}% mem=${MEM:-?}% disk=${DISK:-?}%"

    cek_batas "$CPU"  "$CPU_LIMIT"  "CPU tinggi"
    cek_batas "$MEM"  "$MEM_LIMIT"  "Memori tinggi"
    cek_batas "$DISK" "$DISK_LIMIT" "Disk hampir penuh"

    # sleep dijalankan di background lalu ditunggu dengan wait, supaya
    # sinyal (Ctrl+C / kill) langsung ditangani tanpa menunggu sleep selesai.
    sleep "$INTERVAL" &
    PID_SLEEP=$!
    wait "$PID_SLEEP"
done
