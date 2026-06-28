#!/usr/bin/env bash
set -euo pipefail

source ../../config.sh

IN_VCF="${1:-${PROJECT_DIR}/results/inversions/inversions.vcf}"
OUT_PREFIX="${2:-${PROJECT_DIR}/results/inversions/inversions_len_ge50_PASS}"

mkdir -p "$(dirname "${OUT_PREFIX}")"

bcftools view -i 'SVTYPE="INV" && QUAL>20 && FILTER="PASS" && abs(SVLEN)>=50' \
  "${IN_VCF}" \
  -Ov \
  -o "${OUT_PREFIX}.vcf"

bcftools query -f '%CHROM\t%POS0\t%END\t%ID\n' "${OUT_PREFIX}.vcf" > "${OUT_PREFIX}.bed"

