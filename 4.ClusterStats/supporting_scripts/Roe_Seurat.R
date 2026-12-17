library(Seurat)
library(dplyr)
library(ggplot2)
library(patchwork)
library(harmony)

library(future)
options(future.globals.maxSize = 100 * 1024 * 1024^2)
plan("multicore", workers = 4)

args <- commandArgs(T)

mydir <- args[1]

source("/public2/Bio/pipeline/SingleCell_Collections/SCellWare/v4.0/R/Seurat_lib.R", chdir = T)
source("~/rscript/10xlib.R", chdir = T)

obj <- Load("task/cluster/obj.Rda")
setwd(mydir)
obj <- regroup(obj, "cell_group")

StatCluster(obj, "Groups")

message( "==>All Done!<==" )

