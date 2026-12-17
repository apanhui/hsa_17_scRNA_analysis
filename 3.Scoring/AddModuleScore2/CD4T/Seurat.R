#/public2/Bio/pipeline/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript
library(Seurat)
library(dplyr)
library(ggplot2)
library(cowplot)
library(future)
library(patchwork)

source("/public2/Bio/pipeline/SingleCell_Collections/SCellWare/v4.2/R/Seurat_lib.R", chdir = T)
source("~/rscript/10xlib.R", chdir = T)

obj <- Load("task/cluster/obj.Rda")
obj <- recluster(obj, "cell_cluster")

## Exhaustion
use.gene <- readLines("Exhaustion.glist")
obj <- AddModuleScore(object = obj, features = unique(use.gene), name = "Exhaustion")

## Infiltrating
use.gene <- readLines("Infiltrating.glist")
obj <- AddModuleScore(object = obj, features = unique(use.gene), name = "Infiltrating")

data <- obj@meta.data[, c("Exhaustion1", "Infiltrating1", "orig.ident", "seurat_clusters")]
data$id <- rownames(data)
data <- data[, c("id", "Exhaustion1", "Infiltrating1", "orig.ident", "seurat_clusters")]
colnames(data) <- c("id", "Exhaustion", "Infiltrating", "orig.ident", "seurat_clusters")

write.table(data, "AddModuleScore.score.xls", sep = '\t', row.names = F, quote = F)

