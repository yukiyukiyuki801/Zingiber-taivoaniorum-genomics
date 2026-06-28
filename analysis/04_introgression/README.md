# 04 Introgression

This folder contains Dsuite and TreeMix workflows used to test historical introgression.

Run:

```bash
sbatch 01_run_genomewide_dsuite.sbatch
python3 02_make_inversion_region_vcfs.py --vcf /path/to/input.vcf.gz --inversions /path/to/inversions.bed --out-dir /path/to/inversion_vcfs
sbatch 03_run_inversion_dsuite.sbatch
python3 04_summarize_dsuite_results.py --results-dir /path/to/dsuite_results --out /path/to/summary.tsv
bash 05_run_treemix.sh
```

Use the species tree and popmap matching the manuscript.

