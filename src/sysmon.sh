#!/usr/bin/env bash
# System Monitor Linux — CPU, RAM, disk root, log dan peringatan.
export LC_ALL=C
umask 027
INTERVAL=${INTERVAL:-5}
CPU_LIMIT=${CPU_LIMIT:-80}
MEM_LIMIT=${MEM_LIMIT:-80}
DISK_LIMIT=${DISK_LIMIT:-90}
for key in INTERVAL CPU_LIMIT MEM_LIMIT DISK_LIMIT; do
    value=${!key}; max=100
    [[ $key == INTERVAL ]] && max=3600
    if [[ ! $value =~ ^[1-9][0-9]{0,3}$ ]] || (( value > max )); then
        echo "GALAT: $key harus bilangan bulat 1-$max" >&2; exit 2
    fi
done
for cmd in vmstat free df awk date tee sleep chmod; do
    command -v "$cmd" >/dev/null || { echo "GALAT: $cmd tidak tersedia" >&2; exit 3; }
done
LOG="sysmon_$(date +%F).log"
if [[ -L $LOG ]] || { [[ -e $LOG ]] && [[ ! -f $LOG || ! -O $LOG ]]; }; then
    echo 'GALAT: file log tidak aman' >&2; exit 1
fi
touch "$LOG" && chmod 640 "$LOG" || exit 1
write_log() { printf '%s\n' "$1" | tee -a "$LOG"; }
stop() { echo "Pemantauan dihentikan. Log: $LOG"; exit 0; }
trap stop INT TERM
printf 'System Monitor berjalan (jeda %ss). Ctrl+C untuk berhenti.\n' "$INTERVAL"
while true; do
    # vmstat: gunakan sampel kedua (aktivitas selama satu detik), bukan rata-rata sejak boot.
    CPU=$(vmstat 1 2 | awk 'NR==2 {for(i=1;i<=NF;i++) if($i=="id") idle=i} NR>2 && idle {v=100-$idle} END {if(v!="") print v}')
    MEM=$(free | awk '/^Mem:/ && $2>0 {printf "%.0f", ($2-$7)/$2*100}')
    DISK=$(df -P / | awk 'NR==2 {gsub(/%/,"",$5); print $5}')
    TS=$(date '+%F %T')
    if [[ $CPU =~ ^[0-9]+$ && $MEM =~ ^[0-9]+$ && $DISK =~ ^[0-9]+$ ]]; then
        write_log "$TS cpu=$CPU% mem=$MEM% disk=$DISK%" || exit 1
        if (( CPU > CPU_LIMIT )); then write_log "$TS PERINGATAN: CPU tinggi ($CPU%, batas $CPU_LIMIT%)" || exit 1; fi
        if (( MEM > MEM_LIMIT )); then write_log "$TS PERINGATAN: Memori tinggi ($MEM%, batas $MEM_LIMIT%)" || exit 1; fi
        if (( DISK > DISK_LIMIT )); then write_log "$TS PERINGATAN: Disk hampir penuh ($DISK%, batas $DISK_LIMIT%)" || exit 1; fi
    else
        write_log "$TS GALAT: gagal membaca data" || exit 1
    fi
    sleep "$INTERVAL" &
    wait $!
done
