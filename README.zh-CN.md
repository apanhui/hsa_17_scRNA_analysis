## 17 samples - Homo sapiens - scRNAseq 单细胞生信分析脚本

## 项目概述

整理并归档本项目( 17 samples - Homo sapiens - scRNAseq )单细胞转录组分析过程中使用的主要脚本、参数配置和可视化代码，涵盖：

- 单细胞基础流程（Cell Ranger、DoubletFinder、Seurat 质控、降维、聚类、标志基因分析）
- cNMF 基因表达程序分析、模块基因富集分析、GSVA 分析及 GSVA 热图
- 基因集评分（AddModuleScore）及评分结果小提琴图可视化
- 细胞亚群比例差异统计及 boxplot 可视化
- miloR 邻域差异分析
- inferCNV、CNV score 计算及小提琴图、组间差异分析、scDiffer 差异表达分析
- scVelo RNA 速率分析及 scTraj 拟时轨迹分析
- 细胞通讯分析（CellPhoneDB / CellChat）及差异通讯热图、网络图可视化
- CD8+ T 细胞 TCR 克隆扩增与克隆转移分析

## 目录总览

| 目录 | 分析内容 | 主要来源 |
| --- | --- | --- |
| `1.pipeline` | 单细胞基础分析流程：Cell Ranger、DoubletFinder、Seurat 预处理与分析 |
| `2.cNMF` | cNMF 程序鉴定与合并、模块基因富集、GSVA 及模块 GSVA 热图 |
| `3.Scoring` | 基因集评分（AddModuleScore）及评分小提琴图 |
| `4.ClusterStats` | 细胞亚群比例差异统计（均值比较、卡方检验、Ro/e）及 boxplot |
| `5.miloR` | miloR 邻域差异分析、邻域图与蜂群图绘制 |
| `6.CNV_Diff` | inferCNV、CNV score 及小提琴图、组间差异统计、scDiffer |
| `7.scVelo_scTraj` | scTraj 拟时分析（Monocle2）与 scVelo RNA 速率分析 |
| `8.Interaction` | Aldoa 高/低分组、CellPhoneDB / CellChat 细胞通讯分析及差异重绘 |
| `9.CD8clonal` | CD8+ T 细胞 TCR 克隆频率分组、克隆扩增与 Startrac 克隆转移分析 |

## 目录结构

