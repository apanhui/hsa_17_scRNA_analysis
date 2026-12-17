library(Seurat)
library(dplyr)
library(ggplot2)
library(patchwork)
library(harmony)

source("/public2/Bio/pipeline/SingleCell_Collections/SCellWare/v4.0/R/Seurat_lib.R", chdir = T)
source("~/rscript/10xlib.R", chdir = T)

obj <- Load("/public2/Web/report/data/191751/report/10X/GHI24110463_std_1/task/default/cluster/obj.Rda")
obj <- recluster(obj, "cell_cluster")

StatCluster(obj)

DefaultAssay(obj) <- "RNA"
save(obj, file = "obj.Rda")

message( "==>All Done!<==" )

