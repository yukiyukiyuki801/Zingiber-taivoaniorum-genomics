#!/usr/bin/env bash
#SBATCH --job-name=zingiber_pixy
#SBATCH --time=08:00:00
#SBATCH --cpus-per-task=20
#SBATCH --mem=64G
#SBATCH --output=logs/pixy_%j.out
#SBATCH --error=logs/pixy_%j.err

set -euo pipefail
source ../../config.sh

mkdir -p logs "${PROJECT_DIR}/results/pixy"

VCF="${VCF_DIR}/filtered/merge.filtered.recode.vcf.gz"

pixy --stats pi fst dxy \
  --vcf "${VCF}" \
  --populations "${PROJECT_DIR}/data/metadata/popmap_3species.tsv" \
  --window_size 50000 \
  --n_cores "${SLURM_CPUS_PER_TASK}" \
  --output_folder "${PROJECT_DIR}/results/pixy" \
  --bypass_invariant_check \
  --output_prefix 3species

pixy --stats pi fst dxy \
  --vcf "${VCF}" \
  --populations "${PROJECT_DIR}/data/metadata/popmap_taivoaniorum.tsv" \
  --window_size 50000 \
  --n_cores "${SLURM_CPUS_PER_TASK}" \
  --output_folder "${PROJECT_DIR}/results/pixy" \
  --bypass_invariant_check \
  --output_prefix taivoaniorum

