#!/Bio/bin/Rscript

# ===============================
# chenyun
# ychen@genedenovo.com
# Wed Jun 21 16:56:15 CST 2023
# ===============================

args<-commandArgs(T)
if(length(args)!=3){
	print("Rscript test.r <file>")
	q()
}

rdsFile <- args[1]
infile  <- args[2]
outpre  <- args[3]

library(infercnv)
#library(tidyverse)
library(dplyr)
library(ggplot2)
library(ComplexHeatmap)
library(circlize)
library("RColorBrewer")

# 读 CNV 的数据，计算 CNV_score
infercnv_obj = readRDS(rdsFile)
expr <- infercnv_obj@expr.data
expr2=expr-1
expr2=expr2 ^ 2
CNV_score=as.data.frame(colMeans(expr2))
colnames(CNV_score)="CNV_score"
CNV_score$CB=rownames(CNV_score)

# 读 kmeans 信息
kmeans_df_s <- read.table(infile, sep="\t", header=T, row.names =1, check=F, comment="", na.strings="", stringsAsFactors=F)
kmeans_df_s$CB=rownames(kmeans_df_s)
CNV_score=CNV_score%>%inner_join(kmeans_df_s,by="CB")
out <- data.frame(Cells=CNV_score$CB, CNV_score[,c(1,3,4,5)])
write.table(out, file=paste0(outpre,".CNV_score.xls"), sep="\t", quote=F, row=F)

## 设置颜色
#klen <- length(unique(CNV_score$Kmeans))
#color_v=RColorBrewer::brewer.pal(8, "Dark2")[1:klen] 
#names(color_v)=as.character(sort(unique(CNV_score$Kmeans)))
#CNV_score$Kmeans <- as.character(CNV_score$Kmeans)
#
## 画图
#p <- ggplot(CNV_score, aes(Kmeans, CNV_score)) + 
#     geom_violin(aes(fill=Kmeans),color="NA")+
#     scale_fill_manual(values = color_v)+
#     theme_bw()
#ggsave(p, file=paste0(outpre, ".violin.pdf"),width = 10,height = 6,units = "cm")