```text
result
├── 1.pipeline
│   ├── Doublet.R
│   ├── parameter.yaml
│   ├── run_cellranger.sh
│   ├── run_doubletfinder.sh
│   ├── run_seurat.sh
│   ├── sample_list.txt
│   ├── Seurat_lib.R
│   └── Seurat.R
├── 2.cNMF
│   ├── cNMF
│   │   ├── 1.Split
│   │   │   ├── GetRawMtx.R
│   │   │   ├── samples.list
│   │   │   ├── submit.sh
│   │   │   └── work.sh
│   │   ├── 2.Merge
│   │   │   ├── Plot.R
│   │   │   ├── reform.py
│   │   │   └── work.sh
│   │   └── 3.Enrich
│   │       ├── fmt.py
│   │       ├── GetGene.py
│   │       ├── Module1.list
│   │       ├── Module2.list
│   │       ├── Module3.list
│   │       ├── Module4.list
│   │       ├── Module5.list
│   │       └── work.sh
│   ├── demo
│   │   ├── all.gsva.demo.tsv
│   │   ├── allPearson.demo.tsv
│   │   ├── ANR1.top50.demo.tsv
│   │   ├── plot.gsva.demo.tsv
│   │   ├── plot.xls.demo.tsv
│   │   └── result.xls.demo.tsv
│   └── GSVA
│       ├── gsva
│       │   ├── gsva_lib.R
│       │   ├── gsva.R
│       │   ├── hallmarkcancersea.gmt
│       │   └── work.sh
│       ├── heatmap1
│       │   ├── order.list
│       │   ├── Plot2.R
│       │   ├── Plot.R
│       │   └── work.sh
│       └── heatmap2
│           ├── pheatmap.r
│           ├── plot.glist
│           ├── SortIndex.py
│           ├── target.pathways
│           └── work.sh
├── 3.Scoring
│   ├── demo
│   │   ├── AddModuleScore.score.demo.tsv
│   │   ├── Exhaustion.plot.demo.tsv
│   │   ├── Infiltrating.plot.demo.tsv
│   │   └── Exhaustion.plot.demo.tsv
│   ├── AddModuleScore1
│   │   ├── Non-Responder-vs-Responder
│   │   │   ├── CD4
│   │   │   │   ├── Exhaustion.glist
│   │   │   │   ├── group.dict
│   │   │   │   ├── Infiltrating.glist
│   │   │   │   ├── Plot.R
│   │   │   │   ├── regroup.py
│   │   │   │   ├── Seurat.R
│   │   │   │   └── work.sh
│   │   │   └── CD8
│   │   │       ├── Exhaustion.glist
│   │   │       ├── group.dict
│   │   │       ├── Infiltrating.glist
│   │   │       ├── Plot.R
│   │   │       ├── regroup.py
│   │   │       ├── Seurat.R
│   │   │       └── work.sh
│   │   └── Post-NR-vs-Post-R
│   │       ├── CD4
│   │       │   ├── Exhaustion.glist
│   │       │   ├── Exhaustion.sym
│   │       │   ├── group.dict
│   │       │   ├── Infiltrating.glist
│   │       │   ├── Infiltrating.sym
│   │       │   ├── Plot.R
│   │       │   ├── regroup.py
│   │       │   ├── Seurat.R
│   │       │   └── work.sh
│   │       └── CD8
│   │           ├── Exhaustion.glist
│   │           ├── group.dict
│   │           ├── Infiltrating.glist
│   │           ├── Plot.R
│   │           ├── regroup.py
│   │           ├── Seurat.R
│   │           └── work.sh
│   ├── AddModuleScore2
│   │   ├── CD4T
│   │   │   ├── cluster.dict
│   │   │   ├── Exhaustion.glist
│   │   │   ├── Exhaustion.sym
│   │   │   ├── Infiltrating.glist
│   │   │   ├── Infiltrating.sym
│   │   │   ├── Seurat.R
│   │   │   └── work.sh
│   │   └── CD8T
│   │       ├── cluster.dict
│   │       ├── Exhaustion.glist
│   │       ├── Infiltrating.glist
│   │       ├── Seurat.R
│   │       └── work.sh
│   └── ViolinPlot
│       ├── CD4T
│       │   ├── Plot.R
│       │   └── work.sh
│       └── CD8T
│           ├── Plot.R
│           └── work.sh
├── 4.ClusterStats
│   ├── demo
│   │   ├── 1.StatCompareMeans
│   │   │   ├── Non-Responder-vs-Responder.plot.xls
│   │   │   └── Post-NR-vs-Post-R.plot.xls
│   │   ├── 2.Chisq
│   │   │   ├── Non-Responder-vs-Responder.plot.xls
│   │   │   └── Post-NR-vs-Post-R.plot.xls
│   │   ├── 3.Roe
│   │   │   ├── Non-Responder-vs-Responder.plot.xls
│   │   │   └── Post-NR-vs-Post-R.plot.xls
│   │   ├── group.dict.Non-Responder-vs-Responder.tsv
│   │   └── group.dict.Post-NR-vs-Post-R.tsv
│   ├── diff
│   │   ├── 1.StatCompareMeans
│   │   │   └── work.sh
│   │   ├── 2.Chisq
│   │   │   └── work.sh
│   │   └── 3.Roe
│   │       ├── step1.sh
│   │       └── step2.sh
│   └── supporting_scripts
│       ├── Chisq_BoxPlot_Plot.R
│       ├── clean.py
│       ├── DiffTest_BoxPlot_Plot.R
│       ├── FillBlank.py
│       ├── NR_GroupDiff_BoxPlot_Plot.R
│       ├── regroup.py
│       ├── Roe_Seurat.R
│       ├── SetGroup.py
│       └── statsRoe.r
├── 5.miloR
│   ├── demo
│   │   ├── clusters.list
│   │   ├── draw.tmp.demo.tsv
│   │   ├── line.demo.tsv
│   │   ├── Non-Responder-vs-Responder.testNhoods.results.demo.tsv
│   │   └── Post-NR-vs-Post-R.testNhoods.results.demo.tsv
│   └── scripts
│       ├── data_v2.pl
│       ├── Milo_Beeswarm_Plot.R
│       ├── Milo_core_Seurat.R
│       ├── Non-Responder-vs-Responder_Milo_Merge.R
│       ├── Post-NR-vs-Post-R_Milo_Merge.R
│       ├── regroup.py
│       ├── run.sh
│       ├── step0.sh
│       ├── step1.sh
│       ├── step2.sh
│       └── step3.sh
├── 6.CNV_Diff
│   ├── CNVscore_violin
│   │   ├── CNV_score.R
│   │   ├── demo
│   │   │   ├── plot.demo.tsv
│   │   │   └── stats.xls
│   │   ├── merge_df.py
│   │   ├── Plot.R
│   │   ├── plot.sh
│   │   └── stats.sh
│   ├── demo
│   │   ├── Chisq
│   │   │   └── Post-NR-vs-Post-R.plot.xls
│   │   └── StatCompareMeans
│   │       └── Post-NR-vs-Post-R.plot.xls
│   ├── inferCNV
│   │   ├── CNV_parameter.yml
│   │   ├── conf.yaml
│   │   ├── GetExp.R
│   │   ├── pipe
│   │   │   ├── ALLSTEP.sh
│   │   │   ├── S0.Prepare.sh
│   │   │   ├── S1.CNV.sh
│   │   │   ├── S2.Combine.sh
│   │   │   └── S3.Stat.sh
│   │   ├── Seurat.R
│   │   └── work.sh
│   ├── scDiffer
│   │   ├── config.yaml
│   │   ├── demo
│   │   │   └── DifferMarker.Post-NR-vs-Post-R.diff.demo.tsv
│   │   ├── Step1_scDiffer.sh
│   │   ├── parameter.yaml
│   │   ├── q1.Seurat.sh
│   │   ├── q2.post.sh
│   │   ├── run.sh
│   │   ├── Seurat.R
│   │   └── example_CD4T
│   │       ├── config.yaml
│   │       ├── parameter.yaml
│   │       ├── q1.Seurat.sh
│   │       ├── run.sh
│   │       └── Step1_scDiffer.sh
│   └── group_diff
│       ├── Chisq
│       │   └── work.sh
│       ├── StatCompareMeans
│       │   └── work.sh
│       └── supporting_scripts
│           ├── Chisq_BoxPlot_Plot.R
│           ├── DiffTest_BoxPlot_Plot.R
│           ├── FillBlank.py
│           ├── GroupDiff_BoxPlot_Plot.R
│           └── SetGroup.py
├── 7.scVelo_scTraj
│   ├── demo
│   │   ├── dynamical.latent_time.demo.tsv
│   │   └── Trajectory.cell.data.demo.tsv
│   ├── scTraj
│   │   ├── CD4_NR_1
│   │   │   ├── conf.var1k.yaml
│   │   │   ├── conf.var2k.yaml
│   │   │   ├── Seurat.R
│   │   │   ├── var1k_shell
│   │   │   │   ├── q1.monocle2.sh
│   │   │   │   ├── q1.prep.sh
│   │   │   │   ├── q3.plot_monocle2.sh
│   │   │   │   └── q4.diff_monocle2.sh
│   │   │   └── work.sh
│   │   ├── findvar
│   │   │   └── FindVar.R
│   │   └── CD4_NR_2
│   │       ├── conf.yaml
│   │       ├── pipe_shell
│   │       │   ├── q1.monocle2.sh
│   │       │   ├── q1.prep.sh
│   │       │   ├── q3.plot_monocle2.sh
│   │       │   └── q4.diff_monocle2.sh
│   │       ├── Seurat.R
│   │       └── work.sh
│   └── scVelo
│       ├── prepare
│       │   ├── allsteps.sh
│       │   ├── q1.Cellranger.sh
│       │   └── q2.asloom.sh
│       ├── var1k
│       │   ├── prepare_param.yaml
│       │   ├── run.sh
│       │   ├── s1_1.bam2loom.sh
│       │   ├── s1_2.loom2adata.sh
│       │   ├── s1_3.scTraj.sh
│       │   ├── s1_4.merge.sh
│       │   ├── s1.prepare.sh
│       │   ├── s2.scVelo.sh
│       │   ├── scvelo_param.yaml
│       │   ├── scVelo.var1k.yaml
│       │   ├── scVelo.var2k.yaml
│       │   ├── seurat_color.yaml
│       │   └── value.conf
│       └── pipe
│           ├── prepare_param.yaml
│           ├── run.sh
│           ├── s1_1.bam2loom.sh
│           ├── s1_2.loom2adata.sh
│           ├── s1_3.scTraj.sh
│           ├── s1_4.merge.sh
│           ├── s1.prepare.sh
│           ├── s2.scVelo.sh
│           ├── scvelo_param.yaml
│           ├── scVelo.yaml
│           └── seurat_color.yaml
├── 8.Interaction
│   ├── 1.stats_prepare
│   │   ├── Seurat.R
│   │   ├── STATS.py
│   │   └── work.sh
│   ├── cellchat
│   │   ├── q1.differ.sh
│   │   ├── q1.seurat2cellchat.sh
│   │   ├── q2.cellchat.sh
│   │   ├── q2.differ_post.sh
│   │   ├── q3.stat_cellchat.sh
│   │   ├── q4.cellchat_post.sh
│   │   └── run_single_cellchat.sh
│   ├── cellphoneDB
│   │   ├── q1.CellPhoneDB_differ.sh
│   │   ├── q1.seurat2cpdb.sh
│   │   ├── q2.CellPhoneDB_differ_post.sh
│   │   ├── q2.run_cpdb.sh
│   │   ├── q3.stat_cpdb.sh
│   │   ├── q4.cpdb_post.sh
│   │   └── run_single_cpdb.sh
│   ├── configs
│   │   ├── split_by_mean_CellChat_parameter.yaml
│   │   ├── split_by_mean_conf.yaml
│   │   ├── split_by_mean_parameter.yaml
│   │   ├── split_by_Q3_CellChat_parameter.yaml
│   │   ├── split_by_Q3_conf.yaml
│   │   └── split_by_Q3_parameter.yaml
│   ├── demo
│   │   └── stats.xls
│   └── replot
│       ├── Plot.Heatmap.R
│       ├── Plot.Network.R
│       └── work.sh
├── 9.CD8clonal
│   └── CD8Clone.R
└── README.md
```

