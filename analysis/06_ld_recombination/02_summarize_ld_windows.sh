#!/usr/bin/env bash
set -euo pipefail

source ../../config.sh

LD_WINDOWS="${PROJECT_DIR}/results/ld/genome_meanLD_50000bp.bed"
OUT="${PROJECT_DIR}/results/ld/genome_meanLD_50000bp_invflag.tsv"

bedtools intersect -a "${LD_WINDOWS}" -b "${INV_BED}" -c |
  awk 'BEGIN{OFS="\t"; print "chromosome","start","end","mean_r2","n_inversions","region_class"} {print $1,$2,$3,$4,$5,($5>0 ? "inversion" : "background")}' \
  > "${OUT}"

