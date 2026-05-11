#!/usr/bin/bash
# task_02.sh


EXT_FILE="laiendid.txt"
OUT_FILE="random.txt"

if [ ! -f "$EXT_FILE" ]; then
    echo "Faili '$EXT_FILE' ei leitud!"
    exit 1
fi

if [ ! -f "$OUT_FILE" ]; then
    echo "Faili '$OUT_FILE' ei leitud!"
    exit 1
fi

if [ $# -eq 1 ]; then
    laiend="$1"
else
    read -p "Mis laiendit otsida tahad? " laiend
fi

if ! grep -qx "$laiend" "$EXT_FILE"; then
    echo "Laiendit '$laiend' ei leitud failist '$EXT_FILE'."
    exit 1
fi

kogus=$(grep -x "$laiend" "$OUT_FILE" | wc -l)

if [ "$kogus" -gt 0 ]; then
    echo "Laiend '$laiend' leiti random.txt failist $kogus korda."
else
    echo "Laiend '$laiend' random.txt failist ei leitud."
fi
