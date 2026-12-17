library(ggplot2)
library(dplyr)
library(ggpubr)

args <- commandArgs(T)

infile  <- args[1]
compare <- args[2]
geneset <- args[3]

data <- read.table(infile, sep = '\t', header = T, check.names = F)
data$Group <- factor(data$Group)

mygroup <- sort(unique(data$Group))
print(mygroup)
if ("Responder" %in% mygroup) {
	mycolor <- c("#bcbcbc", "#861a1c")
} else {
	mycolor <- c("#99c8d8", "#186fa6")
}
names(mycolor) <- mygroup

mycluster <- sort(unique(data$Cluster))
mycompare <- list(c(mygroup[1], mygroup[2]))

for (cc in mycluster) {
	df <- subset(data, Cluster == cc)

	stats <- compare_means(Score ~ Group, data = df, method = 'wilcox.test')
	stats <- data.frame(GeneSet = geneset, Cluster = cc, Group1 = stats$group1, Group2 = stats$group2, Pvalue = stats$p, Padjust = stats$p.adj, Signif = stats$p.signif, Method = stats$method)
	write.table(stats, paste0(geneset, ".", mygroup[1], "-vs-", mygroup[2], ".", cc, ".ComparisonStats.xls"), sep = '\t', quote = F, row.names = F)

	summa <- summary(as.vector(df$Score[df$Group == mygroup[1]]))
	summa <- as.data.frame(do.call(cbind, lapply(summa, as.character)))
	summa$GeneSet <- geneset
	summa$Group <- mygroup[1]
	summa$Cluster <- cc
	write.table(summa, paste0(geneset, ".", mygroup[1], ".", cc, ".SummaryStats.xls"), sep = '\t', quote = F, row.names = F)
	summa <- summary(as.vector(df$Score[df$Group == mygroup[2]]))
	summa <- as.data.frame(do.call(cbind, lapply(summa, as.character)))
	summa$GeneSet <- geneset
	summa$Group <- mygroup[2]
	summa$Cluster <- cc
	write.table(summa, paste0(geneset, ".", mygroup[2], ".", cc, ".SummaryStats.xls"), sep = '\t', quote = F, row.names = F)

	p <- ggplot(df, aes(x = Group, y = Score)) +
		ylim(min(df$Score), max(df$Score) * 1.1) +
		geom_violin(aes(fill = Group), alpha = 0.7) +
		geom_boxplot(color = 'black', fill = 'white', width = 0.2, alpha = 0.9) +
		stat_compare_means(method = 'wilcox.test', label = "p.format", hjust = 0.5, vjust = 0.5) +
		labs(x = '', y = paste0(geneset, " Score"), title = cc) +
		scale_fill_manual('', values = mycolor) +
		theme_bw() +
		theme(panel.grid = element_blank(), legend.position = 'none')

	ggsave(paste0(geneset, ".", mygroup[1], "-vs-", mygroup[2], ".", cc, ".ViolinPlot.pdf"), width = 4, height = 4)
}
