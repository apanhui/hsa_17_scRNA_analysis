library(ComplexHeatmap)
library(RColorBrewer)

data <- read.table("allPearson.xls", sep = '\t', header = T, row.names = 1)
data <- as.matrix(data)
#print(head(data))

pdf("Clustering.Cor.Heatmap.pdf", height = 30, width = 30)
Heatmap(data,
        name = "Pearson Correlation",
        #col = colorRamp2(c(-1, 0, 1), c("blue", "white", "red")),
        show_row_names = TRUE,
        show_column_names = TRUE)
dev.off()

