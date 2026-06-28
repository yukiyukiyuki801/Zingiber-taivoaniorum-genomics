#!/usr/bin/env bash
set -euo pipefail

source ../../config.sh

VCF="${VCF_DIR}/filtered/merge.filtered.recode.vcf.gz"
INV_TABLE="${PROJECT_DIR}/data/inversions/representative_inversions.tsv"
OUTDIR="${PROJECT_DIR}/results/inversions/local_pca"

mkdir -p "${OUTDIR}"

while IFS=$'\t' read -r INV_ID CHROM START END; do
  [ "${INV_ID}" = "inversion_id" ] && continue
  REGION="${CHROM}:${START}-${END}"
  bcftools view -r "${REGION}" -Oz -o "${OUTDIR}/${INV_ID}.vcf.gz" "${VCF}"
  tabix -f -p vcf "${OUTDIR}/${INV_ID}.vcf.gz"
done < "${INV_TABLE}"

