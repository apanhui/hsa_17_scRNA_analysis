library(ggplot2)
library(dplyr)
library(reshape2)

args <- commandArgs(T)

infile1 <- args[1]
infile2 <- args[2]
group1  <- args[3]
group2  <- args[4]


ChisqTest <- function(data, samples = NULL){
        if ( ! is.null(samples) ) {
                index <- samples[colnames(data)]
                dt <- do.call(cbind, by(colnames(data), index, function(x) rowSums(data[,x,drop = F])))
        } else {
                dt <- data
        }
        group.pairs <- t(combn(colnames(dt), 2))
        colnames(group.pairs) <- c('group1', 'group2')
        result <- NULL
        for ( i in rownames(dt) ) {
                dt.sub <- rbind(dt[i,,drop=F], rest = colSums(dt[rownames(dt)!=i,,drop=F]))
                print(dt.sub)
                out <- data.frame(Cluster = i, group.pairs,
                        p = apply(group.pairs, 1, function(x) chisq.test(dt.sub[,x])$p.value)
                )
                out <- out[!is.na(out$p),]
                result <- rbind(result, out)
        }
        symnum.args <- list(
                cutpoints = c(0, 0.0001, 0.001, 0.01, 0.05, Inf),
                symbols = c("****", "***", "**", "*", "ns"),
                x = result$p)
        result$p.signif <- do.call(stats::symnum, symnum.args)
        return(result)
}


data1 <- read.table(infile1, sep = '\t', header = T)
mycluster <- sort(unique(data1$Cluster))

df <- data1[, c("Cluster", "Group", "Num")]
df <- dcast(df, Cluster ~ Group, value.var = "Num")
rownames(df) <- df$Cluster
df$Cluster <- NULL

stats <- ChisqTest(df)
print(stats)

data2 <- read.table(infile2, sep = '\t', header = T)
data2$Group <- factor(data2$Group, levels = c(args[3], args[4]))

mysample <- unique(data2$Sample)
for (i in mysample){
    data2$Ratio[data2$Sample == i] <- data2$Num[data2$Sample == i] / sum(data2$Num[data2$Sample == i])
}

mycolor <- c("#aac3db", "#356da6")
names(mycolor) <- c(args[3], args[4])

for (cc in mycluster){
	sub <- subset(data2, Cluster == cc)

	pv <- round(as.numeric(stats$p[stats$Cluster == cc]), digit = 2)
	if (pv == 0){
		mylabel <- "p < 0.001"
	}else{
		mylabel <- paste0("p = ", pv)
	}

	p <- ggplot(sub, aes(x = Group, y = Ratio)) +
		ylim(0, max(sub$Ratio) * 1.1) +
		geom_boxplot(aes(color = Group), fill = NA) +
		geom_point() +
		geom_text(x = 1.5, y = max(sub$Ratio) * 1.05, label = mylabel, hjust = 0.5, vjust = 0.5, size = 4) +
		labs(x = '', y = paste0('Proportion of ', cc)) +
		theme_bw() +
		theme(panel.grid = element_blank(), axis.text = element_text(face = 'bold'), axis.title = element_text(face = 'bold'), legend.title = element_text(face = 'bold')) +
		scale_color_manual('Group', values = mycolor)

	ggsave(p, file = paste0(args[3], "-vs-", args[4], ".", cc, ".ChisqTest.BoxPlot.pdf"), width = 4, height = 5)
}