## 各分析模块说明

### 1.pipeline

单细胞基础分析流程：

- `run_cellranger.sh`：Cell Ranger 定量入口脚本
- `run_doubletfinder.sh` / `Doublet.R`：DoubletFinder 双细胞检测，包含 pK 参数扫描、pANN 统计与双细胞分类结果输出
- `run_seurat.sh` / `Seurat.R`：Seurat 主流程，包含数据读取、质控过滤、标准化、降维、聚类、整合、标志基因鉴定及基础统计
- `parameter.yaml`：主流程参数配置
- `sample_list.txt`：样本列表
- `Seurat_lib.R`：Seurat 自编函数库

### 2.cNMF

cNMF、模块富集与 GSVA 分析：

- `cNMF/1.Split`：按样本拆分表达矩阵并运行 cNMF 的 `prepare/factorize/combine/consensus` 流程，包含 `GetRawMtx.R` 与 `work.sh`
- `cNMF/2.Merge`：各样本 program 合并、相关性计算（`reform.py`、`work.sh`）及相关性热图（`Plot.R`）
- `cNMF/3.Enrich`：提取各 program top50 基因并按选择的 Module 合并基因列表，运行 GO/KEGG 富集分析（`fmt.py`、`GetGene.py`、`work.sh`、`Module1-5.list`）
- `GSVA/gsva`：GSVA 分析主脚本 `gsva.R`、函数库 `gsva_lib.R`及 hallmark 基因集
- `GSVA/heatmap2`：目标通路基因表达热图流程，包含排序脚本 `SortIndex.py`、绘图脚本 `pheatmap.r` 和通路列表
- `GSVA/heatmap1`：模块相关性热图和模块 GSVA 热图绘制脚本（`Plot.R`、`Plot2.R`）
- `demo`：绘图输入表格截取示例（前 10 行 × 前 10 列）

