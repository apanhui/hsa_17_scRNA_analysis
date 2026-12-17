library(Seurat)
library(data.table)

source("/public2/Bio/pipeline/SingleCell_Collections/SCellWare/v4.0/R/Seurat_lib.R", chdir = T)
source("~/rscript/10xlib.R", chdir = T)

obj <- Load("/public2/Web/report/data/191751/report/10X/GHI24110463_std_1/task/tenx101291VaYGXo/cluster/obj.Rda")
mysample <- readLines("samples.list")

for (i in mysample){
	setwd(paste0("/kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/", i))
	tmp <- recluster(obj, cluster_file = "cell_cluster")

	counts <- tmp[["RNA"]]$counts
	counts <- t(as.matrix(counts))

	id2name <- tmp@misc$fdata$merge_name
	names(id2name) <- tmp@misc$fdata$dash
	colnames(counts) <- id2name[colnames(counts)]

	counts_filter <- counts[, colSums(counts) > 0]
	dt <- data.table(counts_filter, keep.rownames = "id")
	fwrite(dt, file = 'Aneuploid.counts.tsv', sep = "\t")

	rm(tmp)
}

