source("../../config.R")

library(tidyverse)

gt_file <- file.path(project_dir, "data/inversions/inversions.gt.tsv")
metadata <- read_tsv(metadata_file, show_col_types = FALSE)
gt <- read_tsv(gt_file, show_col_types = FALSE)

long <- gt %>%
  pivot_longer(-inversion_id, names_to = "sample_id", values_to = "genotype") %>%
  left_join(metadata, by = "sample_id") %>%
  mutate(species = factor(species, levels = names(species_colors)))

p <- ggplot(long, aes(sample_id, inversion_id, fill = genotype)) +
  geom_tile(color = "white", linewidth = 0.1) +
  facet_grid(. ~ species, scales = "free_x", space = "free_x") +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 90, hjust = 1, vjust = 0.5)) +
  labs(x = NULL, y = "Inversion", fill = "Genotype")

ggsave(file.path(plots_dir, "inversion_genotype_heatmap.pdf"), p, width = 8, height = 7)
ggsave(file.path(plots_dir, "inversion_genotype_heatmap.tiff"), p, width = 8, height = 7, dpi = 600)