### 3.Scoring

基因集评分及小提琴图可视化：

- `AddModuleScore1`：Exhaustion / Infiltrating 基因集评分流程，按 Non-Responder-vs-Responder 与 Post-NR-vs-Post-R 分组，分别覆盖 CD4、CD8 亚群，包含 `Seurat.R` 评分、`Plot.R` 评分提琴图、分组脚本 `regroup.py` 和基因列表
- `AddModuleScore2`：CD4T、CD8T 的 AddModuleScore 评分脚本及输入基因列表、亚群字典
- `ViolinPlot`：评分结果的组间比较小提琴图，包含 wilcox 检验及统计汇总表输出
- `demo`：评分结果表及提琴图输入表截取示例

### 4.ClusterStats

细胞亚群比例差异统计及 boxplot 可视化：

- `diff/1.StatCompareMeans`：基于样本的亚群比例均值比较（Wilcoxon、t-test）及 boxplot 绘制
- `diff/2.Chisq`：卡方检验比较亚群比例差异并输出箱线图
- `diff/3.Roe`：Ro/e 优势比分析及热图绘制
- `supporting_scripts`：上述流程调用的实际绘图与数据处理脚本，包括 `DiffTest_BoxPlot_Plot.R`、`Chisq_BoxPlot_Plot.R`、`NR_GroupDiff_BoxPlot_Plot.R`、`statsRoe.r`、`Roe_Seurat.R`、`SetGroup.py`、`regroup.py`、`FillBlank.py`、`clean.py`
- `demo`：各组比较的 `plot.xls` 和样本分组字典示例

