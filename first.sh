#!/usr/bin/bash

# Puhasta ekraan
clear

echo "Bash Versioon: ${BASH_VERSION}"
RED='\033[0;31m'
BLUE='\033[1;34m'
NC='\033[0m' # No Color

echo -e "Tere tulemast ${RED}Bash Shelli${NC} maailma!"
echo -e "Teadmistes ${BLUE}on jõud${NC}"

# Küsime kasutajalt nii kaua kui saame õige variandi (Jah või Ei)
while true; do
    read -r -p "Kas jätkame skripti jooksutamist? [j/e] " result
    case $result in
        [Jj]* ) echo "Sooviti jätkata"; break;;
        [Ee]* ) echo "Ei soovitud jätkata. Lõpetame!"; exit;;
        * ) echo "Vali J või E";;
    esac
done

echo "Jätkame!"

# Tavaline for-loop
for((x=1; x<11; x++)); do
    echo -e "Tere ${RED}$x${NC}. korda"
done

# Ootame kasutaja järgi
read -r -n 1 -s -p "Jätkamiseks vajuta Enter ..."

# Mitte tavaline :)
for x in {0..10}
do
    echo -e "Tere ${RED}$x${NC}. korda. Imelik variant"
done

read -r -n 1 -s -p "Jätkamiseks vajuta Enter ..."
echo # Reavahetus peale eelnevat read'i

for x in {0..10..2}; do
    echo -e "Paari kaupa suurendamine ${BLUE}$x${NC}"
done

read -r -n 1 -s -p "Jätkamiseks vajuta Enter ..."
echo # Reavahetus peale eelnevat read'i
# while loop 10 => 0
x=10
while [ $x -gt 0 ]; do
    echo $x
    x=$((x - 1))
done
