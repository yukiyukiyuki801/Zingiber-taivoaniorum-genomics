#!/usr/bin/env bash
set -euo pipefail

source ../../config.sh

INV_BED="${PROJECT_DIR}/data/inversions/inversions_len_ge50_PASS.bed"
GENES_BED="${PROJECT_DIR}/data/reference/genes.bed"
OUTDIR="${PROJECT_DIR}/results/inversions/annotation"

mkdir -p "${OUTDIR}"

bedtools intersect -a "${GENES_BED}" -b "${INV_BED}" -wa -wb > "${OUTDIR}/genes_overlapping_inversions.tsv"
bedtools closest -a "${INV_BED}" -b "${GENES_BED}" -d > "${OUTDIR}/nearest_genes_to_inversions.tsv"

