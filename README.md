# Zingiber Genomic Analyses

This repository contains cleaned analysis code for the genomic analyses used in the Zingiber manuscript. The code is organized by analysis type and uses configurable paths so it can be run on a cluster or local workstation with the required software installed.

Large input files are not included. Set paths to FASTQ, BAM, VCF, reference genome, annotation, and environmental raster files in `config_template.sh` and `config_template.R`.

## Contents

- `analysis/00_metadata`: sample metadata and current species-name standardization.
- `analysis/01_read_processing_variant_calling`: read trimming, alignment, BAM processing, SNP calling, SNP filtering, and LD pruning.
- `analysis/02_nuclear_snp_structure`: PCA, IBS distance, IQ-TREE, and ADMIXTURE.
- `analysis/03_diversity_fst_dxy`: Stacks, pixy, FST/dXY outlier windows, and inversion-overlap permutation plots.
- `analysis/04_introgression`: genome-wide Dsuite, inversion-region Dsuite, and TreeMix.
- `analysis/05_inversions`: DELLY inversion calls, filtering, repeat overlap, support summaries, genotype plots, local PCA, and gene annotation.
- `analysis/06_ld_recombination`: LD and recombination-rate comparisons inside and outside inversion regions.
- `analysis/07_environment_niche`: environmental table construction and environmental PCA/plotting.
- `data/metadata`: small metadata tables.
- `data/results`: small final summary tables used by plotting scripts.

## Basic Use

1. Copy `config_template.sh` to `config.sh` and edit paths.
2. Copy `config_template.R` to `config.R` and edit paths.
3. Run scripts in each analysis folder in numeric order.

Most shell scripts are written for SLURM. Submit them with `sbatch` after checking module names on your cluster.

## Software

Main software used by these scripts:

- fastp
- BWA
- SAMtools
- BCFtools
- VCFtools
- PLINK
- Picard
- GATK 3
- IQ-TREE
- ADMIXTURE
- Stacks
- pixy
- Dsuite
- TreeMix
- DELLY
- RepeatMasker
- BEDTools
- PopLDdecay
- ReLERNN
- R packages: `tidyverse`, `ggplot2`, `SNPRelate`, `gdsfmt`, `ape`, `ggtree`, `patchwork`, `pheatmap`

## Naming

Final tables and plots use current paper species names:

- `Z. taivoanorum`
- `Z. chengii`
- `Z. shuanglongense`
- `Z. oligophyllum`
- `Z. mioga`
- `Z. pleiostachyum`

