# 06 LD And Recombination

This folder compares LD and recombination-rate summaries between inversion and non-inversion windows.

Run:

```bash
sbatch 01_run_poplddecay.sbatch
bash 02_summarize_ld_windows.sh
sbatch 03_run_relernn.sbatch
bash 04_overlap_recombination_with_inversions.sh
Rscript 05_plot_ld_recombination.R
```

