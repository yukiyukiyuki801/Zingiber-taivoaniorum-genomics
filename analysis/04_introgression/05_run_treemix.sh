#!/usr/bin/env bash
set -euo pipefail

source ../../config.sh

module load TreeMix

INPUT="${PROJECT_DIR}/results/stacks/merge.filtered.14sample_ld_pruned.p.treemix.gz"
OUTDIR="${PROJECT_DIR}/results/treemix"
ROOT="Z.oligophyllum"

mkdir -p "${OUTDIR}"

for M in 1 2 3 4 5 6; do
  treemix \
    -i "${INPUT}" \
    -o "${OUTDIR}/zingiber_m${M}" \
    -root "${ROOT}" \
    -m "${M}" \
    -k 500 \
    -global
done

