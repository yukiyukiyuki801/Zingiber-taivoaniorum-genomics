# 03 Diversity, FST, And dXY

This folder reproduces species diversity summaries, pixy FST/dXY windows, outlier-window overlap with inversion regions, and the permutation barplot.

Run:

```bash
sbatch 01_run_stacks_populations.sbatch
sbatch 02_run_pixy_windows.sbatch
python3 03_identify_outlier_windows.py --pixy-table /path/to/pixy.tsv --metric avg_wc_fst --out /path/to/outliers.bed
python3 04_overlap_outliers_with_inversions.py --windows /path/to/windows.bed --inversions /path/to/inversions.bed --out /path/to/overlap.tsv
Rscript 05_plot_fst_dxy_overlap.R
```

