source("../../config.R")

library(tidyverse)

ld <- read_tsv(file.path(project_dir, "results/ld/genome_meanLD_50000bp_invflag.tsv"), show_col_types = FALSE)
recomb <- read_tsv(file.path(project_dir, "results/relernn/recombination_windows_invflag.tsv"), show_col_types = FALSE)

p1 <- ggplot(ld, aes(region_class, mean_r2, fill = region_class)) +
  geom_boxplot(outlier.size = 0.4) +
  theme_bw() +
  guides(fill = "none") +
  labs(x = NULL, y = expression("Mean LD (" * r^2 * ")"))

p2 <- ggplot(recomb, aes(region_class, recombination_rate, fill = region_class)) +
  geom_boxplot(outlier.size = 0.4) +
  theme_bw() +
  guides(fill = "none") +
  labs(x = NULL, y = "Recombination rate")

ggsave(file.path(plots_dir, "ld_inversion_background.pdf"), p1, width = 4, height = 4)
ggsave(file.path(plots_dir, "ld_inversion_background.tiff"), p1, width = 4, height = 4, dpi = 600)
ggsave(file.path(plots_dir, "recombination_inversion_background.pdf"), p2, width = 4, height = 4)
ggsave(file.path(plots_dir, "recombination_inversion_background.tiff"), p2, width = 4, height = 4, dpi = 600)

