#!/usr/bin/env bash
set -euo pipefail

source ../../config.sh

RECOMB_BED="${PROJECT_DIR}/results/relernn/recombination_windows.bed"
OUT="${PROJECT_DIR}/results/relernn/recombination_windows_invflag.tsv"

bedtools intersect -a "${RECOMB_BED}" -b "${INV_BED}" -c |
  awk 'BEGIN{OFS="\t"; print "chromosome","start","end","recombination_rate","n_inversions","region_class"} {print $1,$2,$3,$4,$5,($5>0 ? "inversion" : "background")}' \
  > "${OUT}"

