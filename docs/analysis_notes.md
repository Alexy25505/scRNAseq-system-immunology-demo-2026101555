# 分析记录

[scRNAseq-system-immunology-demo-2026101555](../README.md) · 医学组学与系统免疫学 · 单细胞 RNA 测序

本记录对应课程示例脚本，列出运行条件和参数。未提供实测矩阵，故未记录细胞数、分群数或差异分析结果。

## 01　创建对象

使用 R 和 Seurat，脚本还会加载 dplyr、ggplot2 和 patchwork。输入目录为 `data/raw/filtered_feature_bc_matrix/`。若 `Read10X` 返回多种数据，第一步只选取 `Gene Expression` 矩阵。

| 环节 | 参数 | 含义 |
| --- | --- | --- |
| 基因初筛 | `min.cells = 3` | 保留在至少 3 个细胞中检出的基因 |
| 细胞初筛 | `min.features = 200` | 保留至少检出 200 个基因的细胞 |
| 线粒体比例 | `pattern = "^MT-"` | 按人源基因符号计算 `percent.mt`，单位为百分比 |

`01_raw_seurat_object.rds` 已经过初筛。第二个脚本的质控小提琴图展示的是该对象中每个细胞检出的基因数、总计数和线粒体比例。

## 02　质控与聚类

| 环节 | 脚本设置 |
| --- | --- |
| 二次过滤 | 同时满足 `nFeature_RNA > 200`、`nFeature_RNA < 6000` 和 `percent.mt < 10` |
| 标准化与特征选择 | `NormalizeData` 使用默认参数，`FindVariableFeatures` 使用 `vst`，目标为 3000 个高变基因 |
| 缩放与降维 | `ScaleData` 后运行 PCA，`npcs = 50` |
| 邻居图与聚类 | 使用第 1 至 30 个主成分，`resolution = 0.5` |
| UMAP | `dims = 1:30`，与构建邻居图所用范围一致 |
| 随机数 | 第二个脚本开头设置 `set.seed(42)` |

初筛保留恰好检出 200 个基因的细胞，二次过滤会将其去除。主分支按讲义第 19 步将线粒体比例上限从 15% 改为 10%，用于演示参数修改与版本追踪。更换数据时，应先核对物种、组织来源、测序深度和质控分布。小鼠常用的线粒体基因前缀为 `mt-`。

## 03　标记基因与图表

`FindAllMarkers` 采用 `only.pos = TRUE`、`min.pct = 0.25` 和 `logfc.threshold = 0.25`，将每个簇相对其他细胞的正向标记基因写入 `results/tables/cluster_markers.csv`。

点图比较脚本预设的候选基因。特征图单独展示 `CD3D`、`MS4A1`、`LYZ` 和 `NKG7`。预设基因与统计筛选得到的基因表来源不同，图上的簇编号本身不能确定细胞类型。

## 复现记录

再次运行会写入相同的输出路径。比较两个版本时，先单独保存上一版结果，同时记录 Git 提交号、输入数据版本和 R 的 `sessionInfo()`。
