#!/usr/bin/env bash
#SBATCH --job-name=zingiber_snps
#SBATCH --time=24:00:00
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --output=logs/snps_%j.out
#SBATCH --error=logs/snps_%j.err

set -euo pipefail
source ../../config.sh

module load SAMtools BCFtools VCFtools parallel

mkdir -p logs "${VCF_DIR}/per_contig" "${VCF_DIR}/filtered"

samtools faidx "${REFERENCE_FASTA}"
cut -f1,2 "${REFERENCE_FASTA}.fai" | awk -v OFS="\t" '{print $1,0,$2}' > "${VCF_DIR}/reference_contigs.bed"

find "${BAM_DIR}/realigned" -name "*.realigned.bam" | sort > "${VCF_DIR}/bam.list"

cut -f1 "${VCF_DIR}/reference_contigs.bed" | parallel -j "${SLURM_CPUS_PER_TASK}" \
  "bcftools mpileup -f ${REFERENCE_FASTA} -a DP,AD -r {} -b ${VCF_DIR}/bam.list |
   bcftools call -mv -Ov -o ${VCF_DIR}/per_contig/{}.vcf"

bcftools concat -Ov -o "${VCF_DIR}/merged.vcf" "${VCF_DIR}"/per_contig/*.vcf

vcftools --vcf "${VCF_DIR}/merged.vcf" \
  --remove-indels \
  --max-missing 0.7 \
  --minQ 10 \
  --maf 0.1 \
  --min-meanDP 3 \
  --min-alleles 2 \
  --max-alleles 2 \
  --recode \
  --recode-INFO-all \
  --out "${VCF_DIR}/filtered/merge.filtered"

bgzip -f "${VCF_DIR}/filtered/merge.filtered.recode.vcf"
tabix -f -p vcf "${VCF_DIR}/filtered/merge.filtered.recode.vcf.gz"

