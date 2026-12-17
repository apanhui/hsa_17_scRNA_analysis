#!/public2/Bio/pipeline/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript

library(Seurat)
library(dplyr)

source("/public2/Bio/pipeline/SingleCell_Collections/SCellWare/v4.0/R/Seurat_lib.R", chdir = T)
source("~/rscript/10xlib.R", chdir = T)

obj <- Load("Version2/cluster/obj.Rda")
DefaultAssay(obj) <- "RNA"
obj <- recluster(obj, "cell_cluster")

#getExp(object = obj, genes = c("ENSG00000164692"), outfile = "Markers.exp.xls")
exp <- FetchData(obj, vars = "ENSG00000164692")
WriteTable(tibble::rownames_to_column(exp, var = "Cells"), file = "Markers.exp.xls")

message("ALL DONE")
