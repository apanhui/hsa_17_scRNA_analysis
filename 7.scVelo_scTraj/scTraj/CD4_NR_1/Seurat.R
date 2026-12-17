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
tmp <- regroup(obj, "Post-NR-vs-Post-R/cell_group")
tmp@misc$color.group <- c("#aac3db", "#356da6")
names(tmp@misc$color.group) <- c("Post-NR", "Post-R")
save(tmp, file = "Post-NR-vs-Post-R/obj.Rda")
rm(tmp)

## Non-Responder-vs-Responder
tmp <- regroup(obj, "Non-Responder-vs-Responder/cell_group")
tmp@misc$color.group <- c("#aac3db", "#356da6")
names(tmp@misc$color.group) <- c("Non-Responder", "Responder")
save(tmp, file = "Non-Responder-vs-Responder/obj.Rda")
rm(tmp)

message("ALL DONE")
