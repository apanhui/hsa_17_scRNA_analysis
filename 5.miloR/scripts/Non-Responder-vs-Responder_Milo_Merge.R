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

infile <- args[1]
mydir  <- args[2]
groups <- strsplit(as.character(args[3]), split = ',')[[1]]
cllist <- args[4]

source("/public2/Bio/pipeline/SingleCell_Collections/SCellWare/v3.2/R/Seurat_lib.R", chdir = T)
source("~/rscript/10xlib.R", chdir = T)

obj <- Load(infile)
setwd(mydir)
print(getwd())

obj <- regroup(obj, "cell_group")

clusters <- obj@meta.data$seurat_clusters
clusters <- gsub("-V[12]$", "", clusters)
obj@meta.data$seurat_clusters <- factor(clusters)

samples <- unlist(obj@meta.data$orig.ident)
obj@meta.data$orig.ident <- factor(samples)

obj@meta.data$Condition <- obj@meta.data$group <- obj@meta.data$Groups
table(obj@meta.data$seurat_clusters, obj@meta.data$group)

print(groups)
mycell <- Cells(obj)[obj@meta.data$group %in% groups]
obj <- obj[, mycell]
obj@meta.data <- droplevels(obj@meta.data)

clusters <- readLines(cllist)
mycell <- Cells(obj)[obj@meta.data$seurat_clusters %in% clusters]
obj <- obj[, mycell]
obj@meta.data <- droplevels(obj@meta.data)

color.cluster <- GDcolor("q", 3)
obj@misc$color.cluster <- color.cluster[1:length(unique(obj@meta.data$seurat_clusters))]
names(obj@misc$color.cluster) <- sort(unique(obj@meta.data$seurat_clusters))

color.sample <- GDcolor("q", 4)
obj@misc$color.sample <- color.sample[1:length(unique(obj@meta.data$orig.ident))]
names(obj@misc$color.sample) <- sort(unique(obj@meta.data$orig.ident))

#PlotCluster(obj, reduction = 'umap', outpref = "UMAP", p1.group.by = NULL, p2.label = F)
#PlotCluster(obj, reduction = 'tsne', outpref = "tSNE", p1.group.by = NULL, p2.label = F)

source("/public2/Bio/Project/GHRB20050010-4/GHRB20050010-4_sup_40/1_tSNE_change/2_T_NK_NKT_PC10/Seurat_lib_umap.R")

GetTestNhoods <- function(object, outpre){
	sce <- as.SingleCellExperiment(object) %>% logNormCounts()
	dec <- modelGeneVar(sce)
	top.hvgs <- getTopHVGs(dec, fdr.threshold = 0.05)
	sce <- fixedPCA(sce, subset.row = top.hvgs)
	reducedDimNames(sce)
	sced <- denoisePCA(sce, dec, subset.row = top.hvgs)
	nc <- ncol(reducedDim(sced, "PCA"))

	message(nc)
	milo <- Milo(sced) %>% buildGraph(k = 20, d = nc) %>% makeNhoods(k = 20, d = nc, refined = T, prop = 0.05)
	milo <- countCells(milo, meta.data = data.frame(colData(milo)), sample = "orig.ident")

	design <- data.frame(colData(milo))[, c("orig.ident", "Condition")] %>% distinct()
	milo <- calcNhoodDistance(milo, d = nc)
	rownames(design) <- design$Sample <- design$orig.ident

	results <- testNhoods(milo, design = ~ Condition, design.df = design)
	write.table(results, file = paste0(outpre, ".testNhoods.results.xls"), sep = "\t", quote = F, col.names = T, row.names = F)

	milo <- buildNhoodGraph(milo)

	ngp_umap <- plotNhoodGraphDA(milo, results, layout = "UMAP", alpha = 0.1)
	pdf(paste0(outpre, ".NhoodGraph.UMAP.pdf"))
	print(ngp_umap)
	dev.off()

	#ngp_tsne <- plotNhoodGraphDA(milo, results, layout = "TSNE", alpha = 0.1)
	#pdf(paste0(outpre, ".NhoodGraph.tSNE.pdf"))
	#print(ngp_tsne)
	#dev.off()
}


GetTestNhoods(obj, gsub(",", "-vs-", args[3]))

message("ALL DONE")
