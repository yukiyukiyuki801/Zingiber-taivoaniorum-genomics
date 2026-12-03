# Copy this file to config.R and edit paths before running R scripts.

project_dir <- "/path/to/Zingiber_project"

metadata_file <- file.path(project_dir, "data/metadata/sample_metadata.tsv")
environment_file <- file.path(project_dir, "data/metadata/sample_environment_map.tsv")

tables_dir <- file.path(project_dir, "results/tables")
plots_dir <- file.path(project_dir, "results/plots")

dir.create(tables_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(plots_dir, recursive = TRUE, showWarnings = FALSE)

species_colors <- c(
  "Z. taivoanorum" = "#D55E00",
  "Z. chengii" = "#0072B2",
  "Z. shuanglongense" = "#009E73",
  "Z. oligophyllum" = "#CC79A7",
  "Z. mioga" = "#E69F00",
  "Z. pleiostachyum" = "#56B4E9"
)

