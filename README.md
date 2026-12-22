# scRNAseq-system-immunology-demo-2026101555

## Project overview

This course project uses Seurat to explore differences in gene expression across immune cell clusters. Two R scripts take a human single-cell RNA sequencing (scRNA-seq) count matrix from 10X Genomics and produce quality control plots, a UMAP visualization and a table of marker genes for each cluster.

## Research field

Medical omics and systems immunology.

## Analysis workflow

1. [01_create_seurat_object.R](scripts/01_create_seurat_object.R) reads the count matrix, applies initial filters, creates a Seurat object and calculates the percentage of mitochondrial counts per cell.
2. [02_qc_cluster_marker.R](scripts/02_qc_cluster_marker.R) plots quality control metrics, filters cells, normalizes expression, selects variable genes and runs PCA. It then clusters cells, visualizes them with UMAP and identifies marker genes.

See the [analysis notes](docs/analysis_notes.md) for the parameters used on this branch.

## Directory structure

```text
scRNAseq-system-immunology-demo-2026101555/
│
├── README.md
├── .gitignore
│
├── scripts/
│   ├── 01_create_seurat_object.R
│   └── 02_qc_cluster_marker.R
│
├── data/
│   ├── raw/
│   └── metadata/
│
├── results/
│   ├── objects/
│   └── tables/
│
├── figures/
│   └── figure1/
│
└── docs/
    └── analysis_notes.md
```

Git tracks the two scripts, this README, the analysis notes and [.gitignore](.gitignore). The scripts create the output directories when they run.

## Input data

Create `data/raw/filtered_feature_bc_matrix/` under the project root and place all three files from the same sample there.

```text
data/raw/filtered_feature_bc_matrix/
├── barcodes.tsv.gz
├── features.tsv.gz
└── matrix.mtx.gz
```

## Running order

Install R and run the following command in the R console if the packages are missing.

```r
install.packages(c("Seurat", "dplyr", "ggplot2", "patchwork"))
```

Run these commands from the project root in a terminal. The second script reads the object saved by the first.

```bash
Rscript scripts/01_create_seurat_object.R
Rscript scripts/02_qc_cluster_marker.R
```

## Output files

| Expected file | Contents |
| --- | --- |
| `results/objects/01_raw_seurat_object.rds` | Seurat object after initial filtering |
| `results/objects/02_processed_seurat_object.rds` | Processed object with cluster labels and embeddings |
| `results/tables/cluster_markers.csv` | Positive markers by cluster |
| `figures/figure1/QC_violin_before_filtering.pdf` | Distributions of cell quality metrics before the second filter |
| `figures/figure1/UMAP_clusters.pdf` | UMAP colored by cluster |
| `figures/figure1/marker_dotplot.pdf` | Average expression and percentage of cells expressing each selected gene by cluster |
| `figures/figure1/featureplot_marker_genes.pdf` | Expression of selected genes on the UMAP |

## Notes

This repository follows the GitHub course tutorial. It contains no sample data or experimental results. Keep raw data, sample metadata, large Seurat objects and temporary files on your local machine.
