#!/usr/bin/env bash
# Ermittelt aus den Bootsektoren die Grenzen einer Standard-Windows-UEFI-Installation
# (ESP ab Sektor 2048 → MSR 16 MiB → NTFS C: → NTFS WinRE) und gibt ein sfdisk-Skript aus.
# Liest nur – schreibt NICHTS auf die Platte.
set -u
D=${1:?Aufruf: gpt-rekonstruktion.sh /dev/sdX}
rd() { sudo dd if="$D" bs=512 skip="$1" count=1 status=none; }
u32() { rd "$1" | od -An -t u4 -j "$2" -N 4 | tr -d ' '; }
u64() { rd "$1" | od -An -t u8 -j "$2" -N 8 | tr -d ' '; }
sig() { rd "$1" | head -c 16 | strings | head -1; }

ESP_START=2048
rd $ESP_START | strings | grep -q FAT32 || { echo "Keine FAT32-ESP bei Sektor $ESP_START"; exit 1; }
ESP_SIZE=$(u32 $ESP_START 32)                       # FAT32: Gesamtsektoren (Offset 0x20)
MSR_START=$((ESP_START + ESP_SIZE)); MSR_SIZE=32768 # 16 MiB, ohne Signatur
NT_START=$((MSR_START + MSR_SIZE))
sig $NT_START | grep -q NTFS || { echo "Kein NTFS bei Sektor $NT_START"; exit 1; }
NT_SIZE=$(( $(u64 $NT_START 40) + 1 ))              # NTFS: Gesamtsektoren (0x28) + Sicherungs-Bootsektor
NT_END=$((NT_START + NT_SIZE - 1))
rd $NT_END | strings | grep -q NTFS || { echo "Kein NTFS-Sicherungsbootsektor bei $NT_END"; exit 1; }
RE_START=$(( (NT_END + 1 + 2047) / 2048 * 2048 ))   # nächste 1-MiB-Grenze
if rd $RE_START | strings | grep -q NTFS; then
    RE_SIZE=$(( $(u64 $RE_START 40) + 1 ))
    rd $((RE_START + RE_SIZE - 1)) | strings | grep -q NTFS || { echo "WinRE-Ende unplausibel"; exit 1; }
else
    RE_SIZE=0; echo "# Hinweis: keine WinRE-Partition direkt hinter C: gefunden" >&2
fi
LAST=$(( $(sudo blockdev --getsz "$D") - 34 ))
ID=$(sudo sfdisk --disk-id "$D" 2>/dev/null)

cat <<EOF
label: gpt
label-id: $ID
unit: sectors
first-lba: 34
last-lba: $LAST

start=$ESP_START, size=$ESP_SIZE, type=C12A7328-F81F-11D2-BA4B-00A0C93EC93B, name="EFI system partition"
start=$MSR_START, size=$MSR_SIZE, type=E3C9E316-0B5C-4DB8-817D-F92DF00215AE, name="Microsoft reserved partition"
start=$NT_START, size=$NT_SIZE, type=EBD0A0A2-B9E5-4433-87C0-68B6B72699C7, name="Basic data partition"
EOF
[ "$RE_SIZE" -gt 0 ] && echo "start=$RE_START, size=$RE_SIZE, type=DE94BBA4-06D1-4D40-A16A-BFD50179D6AC, attrs=\"RequiredPartition,GUID:63\""
