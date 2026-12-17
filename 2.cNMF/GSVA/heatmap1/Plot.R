library(ComplexHeatmap)
library(RColorBrewer)
library(dplyr)

data <- read.table("allPearson.xls", sep = '\t', header = T, row.names = 1)
myorder <- readLines("order.list") %>% rev()
data <- data[myorder, myorder]

data <- as.matrix(data)
#print(head(data))

mycolor <- colorRampPalette(rev(brewer.pal(11, 'RdBu')))(50)

pdf("5-Modules.Cor.Heatmap.pdf", height = 30, width = 30)
Heatmap(data,
        name = "Pearson Correlation",
	cluster_rows = F,
	cluster_columns = F,
        col = mycolor,
        show_row_names = TRUE,
        show_column_names = TRUE#,
	#rect_gp = gpar(col = "white", lty = 1, lwd = 2)
	)
dev.off()