### 5.miloR

miloR 邻域差异分析：

- `scripts/run.sh`：Seurat v5 对象转换为 v4 对象
- `scripts/step0.sh`：准备细胞分组文件
- `scripts/step1.sh` + `Milo_core_Seurat.R`：核心 miloR 分析，包括邻域构建、细胞计数、`testNhoods` 差异检验及邻域图绘制
- `scripts/step2.sh` + `data_v2.pl` + `Milo_Beeswarm_Plot.R`：整理 `testNhoods` 结果，提取 logFC 并绘制蜂群图
- `scripts/step3.sh` + `*_Milo_Merge.R`：合并多亚群邻域结果并绘制 UMAP/tSNE 邻域图
- `scripts/regroup.py`：细胞分组映射脚本
- `demo`：`testNhoods.results`、`draw.tmp.txt`、`line.txt`、`clusters.list` 示例

### 6.CNV_Diff

CNV 分析与组间差异分析：

- `inferCNV`：inferCNV 流程配置 `CNV_parameter.yml`、参考分组构建 `GetExp.R`/`work.sh`/`Seurat.R`，以及关键步骤脚本 `pipe/S0-S3`
- `CNVscore_violin`：
  - `CNV_score.R`：从 infercnv 结果计算 CNV score
  - `stats.sh`：批量计算各样本 CNV score
  - `plot.sh`：合并 CNV score 与亚群信息
  - `Plot.R`：绘制 CNV score 小提琴图和带箱线的小提琴图
  - `merge_df.py`：表格合并辅助脚本
  - `demo`：CNV score 输入表和统计表示例
