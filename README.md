## 17 samples - Homo sapiens - scRNAseq Analysis Scripts

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## Project Overview

This repository collects and archives the main scripts, parameter configurations, and visualization code used in the single-cell transcriptome analysis of this project (17 samples - Homo sapiens - scRNAseq), covering:

- Basic single-cell workflow (Cell Ranger, DoubletFinder, Seurat QC, dimensionality reduction, clustering, marker gene analysis)
- cNMF gene expression program analysis, module gene enrichment analysis, GSVA analysis and GSVA heatmaps
- Gene set scoring (AddModuleScore) and violin plot visualization of scores
- Statistical comparison of cell subpopulation proportions and boxplot visualization
- miloR neighborhood differential analysis
- inferCNV, CNV score calculation and violin plots, between-group differential analysis, scDiffer differential expression analysis
- scVelo RNA velocity analysis and scTraj pseudotime trajectory analysis
- Cell-cell communication analysis (CellPhoneDB / CellChat) and differential communication heatmaps / network visualization
- CD8+ T cell TCR clonal expansion and clonal transition analysis

## Directory Overview

| Directory | Analysis Content | Main Components |
| --- | --- | --- |
| `1.pipeline` | Basic single-cell analysis pipeline: Cell Ranger, DoubletFinder, Seurat preprocessing and analysis |
| `2.cNMF` | cNMF program identification and merging, module gene enrichment, GSVA and module GSVA heatmaps |
| `3.Scoring` | Gene set scoring (AddModuleScore) and score violin plots |
| `4.ClusterStats` | Cell subpopulation proportion statistics (mean comparison, chi-square test, Ro/e) and boxplots |
| `5.miloR` | miloR neighborhood differential analysis, neighborhood plots and beeswarm plots |
| `6.CNV_Diff` | inferCNV, CNV score and violin plots, between-group differential statistics, scDiffer |
| `7.scVelo_scTraj` | scTraj pseudotime analysis (Monocle2) and scVelo RNA velocity analysis |
| `8.Interaction` | Aldoa high/low grouping, CellPhoneDB / CellChat cell-cell communication analysis and differential replotting |
| `9.CD8clonal` | CD8+ T cell TCR clonal frequency grouping, clonal expansion and Startrac clonal transition analysis |

## Directory Structure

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

## Analysis Modules

### 1.pipeline

Basic single-cell analysis pipeline:

- `run_cellranger.sh`: Cell Ranger quantification entry script
- `run_doubletfinder.sh` / `Doublet.R`: DoubletFinder doublet detection, including pK parameter sweep, pANN statistics and doublet classification output
- `run_seurat.sh` / `Seurat.R`: Main Seurat workflow, including data loading, QC filtering, normalization, dimensionality reduction, clustering, integration, marker gene identification and basic statistics
- `parameter.yaml`: Main pipeline parameter configuration
- `sample_list.txt`: Sample list
- `Seurat_lib.R`: Custom Seurat helper function library

### 2.cNMF

cNMF, module enrichment and GSVA analysis:

- `cNMF/1.Split`: Split expression matrices by sample and run the cNMF `prepare/factorize/combine/consensus` workflow, including `GetRawMtx.R` and `work.sh`
- `cNMF/2.Merge`: Merge programs across samples, compute correlations (`reform.py`, `work.sh`) and plot correlation heatmaps (`Plot.R`)
- `cNMF/3.Enrich`: Extract top50 genes of each program, merge gene lists by selected modules, and run GO/KEGG enrichment analysis (`fmt.py`, `GetGene.py`, `work.sh`, `Module1-5.list`)
- `GSVA/gsva`: Main GSVA analysis script `gsva.R`, function library `gsva_lib.R` and hallmark gene sets
- `GSVA/heatmap2`: Gene expression heatmap workflow for target pathways, including sorting script `SortIndex.py`, plotting script `pheatmap.r` and pathway list
- `GSVA/heatmap1`: Plotting scripts for module correlation heatmaps and module GSVA heatmaps (`Plot.R`, `Plot2.R`)
- `demo`: Truncated examples of plotting input tables (first 10 rows × first 10 columns)

### 3.Scoring

Gene set scoring and violin plot visualization:

- `AddModuleScore1`: Exhaustion / Infiltrating gene set scoring workflow, grouped by Non-Responder-vs-Responder and Post-NR-vs-Post-R, covering CD4 and CD8 subpopulations respectively; includes `Seurat.R` for scoring, `Plot.R` for score violin plots, grouping script `regroup.py` and gene lists
- `AddModuleScore2`: AddModuleScore scripts for CD4T and CD8T, with input gene lists and subpopulation dictionaries
- `ViolinPlot`: Violin plots comparing scores between groups, including Wilcoxon tests and statistical summary table output
- `demo`: Truncated examples of score result tables and violin plot input tables

### 4.ClusterStats

Statistical comparison of cell subpopulation proportions and boxplot visualization:

- `diff/1.StatCompareMeans`: Sample-based mean comparison of subpopulation proportions (Wilcoxon, t-test) and boxplot plotting
- `diff/2.Chisq`: Chi-square test for subpopulation proportion differences and boxplot output
- `diff/3.Roe`: Ro/e odds ratio analysis and heatmap plotting
- `supporting_scripts`: Actual plotting and data processing scripts called by the workflows above, including `DiffTest_BoxPlot_Plot.R`, `Chisq_BoxPlot_Plot.R`, `NR_GroupDiff_BoxPlot_Plot.R`, `statsRoe.r`, `Roe_Seurat.R`, `SetGroup.py`, `regroup.py`, `FillBlank.py`, `clean.py`
- `demo`: Example `plot.xls` files and sample group dictionaries for each group comparison

