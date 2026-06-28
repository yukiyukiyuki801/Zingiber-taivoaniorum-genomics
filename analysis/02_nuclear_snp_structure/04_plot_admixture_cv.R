source("../../config.R")

library(tidyverse)

admixture_dir <- file.path(project_dir, "results/admixture")
logs <- list.files(admixture_dir, pattern = "admixture_K[0-9]+\\.log$", full.names = TRUE)

cv <- map_dfr(logs, function(path) {
  txt <- readLines(path, warn = FALSE)
  line <- txt[grepl("CV error", txt)]
  tibble(
    K = as.integer(gsub(".*K([0-9]+).*", "\\1", basename(path))),
    cv_error = as.numeric(gsub(".*: ", "", line))
  )
}) %>% arrange(K)

write_tsv(cv, file.path(tables_dir, "admixture_cv.tsv"))

p <- ggplot(cv, aes(K, cv_error)) +
  geom_line(color = "grey30") +
  geom_point(size = 2) +
  scale_x_continuous(breaks = cv$K) +
  theme_bw() +
  labs(x = "K", y = "Cross-validation error")

ggsave(file.path(plots_dir, "admixture_cv.pdf"), p, width = 4, height = 3)
ggsave(file.path(plots_dir, "admixture_cv.tiff"), p, width = 4, height = 3, dpi = 600)

