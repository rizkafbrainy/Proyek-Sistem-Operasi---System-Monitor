#!/usr/bin/env bash
set -eu
export LC_ALL=C
SCRIPT=$(cd "$(dirname "$0")/../src" && pwd)/sysmon.sh
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
cd "$TMP"
# Gunakan keluaran perintah tiruan agar kondisi normal dan tinggi deterministik.
mkdir bin
cat > bin/vmstat <<'MOCK'
#!/bin/bash
printf 'procs memory cpu\nr b id\n0 0 90\n0 0 %s\n' "${MOCK_IDLE:-90}"
MOCK
cat > bin/free <<'MOCK'
#!/bin/bash
printf ' total used free shared buff/cache available\nMem: 1000 400 200 0 400 %s\n' "${MOCK_AVAILABLE:-600}"
MOCK
cat > bin/df <<'MOCK'
#!/bin/bash
printf 'Filesystem 1024-blocks Used Available Capacity Mounted on\n/dev/mock 100 40 60 %s%% /\n' "${MOCK_DISK:-40}"
MOCK
chmod +x bin/*
export PATH="$TMP/bin:$PATH"
run_sample() {
    local rc=0
    timeout 2 env INTERVAL=1 "$SCRIPT" > output.txt 2>&1 || rc=$?
    [[ $rc == 124 || $rc == 0 ]]
}
run_sample
LOG=$(find . -maxdepth 1 -name 'sysmon_*.log' -print -quit)
grep -Eq '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9:]+ cpu=10% mem=40% disk=40%' "$LOG"
! grep -q PERINGATAN "$LOG" || exit 1
echo 'PASS 1: data normal dan timestamp'
[[ $(stat -c %a "$LOG") == 640 ]]; echo 'PASS 2: izin log 640'
MOCK_IDLE=5 MOCK_AVAILABLE=50 MOCK_DISK=95 run_sample
for label in 'CPU tinggi' 'Memori tinggi' 'Disk hampir penuh'; do
    grep -q "$label" "$LOG"; echo "PASS: peringatan $label"
done
grep -q 'Pemantauan dihentikan' output.txt; echo 'PASS 6: penghentian SIGTERM'
rc=0; INTERVAL=0 "$SCRIPT" >/dev/null 2>&1 || rc=$?
[[ $rc == 2 ]]; echo 'PASS 7: validasi interval'
rm "$LOG"; touch target; ln -s target "$LOG"
rc=0; "$SCRIPT" >/dev/null 2>&1 || rc=$?
[[ $rc == 1 && ! -s target ]]; echo 'PASS 8: penolakan symlink'