- `group_diff`：`6.diff` 的 `Chisq` 与 `StatCompareMeans` 比例差异流程及绘图辅助脚本
- `scDiffer`：
  - `config.yaml`、`run.sh`、`Seurat.R`、`parameter.yaml`、`Step1_scDiffer.sh`、`q1.Seurat.sh`、`q2.post.sh`：Tumor-cells 的 scDiffer 差异表达分析配置与步骤脚本
  - `example_CD4T`：细胞亚群级 scDiffer 配置示例
  - `demo`：差异基因结果表示例
- `demo`：组间比例差异的 `plot.xls` 示例

### 7.scVelo_scTraj

拟时轨迹与 RNA 速率分析：

- `scTraj/findvar`：`FindVar.R`，用于计算高变基因并输出 `var1k.glist`/`var2k.glist`
- `scTraj/CD4_NR_1`：中 CD4 Non-Responder-vs-Responder 分组（CD4T-Tex）的 scTraj 配置（var1k/var2k）及 Monocle2 分析、绘图、差异检验步骤脚本
- `scTraj/CD4_NR_2`：中 CD4 Non-Responder-vs-Responder 基于 Marker 基因的 scTraj 拟时分析配置及 Monocle2 步骤脚本
- `scVelo/prepare`：Cell Ranger 重新定量及 velocyto 生成 loom 文件的准备脚本
- `scVelo/var1k`：基于 scTraj 轨迹的 scVelo 分析，包含 `run.sh`、`scVelo.var1k/var2k.yaml`、`prepare_param.yaml`、`scvelo_param.yaml`、`seurat_color.yaml` 及 `s1_*`/`s2.scVelo.sh` 步骤脚本
- `scVelo/pipe`：基于 scTraj 轨迹的 scVelo 分析配置与步骤脚本
- `demo`：Monocle2 轨迹细胞数据表和 scVelo latent time 表示例

### 8.Interaction

细胞通讯分析及差异可视化：

- `1.stats_prepare`：提取 Aldoa 表达并计算分组统计（`Seurat.R`、`STATS.py`、`work.sh`），用于后续 Aldoa-high/low Tumor 分组
- `cellphoneDB`：CellPhoneDB 单样本分析、统计检验及组间差异分析脚本
- `cellchat`：CellChat 单样本分析、统计检验及组间差异分析脚本
- `configs`：`split_by_mean` 与 `split_by_Q3` 两种分组方式的 `conf.yaml` 以及 CellPhoneDB/CellChat `parameter.yaml`
- `replot`：
  - `Plot.Heatmap.R`：CellChat 差异通讯热图重绘脚本（包含 Link、Isolate、单分组等视角）
  - `Plot.Network.R`：CellChat 差异通讯网络图重绘脚本
  - `work.sh`：批量重绘入口
- `demo`：Aldoa 分组统计表示例

### 9.CD8clonal

CD8+ T 细胞 TCR 克隆分析：

- `CD8Clone.R`：读取 TCR 克隆信息，划分克隆频率组（`n >= 3` / `n < 3`），进行克隆扩增比较，并基于 Startrac 计算克隆转移矩阵、绘制热图及克隆扩增评分图

## 使用说明

- 各模块下的 `work.sh`、`run.sh` 或 `step*.sh` 记录了原始执行顺序和命令，可作为流程复现参考。
- 多数脚本保留了原始集群绝对路径和流程路径，在不同环境下运行时需按实际路径修改。
- `demo` 目录中的表格为绘图输入文件的截取示例（默认保留前 10 行 × 前 10 列；较小表格保留完整内容），用于说明数据格式，便于独立测试绘图脚本。

