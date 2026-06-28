#!/usr/bin/env bash
#SBATCH --job-name=zingiber_inv_dsuite
#SBATCH --time=04:00:00
#SBATCH --cpus-per-task=4
#SBATCH --mem=24G
#SBATCH --output=logs/inv_dsuite_%j.out
#SBATCH --error=logs/inv_dsuite_%j.err

set -euo pipefail
source ../../config.sh

DSUITE_BIN="${DSUITE_BIN:-Dsuite}"
VCF_DIR_IN="${PROJECT_DIR}/results/dsuite/inversion_vcfs"
OUTDIR="${PROJECT_DIR}/results/dsuite/inversion_results"
SETS="${PROJECT_DIR}/data/metadata/dsuite_popmap.tsv"
TREE="${PROJECT_DIR}/data/metadata/species_tree.nwk"

mkdir -p logs "${OUTDIR}"

for VCF in "${VCF_DIR_IN}"/*.vcf.gz; do
  NAME=$(basename "${VCF}" .vcf.gz)
  "${DSUITE_BIN}" Dtrios -o "${OUTDIR}/${NAME}" -t "${TREE}" "${VCF}" "${SETS}"
done

