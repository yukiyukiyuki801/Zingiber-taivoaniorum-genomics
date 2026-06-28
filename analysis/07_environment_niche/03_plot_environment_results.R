source("../../config.R")

library(tidyverse)

scores <- read_tsv(file.path(tables_dir, "environment_pca_scores.tsv"), show_col_types = FALSE) %>%
  mutate(species = factor(species, levels = names(species_colors)))

p <- ggplot(scores, aes(PC1, PC2, color = species)) +
  geom_point(size = 3) +
  scale_color_manual(values = species_colors) +
  theme_bw() +
  labs(color = "Species")

ggsave(file.path(plots_dir, "environment_pca.pdf"), p, width = 5, height = 4)
ggsave(file.path(plots_dir, "environment_pca.tiff"), p, width = 5, height = 4, dpi = 600)

