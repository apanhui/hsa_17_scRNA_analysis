library(Seurat)
library(dplyr)
library(ggplot2)
library(patchwork)
library(harmony)

source("/public2/Bio/pipeline/SingleCell_Collections/SCellWare/v4.0/R/Seurat_lib.R", chdir = T)
source("~/rscript/10xlib.R", chdir = T)

obj <- Load("task/cluster/obj.Rda")
exp <- FetchData(obj, c('ENSG00000149925'))
exp$cell <- rownames(exp)
colnames(exp) <- c('Aldoa', 'Cells')
exp <- exp[, c('Cells', 'Aldoa')]

write.table(exp, 'Aldoa.exp.xls', sep = '\t', row.names = F, quote = F)

message( "==>All Done!<==" )

