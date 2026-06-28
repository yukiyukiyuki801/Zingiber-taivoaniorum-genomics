#!/usr/bin/env bash
set -euo pipefail

source ../../config.sh

SAMPLES="${1:-samples.txt}"

while read -r SAMPLE; do
  [ -z "${SAMPLE}" ] && continue
  fastp \
    -i "${RAW_FASTQ_DIR}/${SAMPLE}_1.fq.gz" \
    -I "${RAW_FASTQ_DIR}/${SAMPLE}_2.fq.gz" \
    -o "${TRIMMED_FASTQ_DIR}/${SAMPLE}_filtered_1.fq.gz" \
    -O "${TRIMMED_FASTQ_DIR}/${SAMPLE}_filtered_2.fq.gz" \
    --thread "${THREADS}" \
    --html "${TRIMMED_FASTQ_DIR}/${SAMPLE}.fastp.html" \
    --json "${TRIMMED_FASTQ_DIR}/${SAMPLE}.fastp.json"
done < "${SAMPLES}"

