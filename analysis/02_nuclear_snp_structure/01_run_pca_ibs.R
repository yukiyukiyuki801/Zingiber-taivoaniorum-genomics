source("../../config.R")

library(SNPRelate)
library(gdsfmt)
library(tidyverse)
pheatmap_available <- requireNamespace("pheatmap", quietly = TRUE)

vcf_file <- file.path(project_dir, "results/vcf/ld_pruned/merge.filtered.14sample_ld_pruned.vcf.gz")
gds_file <- file.path(project_dir, "results/vcf/ld_pruned/merge.filtered.14sample_ld_pruned.gds")
metadata <- read_tsv(metadata_file, show_col_types = FALSE)

snpgdsVCF2GDS(vcf_file, gds_file, method = "biallelic.only")
gds <- snpgdsOpen(gds_file)
on.exit(snpgdsClose(gds), add = TRUE)

pca <- snpgdsPCA(gds, autosome.only = FALSE, missing.rate = NaN)
pca_df <- tibble(
  sample_id = pca$sample.id,
  PC1 = pca$eigenvect[, 1],
  PC2 = pca$eigenvect[, 2]
) %>%
  left_join(metadata, by = "sample_id")

write_tsv(pca_df, file.path(tables_dir, "pca_scores.tsv"))

p <- ggplot(pca_df, aes(PC1, PC2, color = species)) +
  geom_point(size = 3) +
  scale_color_manual(values = species_colors) +
  theme_bw() +
  labs(x = "PC1", y = "PC2", color = "Species")

ggsave(file.path(plots_dir, "pca_species.pdf"), p, width = 5, height = 4)
ggsave(file.path(plots_dir, "pca_species.tiff"), p, width = 5, height = 4, dpi = 600)

ibs <- snpgdsIBS(gds, autosome.only = FALSE, num.thread = 4)
ibs_dist <- 1 - ibs$ibs
rownames(ibs_dist) <- colnames(ibs_dist) <- ibs$sample.id
write.table(ibs_dist, file.path(tables_dir, "ibs_distance_matrix.tsv"), sep = "\t", quote = FALSE)

if (pheatmap_available) {
  ann <- metadata %>% select(sample_id, species) %>% column_to_rownames("sample_id")
  pheatmap::pheatmap(
    ibs_dist,
    annotation_row = ann,
    annotation_col = ann,
    filename = file.path(plots_dir, "ibs_heatmap.pdf"),
    width = 6,
    height = 5
  )
}

