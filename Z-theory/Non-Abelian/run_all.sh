#!/usr/bin/env bash
set -euo pipefail

mkdir -p outputs
form -I /home/benja/NLSM-Amplitudes/Z-theory/Non-Abelian/BGap -q 3pt/3pt.frm > outputs/3pt.txt
form -I /home/benja/NLSM-Amplitudes/Z-theory/Non-Abelian/BGap -q 4pt/4pt.frm > outputs/4pt.txt
form -I /home/benja/NLSM-Amplitudes/Z-theory/Non-Abelian/BGap -q 5pt/5pt.frm > outputs/5pt.txt