### 5.miloR

miloR neighborhood differential analysis:

- `scripts/run.sh`: Convert Seurat v5 objects to v4 objects
- `scripts/step0.sh`: Prepare cell grouping file
- `scripts/step1.sh` + `Milo_core_Seurat.R`: Core miloR analysis, including neighborhood construction, cell counting, `testNhoods` differential testing and neighborhood graph plotting
- `scripts/step2.sh` + `data_v2.pl` + `Milo_Beeswarm_Plot.R`: Organize `testNhoods` results, extract logFC and draw beeswarm plots
- `scripts/step3.sh` + `*_Milo_Merge.R`: Merge neighborhood results across subpopulations and draw UMAP/tSNE neighborhood plots
- `scripts/regroup.py`: Cell grouping mapping script
- `demo`: Examples of `testNhoods.results`, `draw.tmp.txt`, `line.txt`, `clusters.list`

### 6.CNV_Diff

CNV analysis and between-group differential analysis:

- `inferCNV`: inferCNV workflow configuration `CNV_parameter.yml`, reference grouping construction `GetExp.R`/`work.sh`/`Seurat.R`, and key step scripts `pipe/S0-S3`
- `CNVscore_violin`:
  - `CNV_score.R`: Calculate CNV score from infercnv results
  - `stats.sh`: Batch calculation of CNV score for each sample
  - `plot.sh`: Merge CNV score with subpopulation information
  - `Plot.R`: Draw CNV score violin plots and violin plots with boxplots
  - `merge_df.py`: Table merging helper script
  - `demo`: Examples of CNV score input tables and statistics tables
- `group_diff`: `Chisq` and `StatCompareMeans` proportion difference workflows and plotting helper scripts from `6.diff`
- `scDiffer`:
  - `config.yaml`, `run.sh`, `Seurat.R`, `parameter.yaml`, `Step1_scDiffer.sh`, `q1.Seurat.sh`, `q2.post.sh`: Configuration and step scripts for scDiffer differential expression analysis of Tumor-cells
  - `example_CD4T`: Example scDiffer configuration at the cell subpopulation level
  - `demo`: Example differential gene result table
- `demo`: Example `plot.xls` of between-group proportion differences

### 7.scVelo_scTraj

Pseudotime trajectory and RNA velocity analysis:

- `scTraj/findvar`: `FindVar.R`, used to calculate highly variable genes and output `var1k.glist`/`var2k.glist`
- `scTraj/CD4_NR_1`: scTraj configuration (var1k/var2k) and Monocle2 analysis, plotting and differential testing step scripts for the CD4 Non-Responder-vs-Responder group (CD4T-Tex)
- `scTraj/CD4_NR_2`: Marker-gene-based scTraj pseudotime analysis configuration and Monocle2 step scripts for the CD4 Non-Responder-vs-Responder group
- `scVelo/prepare`: Preparation scripts for Cell Ranger re-quantification and velocyto loom file generation
- `scVelo/var1k`: scVelo analysis based on scTraj trajectories, including `run.sh`, `scVelo.var1k/var2k.yaml`, `prepare_param.yaml`, `scvelo_param.yaml`, `seurat_color.yaml` and `s1_*`/`s2.scVelo.sh` step scripts
- `scVelo/pipe`: scVelo analysis configuration and step scripts based on scTraj trajectories
- `demo`: Examples of Monocle2 trajectory cell data table and scVelo latent time table

### 8.Interaction

Cell-cell communication analysis and differential visualization:

- `1.stats_prepare`: Extract Aldoa expression and compute grouping statistics (`Seurat.R`, `STATS.py`, `work.sh`), used for subsequent Aldoa-high/low Tumor grouping
- `cellphoneDB`: Scripts for CellPhoneDB single-sample analysis, statistical testing and between-group differential analysis
- `cellchat`: Scripts for CellChat single-sample analysis, statistical testing and between-group differential analysis
- `configs`: `conf.yaml` for the two grouping methods (`split_by_mean` and `split_by_Q3`) and CellPhoneDB/CellChat `parameter.yaml`
- `replot`:
  - `Plot.Heatmap.R`: Replotting script for CellChat differential communication heatmaps (including Link, Isolate, single-group perspectives)
  - `Plot.Network.R`: Replotting script for CellChat differential communication network graphs
  - `work.sh`: Batch replotting entry script
- `demo`: Example Aldoa grouping statistics table

### 9.CD8clonal

CD8+ T cell TCR clonal analysis:

- `CD8Clone.R`: Read TCR clonotype information, divide cells into clonal frequency groups (`n >= 3` / `n < 3`), perform clonal expansion comparison, and use Startrac to compute clonal transition matrices, draw heatmaps and clonal expansion score plots

## Usage Notes

- The `work.sh`, `run.sh` or `step*.sh` scripts in each module record the original execution order and commands and can serve as references for reproducing the workflows.
- Most scripts retain the original cluster absolute paths and workflow paths; they need to be modified according to the actual paths when running in a different environment.
- Tables in the `demo` directories are truncated examples of plotting input files (first 10 rows × first 10 columns by default; smaller tables are kept in full), used to illustrate the data format and to allow independent testing of the plotting scripts.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.