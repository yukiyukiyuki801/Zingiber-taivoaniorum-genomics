#!/usr/bin/env bash
#SBATCH --job-name=zingiber_delly
#SBATCH --time=03:00:00
#SBATCH --cpus-per-task=1
#SBATCH --mem=8G
#SBATCH --array=1-14
#SBATCH --output=logs/delly_%A_%a.out
#SBATCH --error=logs/delly_%A_%a.err

set -euo pipefail
source ../../config.sh

module load DELLY

mkdir -p logs "${PROJECT_DIR}/results/inversions/delly"

BAM_LIST="${PROJECT_DIR}/data/metadata/bam_list.txt"
BAM=$(sed -n "${SLURM_ARRAY_TASK_ID}p" "${BAM_LIST}")
SAMPLE=$(basename "${BAM}" .bam)

delly call -g "${REFERENCE_FASTA}" "${BAM}" > "${PROJECT_DIR}/results/inversions/delly/${SAMPLE}.vcf"

