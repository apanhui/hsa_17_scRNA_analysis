#!/public2/Bio/pipeline/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript

library(Seurat)
library(dplyr)
library(ggplot2)
library(cowplot)

library(miloR,lib.loc="/kfs2/Bio/Project/zhangwei/GHR24100131/GHR24100131_sup_7/part2/library")
.libPaths("/public2/Bio/Project/GHRB20050010-4/GHRB20050010-4_sup_66/Script")
library(scran)
library(scuttle)

args <- commandArgs(T)

mydir  <- args[1]
group1 <- as.character(args[2])
group2 <- as.character(args[3])

source("/public2/Bio/pipeline/SingleCell_Collections/SCellWare/v3.2/R/Seurat_lib.R", chdir = T)
source("/public2/Bio/Project/GHRB20050010-4/GHRB20050010-4_sup_40/1_tSNE_change/2_T_NK_NKT_PC10/Seurat_lib_umap.R")
source("~/rscript/10xlib.R", chdir = T)

obj <- Load("v4.Rda")
setwd(mydir)
obj <- regroup(obj, "cell_group")
obj@meta.data$group <- obj@meta.data$Groups
obj@meta.data$Condition <- obj@meta.data$group
groups1 <- c(group1, group2)
table(obj@meta.data$seurat_clusters,obj@meta.data$group)

cells1 <- Cells(obj)[obj@meta.data$group %in% groups1]
obj1 <- obj[,cells1]
obj1@meta.data <- droplevels(obj1@meta.data)

get_testNhoods <- function(object,outpre){
cs <- levels(object@meta.data$seurat_clusters)
for(i in cs){
	cells.use <- Cells(object)[object@meta.data$seurat_clusters %in% i]
	obj <- object[,cells.use]
	obj@meta.data <- droplevels(obj@meta.data)
	pbmc_small_sce <- as.SingleCellExperiment(obj)
	sce <- logNormCounts(pbmc_small_sce)
	dec <- modelGeneVar(sce)
	top.hvgs <- getTopHVGs(dec, fdr.threshold=0.05)
	sce <- fixedPCA(sce, subset.row=top.hvgs)
	reducedDimNames(sce)
	sced <- denoisePCA(sce, dec, subset.row=getTopHVGs(dec, fdr.threshold=0.05))
	nc <- ncol(reducedDim(sced, "PCA"))
	message( i )
	message( nc )
	milo <- Milo(sced)
	milo <- buildGraph(milo, k=20, d=nc)
	milo <- makeNhoods(milo, k=20, d=nc, refined=TRUE, prop=0.05)
	milo <- countCells(milo, meta.data = data.frame(colData(milo)), sample="orig.ident")
	design <- data.frame(colData(milo))[,c("orig.ident", "Condition")]
	design <- distinct(design)
	milo <- calcNhoodDistance(milo, d=nc)
	design$Sample <- design$orig.ident
	rownames(design) <- design$orig.ident
	attempt <- try({
	results <- testNhoods(milo, design = ~ Condition, design.df = design)
	write.table(results,  file = paste0(i, ".testNhoods.results.xls"), sep = "\t", quote = F, col.names = T, row.names = F )
	},silent = TRUE)
	if (inherits(attempt, "try-error")) {
		next
	} else {
		attempt
	}
}
}
get_testNhoods(obj1, paste0(group1, "-vs-", group2))

message("ALL DONE")
