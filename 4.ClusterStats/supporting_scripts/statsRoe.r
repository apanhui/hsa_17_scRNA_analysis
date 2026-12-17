library(ggplot2)
library(reshape2)

args = commandArgs(T)

infile <- args[1]
opfx   <- args[2]

data = read.table(infile, header = TRUE, sep = '\t', check.names = F)
row_names = data[, 1]
data = data[, -1]
rownames(data) <- row_names

res <- chisq.test(data)
Roe <- res$observed/res$expected

melted_Roe <- melt(Roe, na.rm = TRUE)
colnames(melted_Roe) <- c("Cluster", "Group", "value")

melted_Roe

## Heatmap
p <- ggplot(data = melted_Roe, aes(Cluster, Group,  fill = value)) +
     geom_tile() + 
     scale_fill_gradient2(low = "#1d1df5", high = "#ea3527", mid = "#ffffff", midpoint = 1, space = "Lab", name = "Ro/e") +
     theme_minimal() + 
     theme(axis.text.x = element_text(angle = 90, vjust = 0.5, size = 12, hjust = 1)) +
     coord_fixed()

ggsave(paste0(opfx, ".roe.pdf"), p, dpi = 300)
