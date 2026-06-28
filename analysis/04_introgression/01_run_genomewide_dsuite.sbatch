#!/usr/bin/env bash
#SBATCH --job-name=zingiber_dsuite
#SBATCH --time=04:00:00
#SBATCH --cpus-per-task=4
#SBATCH --mem=24G
#SBATCH --output=logs/dsuite_%j.out
#SBATCH --error=logs/dsuite_%j.err

set -euo pipefail
source ../../config.sh

DSUITE_BIN="${DSUITE_BIN:-Dsuite}"

mkdir -p logs "${PROJECT_DIR}/results/dsuite"

VCF="${VCF_DIR}/filtered/merge.filtered.recode.vcf.gz"
SETS="${PROJECT_DIR}/data/metadata/dsuite_popmap.tsv"
TREE="${PROJECT_DIR}/data/metadata/species_tree.nwk"
PREFIX="${PROJECT_DIR}/results/dsuite/zingiber_6species"

"${DSUITE_BIN}" Dtrios -o "${PREFIX}" -t "${TREE}" "${VCF}" "${SETS}"
"${DSUITE_BIN}" Fbranch -p 0.05 "${TREE}" "${PREFIX}_tree.txt" > "${PREFIX}_fbranch_p0.05.txt"
"${DSUITE_BIN}" Fbranch -p 0.01 "${TREE}" "${PREFIX}_tree.txt" > "${PREFIX}_fbranch_p0.01.txt"

