library(Seurat)
library(dplyr)
library(ggplot2)
library(patchwork)
library(harmony)
library(future)
options(future.globals.maxSize = 100 * 1024 * 1024^2)
plan("multicore", workers = 4)

source("/public2/Bio/pipeline/SingleCell_Collections/SCellWare/v3.2/R/Seurat_lib.R", chdir = T)

### Creat Seurat Object
message( "==>Reading 10x data<==" )
obj <- Load("obj.Rda")

obj <- NormalizeData(obj, normalization.method = "LogNormalize", scale.factor = 10000)
obj <- FindVariableFeatures(obj, selection.method = "vst", nfeatures = 2000)

var_gene <- obj@assays$RNA@var.features
var_gene <- as.vector(var_gene)

var <- as.data.frame(var_gene)
write.table(var, "var_gene.xls", quote = F, row.names = F, col.names = F)

### Hasta la vista, baby
message( "==>All Done!<==" )

