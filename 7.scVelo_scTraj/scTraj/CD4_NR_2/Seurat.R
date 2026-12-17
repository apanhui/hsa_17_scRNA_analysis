#!/public2/Bio/pipeline/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript

library(Seurat)
library(dplyr)
library(ggplot2)

args <- commandArgs(T)

mydir  <- args[1]
group1 <- as.character(args[2])
group2 <- as.character(args[3])

source("/public2/Bio/pipeline/SingleCell_Collections/SCellWare/v3.2/R/Seurat_lib.R", chdir = T)
source("~/rscript/10xlib.R", chdir = T)

obj <- Load("obj.Rda")
DefaultAssay(obj) <- "RNA"

## Post-NR-vs-Post-R
setwd("/kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_15/5.scTraj/CD4/Post-NR-vs-Post-R")
tmp <- regroup(obj, "cell_group")
tmp@misc$color.group <- c("#aac3db", "#356da6")
names(tmp@misc$color.group) <- c("Post-NR", "Post-R")
save(tmp, file = "obj.Rda")
tmp.markers <- DoFindAllMarkers(tmp)
save(tmp.markers, file = "markers.Rda")
ListMarker(tmp, tmp.markers)
rm(tmp)

## Non-Responder-vs-Responder
setwd("/kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_15/5.scTraj/CD4/Non-Responder-vs-Responder")
tmp <- regroup(obj, "cell_group")
tmp@misc$color.group <- c("#aac3db", "#356da6")
names(tmp@misc$color.group) <- c("Non-Responder", "Responder")
save(tmp, file = "obj.Rda")
tmp.markers <- DoFindAllMarkers(tmp)
save(tmp.markers, file = "markers.Rda")
ListMarker(tmp, tmp.markers)
rm(tmp)

message("ALL DONE")
