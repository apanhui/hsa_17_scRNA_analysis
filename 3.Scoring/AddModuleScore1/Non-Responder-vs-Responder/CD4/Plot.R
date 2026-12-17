library(dplyr)
library(ggplot2)
library(ggpubr)

args <- commandArgs(T)

infile <- args[1]
opfx   <- args[2]

data <- read.table(infile, sep = '\t', header = T)
data$Groups <- factor(data$Groups, levels = c("Non-Responder", "Responder"))

mycluster <- sort(unique(data$seurat_clusters))
mycolor <- c("#aac3db", "#356da6")
names(mycolor) <- c("Non-Responder", "Responder")

for (cc in mycluster){
	sub_data <- subset(data, subset = seurat_clusters == cc)

	p <- ggplot(sub_data, aes(x = Groups, y = Scores)) +
		geom_violin(aes(fill = Groups), color = 'black') +
		geom_boxplot(fill = 'black', color = 'black', width = 0.1) +
		labs(x = '', y = paste0(opfx, " Score")) +
		stat_compare_means(comparison = list(c("Non-Responder", "Responder"))) +
		theme_bw() +
		theme(panel.grid = element_blank()) +
		scale_fill_manual('Group', values = mycolor)

	pdf(paste0(opfx, ".", cc, ".ViolinPlot.pdf"), height = 4, width = 4)
	print(p)
	dev.off()
}

