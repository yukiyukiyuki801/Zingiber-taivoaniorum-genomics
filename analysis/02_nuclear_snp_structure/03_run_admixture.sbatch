#!/usr/bin/env bash
#SBATCH --job-name=zingiber_admixture
#SBATCH --time=02:00:00
#SBATCH --cpus-per-task=16
#SBATCH --mem=16G
#SBATCH --array=1-6
#SBATCH --output=logs/admixture_K%a.out
#SBATCH --error=logs/admixture_K%a.err

set -euo pipefail
source ../../config.sh

module load PLINK/1.9b_6.21-x86_64 ADMIXTURE

mkdir -p logs "${PROJECT_DIR}/results/admixture"

PREFIX="${PROJECT_DIR}/results/vcf/ld_pruned/merge.filtered.14sample_ld_pruned"
OUTDIR="${PROJECT_DIR}/results/admixture"
K="${SLURM_ARRAY_TASK_ID}"

if [ ! -f "${PREFIX}.bed" ]; then
  plink --vcf "${PREFIX}.vcf.gz" --allow-extra-chr --double-id --make-bed --out "${PREFIX}"
fi

awk '{$1=1; print}' "${PREFIX}.bim" > "${OUTDIR}/admixture.bim"
cp "${PREFIX}.bed" "${OUTDIR}/admixture.bed"
cp "${PREFIX}.fam" "${OUTDIR}/admixture.fam"

cd "${OUTDIR}"
admixture -j"${SLURM_CPUS_PER_TASK}" --cv=10 admixture.bed "${K}" > "admixture_K${K}.log"

