#!/usr/bin/env bash

# Copy this file to config.sh and edit the paths before running shell scripts.

PROJECT_DIR="/path/to/Zingiber_project"
THREADS=16

REFERENCE_FASTA="/path/to/GCF_018446385.1_Zo_v1.1_genomic.fna"
REFERENCE_GFF="/path/to/genomic.gff"

RAW_FASTQ_DIR="/path/to/raw_fastq"
TRIMMED_FASTQ_DIR="${PROJECT_DIR}/results/trimmed_fastq"
BAM_DIR="${PROJECT_DIR}/results/bam"
VCF_DIR="${PROJECT_DIR}/results/vcf"
PLOTS_DIR="${PROJECT_DIR}/results/plots"
TABLES_DIR="${PROJECT_DIR}/results/tables"

SAMPLE_METADATA="${PROJECT_DIR}/data/metadata/sample_metadata.tsv"
POPMAP="${PROJECT_DIR}/data/metadata/popmap.tsv"
INV_BED="${PROJECT_DIR}/data/inversions/inversions_len_ge50_PASS.bed"

mkdir -p "${TRIMMED_FASTQ_DIR}" "${BAM_DIR}" "${VCF_DIR}" "${PLOTS_DIR}" "${TABLES_DIR}"

