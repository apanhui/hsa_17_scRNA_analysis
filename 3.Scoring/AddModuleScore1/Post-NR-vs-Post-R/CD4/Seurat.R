library(Seurat)
library(dplyr)
library(ggplot2)
library(patchwork)
library(harmony)

library(future)
options(future.globals.maxSize = 100 * 1024 * 1024^2)
plan("multicore", workers = 4)

source("/public2/Bio/pipeline/SingleCell_Collections/SCellWare/v4.0/R/Seurat_lib.R", chdir = T)
source("~/rscript/10xlib.R", chdir = T)

obj <- Load("task/cluster/obj.Rda")
obj <- regroup(obj, "cell_group")

tmp <- calMS(object = obj, genes = "Exhaustion.glist", outpfx = "Exhaustion")
rm(tmp)
tmp <- calMS(object = obj, genes = "Infiltrating.glist", outpfx = "Infiltrating")
rm(tmp)

message( "==>All Done!<==" )

