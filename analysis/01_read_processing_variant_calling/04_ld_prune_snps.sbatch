#!/usr/bin/env bash
#SBATCH --job-name=zingiber_ld_prune
#SBATCH --time=04:00:00
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --output=logs/ld_prune_%j.out
#SBATCH --error=logs/ld_prune_%j.err

set -euo pipefail
source ../../config.sh

module load PLINK/1.9b_6.21-x86_64

mkdir -p logs "${VCF_DIR}/ld_pruned"

VCF="${VCF_DIR}/filtered/merge.filtered.recode.vcf.gz"
PREFIX="${VCF_DIR}/ld_pruned/merge.filtered.14sample"

plink --vcf "${VCF}" --allow-extra-chr --double-id --make-bed --out "${PREFIX}"
plink --bfile "${PREFIX}" --allow-extra-chr --indep-pairwise 50 5 0.5 --out "${PREFIX}"
plink --bfile "${PREFIX}" --allow-extra-chr --extract "${PREFIX}.prune.in" --recode vcf bgz --out "${PREFIX}_ld_pruned"
tabix -f -p vcf "${PREFIX}_ld_pruned.vcf.gz"

