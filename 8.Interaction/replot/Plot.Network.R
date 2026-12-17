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
cellchat.original@net[[1]]$count[-c(1, 2), ] <- 0
cellchat.original@net[[2]]$count[-c(1, 2), ] <- 0
cellchat.original@net[[1]]$weight[-c(1, 2), ] <- 0
cellchat.original@net[[2]]$weight[-c(1, 2), ] <- 0

cellchat <- cellchat.original

## 绘制Aldoa-high-Tumor.Link.Aldoa-low-Tumor
pdf(paste0(outpfx, ".Aldoa-high-Tumor.Link.Aldoa-low-Tumor.network.count.pdf"), 6, 6)
netVisual_diffInteraction(cellchat, weight.scale = T)
dev.off()

pdf(paste0(outpfx, ".Aldoa-high-Tumor.Link.Aldoa-low-Tumor.network.weight.pdf"), 6, 6)
netVisual_diffInteraction(cellchat, weight.scale = T, measure = "weight")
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

pdf(paste0(outpfx, ".Aldoa-high-Tumor.Isolate.Aldoa-low-Tumor.network.count.pdf"), 6, 6)
netVisual_diffInteraction(cellchat, weight.scale = T)
dev.off()

pdf(paste0(outpfx, ".Aldoa-high-Tumor.Isolate.Aldoa-low-Tumor.network.weight.pdf"), 6, 6)
netVisual_diffInteraction(cellchat, weight.scale = T, measure = "weight")
dev.off()

## 绘制Aldoa-high-Tumor.Only
cellchat <- cellchat.original

cellchat@net[[1]]$count[-1, ] <- 0
cellchat@net[[2]]$count[-1, ] <- 0
cellchat@net[[1]]$weight[-1, ] <- 0
cellchat@net[[2]]$weight[-1, ] <- 0

pdf(paste0(outpfx, ".Aldoa-high-Tumor.Only.network.count.pdf"), 6, 6)
netVisual_diffInteraction(cellchat, weight.scale = T)
dev.off()

pdf(paste0(outpfx, ".Aldoa-high-Tumor.Only.network.weight.pdf"), 6, 6)
netVisual_diffInteraction(cellchat, weight.scale = T, measure = "weight")
dev.off()

## 绘制Aldoa-low-Tumor.Only
cellchat <- cellchat.original

cellchat@net[[1]]$count[-2, ] <- 0
cellchat@net[[2]]$count[-2, ] <- 0
cellchat@net[[1]]$weight[-2, ] <- 0
cellchat@net[[2]]$weight[-2, ] <- 0

pdf(paste0(outpfx, ".Aldoa-low-Tumor.Only.network.count.pdf"), 6, 6)
netVisual_diffInteraction(cellchat, weight.scale = T)
dev.off()

pdf(paste0(outpfx, ".Aldoa-low-Tumor.Only.network.weight.pdf"), 6, 6)
netVisual_diffInteraction(cellchat, weight.scale = T, measure = "weight")
dev.off()

