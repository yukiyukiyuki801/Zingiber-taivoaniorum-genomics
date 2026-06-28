source("../../config.R")

library(tidyverse)

chr_file <- file.path(project_dir, "data/reference/genome_lengths_sorted.bed")
inv_file <- file.path(project_dir, "data/inversions/inversions_len_ge50_PASS.bed")

chr <- read_tsv(chr_file, col_names = c("chromosome", "start", "end"), show_col_types = FALSE)
inv <- read_tsv(inv_file, col_names = c("chromosome", "start", "end", "inversion_id"), show_col_types = FALSE)

chr <- chr %>% filter(chromosome %in% unique(inv$chromosome))
chr$chromosome <- factor(chr$chromosome, levels = chr$chromosome)
inv$chromosome <- factor(inv$chromosome, levels = levels(chr$chromosome))

p <- ggplot() +
  geom_rect(
    data = chr,
    aes(xmin = start, xmax = end, ymin = as.numeric(chromosome) - 0.2, ymax = as.numeric(chromosome) + 0.2),
    fill = "grey90"
  ) +
  geom_rect(
    data = inv,
    aes(xmin = start, xmax = end, ymin = as.numeric(chromosome) - 0.2, ymax = as.numeric(chromosome) + 0.2),
    fill = "red"
  ) +
  scale_y_continuous(breaks = seq_along(levels(chr$chromosome)), labels = levels(chr$chromosome)) +
  theme_bw() +
  labs(x = "Position (bp)", y = "Chromosome")

ggsave(file.path(plots_dir, "inversions_on_chromosomes.pdf"), p, width = 7, height = 5)
ggsave(file.path(plots_dir, "inversions_on_chromosomes.tiff"), p, width = 7, height = 5, dpi = 600)

