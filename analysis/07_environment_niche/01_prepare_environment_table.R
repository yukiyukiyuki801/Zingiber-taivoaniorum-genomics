source("../../config.R")

library(tidyverse)

env <- read_tsv(environment_file, show_col_types = FALSE) %>%
  mutate(species = factor(species, levels = names(species_colors)))

write_tsv(env, file.path(tables_dir, "sample_environment_table.tsv"))

