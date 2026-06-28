#!/usr/bin/env bash
#SBATCH --job-name=zingiber_relernn
#SBATCH --time=24:00:00
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --output=logs/relernn_%j.out
#SBATCH --error=logs/relernn_%j.err

set -euo pipefail
source ../../config.sh

mkdir -p logs "${PROJECT_DIR}/results/relernn"

VCF="${VCF_DIR}/filtered/merge.filtered.recode.vcf.gz"
OUTDIR="${PROJECT_DIR}/results/relernn"

ReLERNN_SIMULATE \
  --vcf "${VCF}" \
  --projectDir "${OUTDIR}" \
  --assumedMu 7e-9 \
  --upperRhoThetaRatio 5 \
  --nCPU "${SLURM_CPUS_PER_TASK}" \
  --windowSize 500000

ReLERNN_TRAIN --projectDir "${OUTDIR}" --nCPU "${SLURM_CPUS_PER_TASK}"
ReLERNN_PREDICT --projectDir "${OUTDIR}" --vcf "${VCF}" --nCPU "${SLURM_CPUS_PER_TASK}"

