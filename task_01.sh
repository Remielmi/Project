# Loe Laiendite faili (failinimi on skriptis, mitte kasureal!)
# Faili olemasolu tuleb kontrollida!
# Võta üks juhuslik laiend failist ja lisa uude faili nimega random.txt
# Iga kord skirpti käivitatakse, lisatakse faili üks uus laiend uuele
# reale! Käivitades näiteks skripti 100 korda, siis on random.txt failist
# 100 rida ja suvalised laiendid (jah neid on seal kortuvalt)

# Kui skript töötab, proovi käsurealt käivitada skripti 100 korda! (Automaatselt)


#!/usr/bin/bash


EXT_FILE="laiendid.txt"   
OUT_FILE="random.txt"
ITERATIONS=100         #


if [ ! -f "$EXT_FILE" ]; then
    echo "Faili '$EXT_FILE' ei leitud!"
    exit 1
fi


mapfile -t extensions < "$EXT_FILE"


if [ ${#extensions[@]} -eq 0 ]; then
    echo "Failis ei ole ühtegi laiendit!"
    exit 1
fi


for ((i=1; i<=ITERATIONS; i++)); do
    rand_index=$(( RANDOM % ${#extensions[@]} ))
    echo "${extensions[$rand_index]}" >> "$OUT_FILE"
done

echo "$ITERATIONS juhuslikku laiendit lisatud faili $OUT_FILE"
