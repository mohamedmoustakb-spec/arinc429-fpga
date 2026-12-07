#!/bin/bash
# Compile tout le design (rtl/) et un testbench, puis lance la simulation.
# Usage : ./run.sh <testbench> [view]
#   ./run.sh a429_pack_tb        simulation seulement
#   ./run.sh a429_pack_tb view   simulation + ouverture des chronogrammes dans Surfer
set -e
shopt -s nullglob

TB="$1"
if [ -z "$TB" ]; then
  echo "Usage : ./run.sh <testbench> [view]"
  exit 1
fi

# Les fichiers rtl/ sont compilés par ordre alphabétique :
# un module doit être compilé avant ceux qui l'utilisent.
nvc -a rtl/*.vhd "tb/$TB.vhd" -e "$TB" -r --wave="$TB.fst"

if [ "$2" = "view" ]; then
  surfer "$TB.fst" &
fi
