library(dplyr)
library(ggplot2)
library(ggpubr)

args <- commandArgs(T)

infile <- args[1]

data <- read.table(infile, sep = '\t', header = T)
data$Group <- factor(data$Group, levels = c("Non-Responder", "Responder"))

mysample <- unique(data$Sample)
for (i in mysample){
    data$Ratio[data$Sample == i] <- data$Num[data$Sample == i] / sum(data$Num[data$Sample == i])
}

mycluster <- sort(unique(data$Cluster))
mycolor <- c("#aac3db", "#356da6")
names(mycolor) <- c("Non-Responder", "Responder")

for (cc in mycluster){
	sub_data <- subset(data, subset = Cluster == cc)

	p0 <- ggplot(sub_data, aes(x = Group, y = Ratio)) +
		geom_boxplot(aes(color = Group), fill = NA) +
		geom_point() +
		labs(x = '', y = paste0('Proportion of ', cc)) +
		theme_bw() +
		theme(panel.grid = element_blank()) +
		scale_color_manual('Group', values = mycolor)


	p <- p0 + stat_compare_means(comparison = list(c("Non-Responder", "Responder")), method = 'wilcox.test', label = 'p.format')
	ggsave(p, file = paste0(cc, ".Wilcoxon.2-sided.BoxPlot.pdf"), width = 4, height = 5)

	p <- p0 + stat_compare_means(comparison = list(c("Non-Responder", "Responder")), method = 'wilcox.test', label = 'p.format', method.args = list(alternative = 'greater'))
	ggsave(p, file = paste0(cc, ".Wilcoxon.greater.BoxPlot.pdf"), width = 4, height = 5)

	p <- p0 + stat_compare_means(comparison = list(c("Non-Responder", "Responder")), method = 'wilcox.test', label = 'p.format', method.args = list(alternative = 'less'))
	ggsave(p, file = paste0(cc, ".Wilcoxon.less.BoxPlot.pdf"), width = 4, height = 5)


	p <- p0 + stat_compare_means(comparison = list(c("Non-Responder", "Responder")), method = 't.test', label = 'p.format')
	ggsave(p, file = paste0(cc, ".T-test.2-sided.BoxPlot.pdf"), width = 4, height = 5)

	p <- p0 + stat_compare_means(comparison = list(c("Non-Responder", "Responder")), method = 't.test', label = 'p.format', method.args = list(alternative = 'greater'))
	ggsave(p, file = paste0(cc, ".T-test.greater.BoxPlot.pdf"), width = 4, height = 5)

	p <- p0 + stat_compare_means(comparison = list(c("Non-Responder", "Responder")), method = 't.test', label = 'p.format', method.args = list(alternative = 'less'))
	ggsave(p, file = paste0(cc, ".T-test.less.BoxPlot.pdf"), width = 4, height = 5)
}

