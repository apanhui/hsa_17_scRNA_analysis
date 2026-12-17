#!/public2/Bio/pipeline/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript

library(Seurat)
library(dplyr)

source("/public2/Bio/pipeline/SingleCell_Collections/SCellWare/v4.0/R/Seurat_lib.R", chdir = T)
source("~/rscript/10xlib.R", chdir = T)

obj <- Load("Version2/cluster/obj.Rda")
DefaultAssay(obj) <- "RNA"
obj <- recluster(obj, "cell_cluster")

mycolor <- GDcolor("q", 4)
obj@misc$color.cluster <- mycolor[1:length(unique(obj@meta.data$seurat_clusters))]
names(obj@misc$color.cluster) <- sort(unique(obj@meta.data$seurat_clusters))

save(obj, file = "obj.Rda")

message("ALL DONE")
