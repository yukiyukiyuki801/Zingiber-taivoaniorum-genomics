source("../../config.R")

library(tidyverse)

env <- read_tsv(file.path(tables_dir, "sample_environment_table.tsv"), show_col_types = FALSE)
env_vars <- c("elevation", sprintf("BIO%02d", 1:19))

pca_input <- env %>%
  select(sample_id, species, all_of(env_vars)) %>%
  drop_na()

pca <- prcomp(pca_input %>% select(all_of(env_vars)), center = TRUE, scale. = TRUE)
scores <- as_tibble(pca$x[, 1:2]) %>%
  bind_cols(pca_input %>% select(sample_id, species), .)

write_tsv(scores, file.path(tables_dir, "environment_pca_scores.tsv"))
write_tsv(
  as_tibble(pca$rotation[, 1:2], rownames = "variable"),
  file.path(tables_dir, "environment_pca_loadings.tsv")
)

