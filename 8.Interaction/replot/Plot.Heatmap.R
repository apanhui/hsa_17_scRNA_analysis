library(dplyr)
library(ggplot2)
library(Seurat)
library(ComplexHeatmap)
library(CellChat)

args <- commandArgs(T)

infile <- args[1]
outpfx <- args[2]

cellchat.original <- readRDS(infile)

## 先筛选source都为Aldoa-xxx-Tumor的结果
cellchat.original@net[[1]]$count <- cellchat.original@net[[1]]$count[c(1, 2), ]
cellchat.original@net[[2]]$count <- cellchat.original@net[[2]]$count[c(1, 2), ]
cellchat.original@net[[1]]$weight <- cellchat.original@net[[1]]$weight[c(1, 2), ]
cellchat.original@net[[2]]$weight <- cellchat.original@net[[2]]$weight[c(1, 2), ]

cellchat <- cellchat.original

## 绘制Aldoa-high-Tumor.Link.Aldoa-low-Tumor
pdf(paste0(outpfx, ".Aldoa-high-Tumor.Link.Aldoa-low-Tumor.heatmap.pdf"), 12, 2.8)
ht1 <- netVisual_heatmap(cellchat)
ht2 <- netVisual_heatmap(cellchat, measure = "weight")
ComplexHeatmap::draw(ht1 + ht2, ht_gap = unit(0.5, "cm"), legend_gap = grid::unit(3, 'line'))
dev.off()

## 绘制Aldoa-high-Tumor.Isolate.Aldoa-low-Tumor
cellchat@net[[1]]$count[1, 1] <- 0
cellchat@net[[1]]$count[2, 2] <- 0
cellchat@net[[2]]$count[1, 1] <- 0
cellchat@net[[2]]$count[2, 2] <- 0
cellchat@net[[1]]$weight[1, 1] <- 0
cellchat@net[[1]]$weight[2, 2] <- 0
cellchat@net[[2]]$weight[1, 1] <- 0
cellchat@net[[2]]$weight[2, 2] <- 0

pdf(paste0(outpfx, ".Aldoa-high-Tumor.Isolate.Aldoa-low-Tumor.heatmap.pdf"), 12, 2.8)
ht1 <- netVisual_heatmap(cellchat)
ht2 <- netVisual_heatmap(cellchat, measure = "weight")
ComplexHeatmap::draw(ht1 + ht2, ht_gap = unit(0.5, "cm"), legend_gap = grid::unit(3, 'line'))
dev.off()

## 绘制Aldoa-high-Tumor.Only
cellchat <- cellchat.original

cellchat@net[[1]]$count <- head(cellchat@net[[1]]$count, n = 1)
rownames(cellchat@net[[1]]$count) <- "Aldoa-high-Tumor"
cellchat@net[[2]]$count <- head(cellchat@net[[2]]$count, n = 1)
rownames(cellchat@net[[2]]$count) <- "Aldoa-high-Tumor"
cellchat@net[[1]]$weight <- head(cellchat@net[[1]]$weight, n = 1)
rownames(cellchat@net[[1]]$weight) <- "Aldoa-high-Tumor"
cellchat@net[[2]]$weight <- head(cellchat@net[[2]]$weight, n = 1)
rownames(cellchat@net[[2]]$weight) <- "Aldoa-high-Tumor"

pdf(paste0(outpfx, ".Aldoa-high-Tumor.Only.heatmap.pdf"), 12, 2.4)
ht1 <- netVisual_heatmap(cellchat)
ht2 <- netVisual_heatmap(cellchat, measure = "weight")
ComplexHeatmap::draw(ht1 + ht2, ht_gap = unit(0.5, "cm"), legend_gap = grid::unit(3, 'line'))
dev.off()

## 绘制Aldoa-low-Tumor.Only
cellchat <- cellchat.original

cellchat@net[[1]]$count <- tail(cellchat@net[[1]]$count, n = 1)
rownames(cellchat@net[[1]]$count) <- "Aldoa-low-Tumor"
cellchat@net[[2]]$count <- tail(cellchat@net[[2]]$count, n = 1)
rownames(cellchat@net[[2]]$count) <- "Aldoa-low-Tumor"
cellchat@net[[1]]$weight <- tail(cellchat@net[[1]]$weight, n = 1)
rownames(cellchat@net[[1]]$weight) <- "Aldoa-low-Tumor"
cellchat@net[[2]]$weight <- tail(cellchat@net[[2]]$weight, n = 1)
rownames(cellchat@net[[2]]$weight) <- "Aldoa-low-Tumor"

pdf(paste0(outpfx, ".Aldoa-low-Tumor.Only.heatmap.pdf"), 12, 2.4)
ht1 <- netVisual_heatmap(cellchat)
ht2 <- netVisual_heatmap(cellchat, measure = "weight")
ComplexHeatmap::draw(ht1 + ht2, ht_gap = unit(0.5, "cm"), legend_gap = grid::unit(3, 'line'))
dev.off()


