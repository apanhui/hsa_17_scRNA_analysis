library(ggplot2)
library(ggpubr)
library(dplyr)

args <- commandArgs(T)

infile <- args[1]
opfx   <- args[2]

data <- read.table(infile, header = T, sep = '\t', check.names = F)
myorder <- sort(as.numeric(unique(data$Cluster)))
data$Cluster <- factor(data$Cluster, levels = myorder)

source("~/rscript/10xlib.R", chdir = T)
mycolor <- GDcolor("q", 4)
mycolor <- mycolor[1:length(myorder)]

p <- ggplot(data, aes(x = Cluster, y = CNV_score, fill = Cluster)) +
	ylim(0, 0.03) +
	geom_violin() +
	stat_compare_means() +
	labs(x = '', y = 'CNV score') +
	scale_fill_manual('', values = mycolor) +
	theme_bw() + 
	theme(panel.grid = element_blank(), legend.position = 'none')
ggsave(paste0(opfx, ".ViolinPlot.pdf"), width = 12, height = 6)

p <- ggplot(data, aes(x = Cluster, y = CNV_score, fill = Cluster)) +
	ylim(0, 0.03) +
	geom_violin() +
	geom_boxplot(width = 0.25, fill = 'white', outlier.shape = NA) +
	stat_compare_means() +
	labs(x = '', y = 'CNV score') +
	scale_fill_manual('', values = mycolor) +
	theme_bw() +
	theme(panel.grid = element_blank(), legend.position = 'none')
ggsave(paste0(opfx, ".ViolinPlot.BoxPlot.pdf"), width = 12, height = 6)

