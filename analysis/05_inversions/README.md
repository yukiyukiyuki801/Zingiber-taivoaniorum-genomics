# 05 Inversions

This folder reproduces candidate inversion detection, filtering, support summaries, repeat-overlap summaries, plotting, local PCA, and gene annotation.

Run:

```bash
sbatch 01_call_inversions_delly.sbatch
bash 02_filter_inversions.sh
python3 03_make_inversion_support_table.py --vcf /path/to/inversions.vcf --out /path/to/inversion_support.tsv
python3 04_repeatmasker_overlap.py --inversions /path/to/inversions.bed --repeat-bed /path/to/repeats.bed --out /path/to/repeat_overlap.tsv
Rscript 05_plot_inversion_positions.R
Rscript 06_plot_inversion_genotypes.R
bash 07_run_local_pca.sh
bash 08_annotate_inversion_genes.sh
```

