# Analysis notes

## Project

[scRNAseq-system-immunology-demo-2026101555](../README.md)

## Research field

Medical omics and systems immunology.

## Data type

Human single-cell RNA sequencing (scRNA-seq) counts in 10X Genomics format.

## Main software

R with Seurat, dplyr, ggplot2 and patchwork.

## Input data

The first script reads `data/raw/filtered_feature_bc_matrix/`. If `Read10X` returns several matrices, the script selects `Gene Expression`.

## QC parameters

| Step | Setting | Interpretation |
| --- | --- | --- |
| Gene filter | `min.cells = 3` | Keep genes detected in at least three cells. |
| Initial cell filter | `min.features = 200` | Keep cells with at least 200 detected genes. |
| Mitochondrial counts | `pattern = "^MT-"` | Calculate the percentage of counts from human mitochondrial genes. |
| Second cell filter | `nFeature_RNA > 200`, `nFeature_RNA < 6000` and `percent.mt < 10` | Keep cells that meet all three conditions. |

The violin plots show detected genes, total counts and mitochondrial percentage after the initial filters. A cell with exactly 200 detected genes passes the first cell filter but fails the second.

Step 19 of the tutorial demonstrates version tracking by changing the mitochondrial cutoff from 15% to 10%. Review these settings for each tissue, species and sequencing depth. Mouse mitochondrial gene symbols usually start with `mt-`.

## Dimensional reduction and clustering parameters

| Step | Setting |
| --- | --- |
| Random seed | `set.seed(42)` at the start of the second script |
| Normalization | `NormalizeData` with default settings |
| Variable features | `selection.method = "vst"` and `nfeatures = 3000` |
| Scaling and PCA | `ScaleData` followed by `RunPCA` with `npcs = 50` |
| Neighbor graph | `dims = 1:30` |
| Clustering | `resolution = 0.8` |
| UMAP | `dims = 1:30` |

## Marker gene analysis

`FindAllMarkers` compares each cluster with the remaining cells using `only.pos = TRUE`, `min.pct = 0.25` and `logfc.threshold = 0.25`. The script saves the results to `results/tables/cluster_markers.csv`.

The dot plot uses a predefined panel of candidate markers. The feature plots show `CD3D`, `MS4A1`, `LYZ` and `NKG7`. Cluster numbers alone do not identify cell types.

## Notes

The `revision_1` branch changes the clustering resolution from 0.5 on `main` to 0.8 and keeps the other settings fixed. To compare the branches, use the same input object and record the number of clusters, cells per cluster and marker tables for each run.

Each run writes to the same output paths. Save previous results separately before rerunning the workflow. Record the Git commit, input data version and R `sessionInfo()` for each run. No sample matrix or measured results accompany this exercise.
