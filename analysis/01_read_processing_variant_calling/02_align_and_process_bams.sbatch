#!/usr/bin/env bash
#SBATCH --job-name=zingiber_bam
#SBATCH --time=12:00:00
#SBATCH --cpus-per-task=16
#SBATCH --mem=48G
#SBATCH --array=1-14
#SBATCH --output=logs/bam_%A_%a.out
#SBATCH --error=logs/bam_%A_%a.err

set -euo pipefail
source ../../config.sh

module load BWA SAMtools picard Java GATK/3.8-1-0-gf15c1c3ef-Java-1.8

SAMPLES="${SAMPLES_FILE:-samples.txt}"
SAMPLE=$(sed -n "${SLURM_ARRAY_TASK_ID}p" "${SAMPLES}")

mkdir -p logs "${BAM_DIR}/sorted" "${BAM_DIR}/mapq20" "${BAM_DIR}/dedup" "${BAM_DIR}/rg" "${BAM_DIR}/realigned"

bwa mem -M -t "${SLURM_CPUS_PER_TASK}" "${REFERENCE_FASTA}" \
  "${TRIMMED_FASTQ_DIR}/${SAMPLE}_filtered_1.fq.gz" \
  "${TRIMMED_FASTQ_DIR}/${SAMPLE}_filtered_2.fq.gz" |
  samtools view -@ "${SLURM_CPUS_PER_TASK}" -b |
  samtools sort -@ "${SLURM_CPUS_PER_TASK}" -o "${BAM_DIR}/sorted/${SAMPLE}.sorted.bam"

samtools view -@ "${SLURM_CPUS_PER_TASK}" -b -q 20 \
  "${BAM_DIR}/sorted/${SAMPLE}.sorted.bam" > "${BAM_DIR}/mapq20/${SAMPLE}.mapq20.bam"

java -jar "${EBROOTPICARD}/picard.jar" MarkDuplicates \
  INPUT="${BAM_DIR}/mapq20/${SAMPLE}.mapq20.bam" \
  OUTPUT="${BAM_DIR}/dedup/${SAMPLE}.dedup.bam" \
  METRICS_FILE="${TABLES_DIR}/${SAMPLE}.duplicate_metrics.txt" \
  VALIDATION_STRINGENCY=SILENT \
  REMOVE_DUPLICATES=false

java -jar "${EBROOTPICARD}/picard.jar" AddOrReplaceReadGroups \
  I="${BAM_DIR}/dedup/${SAMPLE}.dedup.bam" \
  O="${BAM_DIR}/rg/${SAMPLE}.rg.bam" \
  RGID="${SAMPLE}" RGLB="${SAMPLE}_LB" RGPL=ILLUMINA RGPU=unit1 RGSM="${SAMPLE}"

samtools faidx "${REFERENCE_FASTA}"
samtools index "${BAM_DIR}/rg/${SAMPLE}.rg.bam"

java -jar "${EBROOTGATK}/GenomeAnalysisTK.jar" \
  -T RealignerTargetCreator \
  -R "${REFERENCE_FASTA}" \
  -I "${BAM_DIR}/rg/${SAMPLE}.rg.bam" \
  -o "${BAM_DIR}/realigned/${SAMPLE}.intervals"

java -jar "${EBROOTGATK}/GenomeAnalysisTK.jar" \
  -T IndelRealigner \
  -R "${REFERENCE_FASTA}" \
  -I "${BAM_DIR}/rg/${SAMPLE}.rg.bam" \
  -targetIntervals "${BAM_DIR}/realigned/${SAMPLE}.intervals" \
  --consensusDeterminationModel USE_READS \
  -o "${BAM_DIR}/realigned/${SAMPLE}.realigned.bam"

samtools index "${BAM_DIR}/realigned/${SAMPLE}.realigned.bam"

