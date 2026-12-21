# scRNAseq-system-immunology-demo-2026101555

本项目是医学组学与系统免疫学课程的 GitHub 练习。两个 R 脚本使用 Seurat 处理人源单细胞 RNA 测序数据，从 10X 表达矩阵生成细胞聚类图和各簇的标记基因表，供比较不同细胞群的表达特征。

## 分析流程

| 顺序 | 脚本 | 主要工作 |
| --- | --- | --- |
| 01 | [创建 Seurat 对象](scripts/01_create_seurat_object.R) | 读入 10X 矩阵，初筛基因和细胞，计算线粒体转录本占比，保存对象。 |
| 02 | [质控、聚类与标记基因分析](scripts/02_qc_cluster_marker.R) | 绘制质控图，过滤细胞，标准化并筛选高变基因，完成 PCA、聚类和 UMAP，再导出标记基因表及表达图。 |

质控阈值、主成分范围和标记基因筛选条件见[分析记录](docs/analysis_notes.md)。

## 本地目录

```text
scRNAseq-system-immunology-demo-2026101555/
├── README.md
├── .gitignore
├── scripts/
│   ├── 01_create_seurat_object.R
│   └── 02_qc_cluster_marker.R
├── docs/
│   └── analysis_notes.md
├── data/
│   ├── raw/
│   └── metadata/
├── results/
│   ├── objects/
│   └── tables/
└── figures/
    └── figure1/
```

Git 只跟踪上面列出的五个文件。克隆仓库后，需自行准备输入目录和数据。脚本会创建输出目录。

## 运行方法

1. 安装 R。在 R 控制台中安装依赖，已有这些包时可跳过。

   ```r
   install.packages(c("Seurat", "dplyr", "ggplot2", "patchwork"))
   ```

2. 将同一样本的三个 10X 文件放入项目根目录下的 `data/raw/filtered_feature_bc_matrix/`。

   ```text
   data/raw/filtered_feature_bc_matrix/
   ├── barcodes.tsv.gz
   ├── features.tsv.gz
   └── matrix.mtx.gz
   ```

3. 在项目根目录打开终端，依次执行以下命令。第一步成功生成原始对象后再执行第二步。

   ```bash
   Rscript scripts/01_create_seurat_object.R
   Rscript scripts/02_qc_cluster_marker.R
   ```

## 预期输出

| 路径 | 内容 |
| --- | --- |
| `results/objects/01_raw_seurat_object.rds` | 初筛后带有线粒体占比的对象 |
| `results/objects/02_processed_seurat_object.rds` | 含聚类标签和降维坐标的对象 |
| `results/tables/cluster_markers.csv` | 各簇的正向标记基因 |
| `figures/figure1/QC_violin_before_filtering.pdf` | 二次过滤前的质控指标分布 |
| `figures/figure1/UMAP_clusters.pdf` | 按簇着色的 UMAP 图 |
| `figures/figure1/marker_dotplot.pdf` | 各簇中候选标记基因的表达比例和平均表达水平 |
| `figures/figure1/featureplot_marker_genes.pdf` | 选定基因在 UMAP 上的表达分布 |

本仓库按课程讲义《08-Github的基础使用》整理，未附带样本或实测结果。[忽略规则](.gitignore)将原始数据、样本信息、Seurat 对象和临时文件保留在本地。
