#!/usr/bin/env bash
#SBATCH --job-name=zingiber_stacks
#SBATCH --time=02:00:00
#SBATCH --cpus-per-task=32
#SBATCH --mem=64G
#SBATCH --output=logs/stacks_%j.out
#SBATCH --error=logs/stacks_%j.err

set -euo pipefail
source ../../config.sh

module load Stacks

mkdir -p logs "${PROJECT_DIR}/results/stacks"

populations \
  -V "${PROJECT_DIR}/results/vcf/ld_pruned/merge.filtered.14sample_ld_pruned.vcf.gz" \
  -O "${PROJECT_DIR}/results/stacks" \
  -M "${POPMAP}" \
  --treemix \
  --fstats \
  -t "${SLURM_CPUS_PER_TASK}"

