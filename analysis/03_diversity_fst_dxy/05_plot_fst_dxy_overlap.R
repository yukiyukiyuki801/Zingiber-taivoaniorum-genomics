source("../../config.R")

library(tidyverse)

overlap_file <- file.path(tables_dir, "fst_dxy_inversion_overlap_summary.tsv")
df <- read_tsv(overlap_file, show_col_types = FALSE)

set.seed(20260627)

permute_overlap <- function(n_windows, n_outliers, n_inversions, n_perm = 10000) {
  replicate(n_perm, {
    outlier <- sample.int(n_windows, n_outliers)
    inv_windows <- sample.int(n_windows, n_inversions)
    mean(inv_windows %in% outlier)
  })
}

plot_df <- df %>%
  rowwise() %>%
  mutate(
    observed_ratio = observed_overlap / n_inversions,
    null_95 = quantile(
      permute_overlap(n_windows, n_outlier_windows, n_inversions),
      0.95,
      na.rm = TRUE
    )
  ) %>%
  ungroup() %>%
  mutate(metric = recode(metric, "fst" = "FST", "dxy" = "dXY"))

p <- ggplot(plot_df, aes(comparison, observed_ratio * 100, fill = metric)) +
  geom_col(position = position_dodge(width = 0.7), width = 0.6) +
  geom_errorbar(
    aes(ymin = null_95 * 100, ymax = null_95 * 100, group = metric),
    position = position_dodge(width = 0.7),
    width = 0.45,
    color = "red",
    linetype = "dashed"
  ) +
  theme_bw() +
  labs(x = NULL, y = "Inversions overlapping outlier windows (%)", fill = "Metric")

ggsave(file.path(plots_dir, "fst_dxy_inversion_overlap.pdf"), p, width = 6, height = 4)
ggsave(file.path(plots_dir, "fst_dxy_inversion_overlap.tiff"), p, width = 6, height = 4, dpi = 600)

