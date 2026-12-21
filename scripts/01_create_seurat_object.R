# 01_create_seurat_object.R
# Purpose:
#   Load 10X Genomics scRNA-seq data and create a Seurat object.
#
# Input:
#   data/raw/filtered_feature_bc_matrix/
#
# Output:
#   results/objects/01_raw_seurat_object.rds

library(Seurat)
library(dplyr)

# 1. Set input path
data_dir <- "data/raw/filtered_feature_bc_matrix"

if (!dir.exists(data_dir)) {
  stop("Missing input directory: ", data_dir, ". See README.md for the three input files.")
}
dir.create("results/objects", recursive = TRUE, showWarnings = FALSE)

# 2. Read 10X matrix
counts <- Read10X(data.dir = data_dir)
if (is.list(counts)) {
  if (!"Gene Expression" %in% names(counts)) {
    stop("No Gene Expression matrix was found in the input.")
  }
  counts <- counts[["Gene Expression"]]
}

# 3. Create Seurat object
seu <- CreateSeuratObject(
  counts = counts,
  project = "scRNAseq_system_immunology_demo",
  min.cells = 3,
  min.features = 200
)

# 4. Calculate mitochondrial gene percentage
# Human data usually use pattern = "^MT-"
# Mouse data usually use pattern = "^mt-"
seu[["percent.mt"]] <- PercentageFeatureSet(
  seu,
  pattern = "^MT-"
)

# 5. Save raw Seurat object
saveRDS(
  seu,
  file = "results/objects/01_raw_seurat_object.rds"
)
