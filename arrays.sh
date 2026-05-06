#!/bin/bash
# arrays.sh

names=("Anna" "Maali" "Jüri")

echo "Esimene nimi: ${names[0]}"

for name in "${names[@]}"; do
    echo "$name"
done

echo "-----"
# Tagurpidi
for ((x=${#names[@]}; x>=0; x--)); do
    echo "${names[x]}"
done