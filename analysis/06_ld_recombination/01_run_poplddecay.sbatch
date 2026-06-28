#!/usr/bin/env bash
#SBATCH --job-name=zingiber_popld
#SBATCH --time=08:00:00
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --output=logs/popld_%j.out
#SBATCH --error=logs/popld_%j.err

set -euo pipefail
source ../../config.sh

module load PopLDdecay

mkdir -p logs "${PROJECT_DIR}/results/ld"

VCF="${PROJECT_DIR}/results/vcf/ld_pruned/merge.filtered.14sample_ld_pruned.vcf.gz"

PopLDdecay \
  -InVCF "${VCF}" \
  -OutStat "${PROJECT_DIR}/results/ld/zingiber_ld" \
  -MaxDist 50000 \
  -MAF 0.05

