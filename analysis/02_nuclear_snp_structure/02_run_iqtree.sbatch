#!/usr/bin/env bash
#SBATCH --job-name=zingiber_iqtree
#SBATCH --time=12:00:00
#SBATCH --cpus-per-task=32
#SBATCH --mem=64G
#SBATCH --output=logs/iqtree_%j.out
#SBATCH --error=logs/iqtree_%j.err

set -euo pipefail
source ../../config.sh

module load IQ-TREE

mkdir -p logs "${PROJECT_DIR}/results/iqtree"

INPUT_PHY="${PROJECT_DIR}/results/iqtree/merge.filtered.14sample_ld_pruned.min0.phy"

iqtree \
  -s "${INPUT_PHY}" \
  -bb 1000 \
  -nt AUTO \
  -ntmax "${SLURM_CPUS_PER_TASK}" \
  -pre "${PROJECT_DIR}/results/iqtree/zingiber_nuclear_ld_pruned"

