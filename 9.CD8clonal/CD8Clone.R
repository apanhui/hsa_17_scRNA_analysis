library(ggstatsplot)
library(tidyverse)
library(Startrac)

# Load function
topbar <- function(x){
  return(median(x) + sd(x) / sqrt(length(x)))
}
bottombar <- function(x){
  return(median(x) - sd(x) / sqrt(length(x)))
}

Tcell_TCR_Clone <- readRDS("~/Data/Program/PrepareForLife/TCR/RCode/Tcell_TCR_Clone.RDS")
Tcell_TCR_Clone <- subset(Tcell_TCR_Clone, Frequency > 0)
Tcell_TCR_Clone$orig.ident[Tcell_TCR_Clone$orig.ident == "BR3"] <- "BNR3"
Tcell_TCR_Clone$group <- substr(Tcell_TCR_Clone$orig.ident, 1, nchar(Tcell_TCR_Clone$orig.ident) - 1)
Tcell_TCR_Clone$MajorCelltype <- str_split_fixed(Tcell_TCR_Clone$seurat_clusters, "-", 2)[ ,1]
CD8 <- subset(Tcell_TCR_Clone, MajorCelltype== "CD8T")
CD4 <- subset(Tcell_TCR_Clone, MajorCelltype== "CD4T")

CD4$CloneStatus <- NA
CD4$CloneStatus[CD4$Frequency >= 3] <- "n ≥ 3"
CD4$CloneStatus[CD4$Frequency < 3] <- "n < 3"

CD8$CloneStatus <- NA
CD8$CloneStatus[CD8$Frequency >= 3] <- "n ≥ 3"
CD8$CloneStatus[CD8$Frequency < 3] <- "n < 3"

CD4$group <- factor(CD4$group, levels = c("BR", "AR", "BNR", "ANR"))


plgroup <- subset(CD4, group %in% c("BR", "BNR"))
plgroup <- subset(CD4, group %in% c("AR"))
plgroup <- subset(CD4, group %in% c("ANR"))
ggbarstats(
  data = plgroup,
  x = CloneStatus,
  y = seurat_clusters)+
  scale_fill_manual(values = c("#EBA07EFF", "#5D74A5FF"))

CD4 <- subset(CD4, group == "BR")
TCR_Input <- data.frame(Cell_Name = CD4$barcode)
TCR_Input <- cbind(TCR_Input,
                   CD4[ ,c("CTaa", "orig.ident", "orig.ident", 
                           "group", "orig.ident", "seurat_clusters", 
                           "orig.ident")])
colnames(TCR_Input) <- c("Cell_Name", "clone.id", "clone.status", 
                         "patient", "sampleType", "stype", "majorCluster", 
                         "loc")
TCR_Input$clone.status <- "Clonal"
TCR_Input$stype <- "CD8"
TCR_Input$loc <- "T"

CD8 <- subset(Tcell_TCR_Clone, MajorCelltype== "CD8T")
CD4 <- subset(Tcell_TCR_Clone, MajorCelltype== "CD4T")


CD8 <- subset(CD8, orig.ident %in% c("BR1", "BR2", "BR4", "BR5", "AR1", "AR2", "AR3", "AR4"))
# CD8 <- subset(CD8, orig.ident %in% c("BNR3", "ANR1"))

CD8 <- subset(Tcell_TCR_Clone, MajorCelltype== "CD8T")
CD8 <- subset(CD8, orig.ident %in% c("BR4", "AR4"))
CD8$seurat_clusters <- paste(CD8$group, CD8$seurat_clusters, sep = "_")
TCR_Input <- data.frame(Cell_Name = CD8$barcode)
TCR_Input <- cbind(TCR_Input,
                   CD8[ ,c("CTaa", "orig.ident", "orig.ident", 
                           "group", "orig.ident", "seurat_clusters", 
                           "orig.ident")])
colnames(TCR_Input) <- c("Cell_Name", "clone.id", "clone.status", 
                         "patient", "sampleType", "stype", "majorCluster", 
                         "loc")
TCR_Input$clone.status <- "Clonal"
TCR_Input$stype <- "CD8"
TCR_Input$loc <- "T"
Out <- Startrac.run(TCR_Input, proj = "TCR", verbose = T)
TransitionTCR <- Out@pIndex.tran
TransitionTCR <- subset(TransitionTCR, aid == "TCR")
TransitionTCR <- TransitionTCR[ ,-1:-2]
rownames(TransitionTCR) <- TransitionTCR$majorCluster
TransitionTCR <- TransitionTCR[ ,-1]
TransitionTCR <- TransitionTCR[which(str_split_fixed(rownames(TransitionTCR), "_", 2)[ ,1] == "AR"), ]
TransitionTCR <- TransitionTCR[ ,which(str_split_fixed(colnames(TransitionTCR), "_", 2)[ ,1] == "BR")]

bk <- seq(0, 0.1, by = 0.01)
pheatmap::pheatmap(TransitionTCR, scale="none",
                   cluster_rows = F,
                   cluster_cols = F,
                   show_rownames = T,
                   show_colnames = T,
                   color = paletteer::paletteer_c("grDevices::Blue-Yellow", n = length(bk), direction = -1),
                   annotation_colors = ann_colors,
                   border=NA,
                   fontsize = 10,
                   breaks = bk,
                   display_numbers = F,
                   # annotation_col = Group,
                   number_color = "white",
                   fontsize_number = 10,
                   legend_breaks = seq(0, 0.1, 0.05))











Out <- Startrac.run(TCR_Input, proj = "TCR", verbose = T)
TransitionTCR <- Out@cluster.data
TransitionTCR <- subset(TransitionTCR, aid != "TCR")
TransitionTCR$Group <- substr(TransitionTCR$aid, 1, nchar(TransitionTCR$aid) - 1)


# Color palette
plGroupColor <- c("#DFEDD7", "#D8E1F1", "#FCEFCA", "#FADCE8")
names(plGroupColor) <- c("AR", "BR", "BNR", "ANR")

TransitionTCR$Group <- factor(TransitionTCR$Group, levels = c("BR", "AR", "BNR", "ANR"))
ggplot(TransitionTCR, aes(Group,
                          expa,
                          fill = Group))+
  stat_summary(geom = 'bar', fun = 'median',cex = 1.3, width = 0.6)+
  # stat_summary(geom = 'errorbar',fun.min = bottombar, fun.max = topbar, width=.2, cex = 0.8, color = 'black')+
  ggprism::theme_prism()+
  xlab("Group")+
  ylab("Expansion score")+
  scale_y_continuous(expand = c(0,0))+
  scale_fill_manual(values = plGroupColor)+
  stat_compare_means(label.y = 0.05)+
  facet_wrap(~ majorCluster)


