#!/public2/Bio/pipeline/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript

library(reshape2)
library(ggplot2)
library(ggbeeswarm)
library(patchwork)
library(ggnewscale)
library(dplyr)

args <- commandArgs(TRUE)

Data <- read.table(args[1], head = T, sep = "\t")
mycluster <- sort(unique(Data$cluster))
Data$cluster <- factor(Data$cluster, levels = mycluster)

p1 <- ggplot() + 
      geom_beeswarm(data = subset(Data, ud == "none"), mapping = aes(logFC, py), colour = "#A9A9A9", cex = 1.5, size = 1) + #, priority = "descending") + 
      geom_beeswarm(data = subset(Data, ud == "Enriched"), mapping = aes(logFC, py, colour = logFC), cex = 1.5, size = 1) +
      scale_color_gradient('', low = "#9997C8", high = "#1111FF", guide = 'none') +
      new_scale("color") +
      geom_beeswarm(data = subset(Data, ud == "Depleted"), mapping = aes(logFC, py, colour = logFC), cex = 1.5, size = 1) +
      scale_color_gradient('', low = "#F02B2B", high = "#F78E8E", guide = 'none') +
      xlab("Log Fold Change") + ylab('') + 
      theme_bw() +
      theme(panel.grid.minor = element_blank(), panel.grid.major = element_blank()) +
      theme(axis.ticks.y = element_blank(), axis.text.y = element_blank(), axis.text.x = element_text(size = 13), axis.title.x = element_text(size = 18)) +
      #facet_wrap(vars(cluster), ncol = 1) + 
      facet_grid(cluster ~ .) + 
      theme(strip.background = element_rect(fill = NA, colour = NA), strip.text.y = element_text(size = 14, angle = 0))

dl <- read.table(args[2], head = T, sep = "\t")
dl$cluster <- factor(dl$cluster, levels = mycluster)

p0 <- ggplot() +
      geom_segment(data = dl, mapping = aes(x = x1, y = y1, xend = x2, yend = y2, color = ud), arrow = arrow(length = unit(0.2, "cm"))) + 
      scale_color_manual('', values = c('Enriched' = 'blue', 'Depleted' = 'red', 'none' = 'white')) + 
      xlab('') +  ylab('Cell type') + ylim(0, 1) + xlim(0, 1) + 
      theme_bw() + 
      theme(panel.grid.minor = element_blank(), panel.grid.major = element_blank()) +
      theme(axis.ticks = element_blank(), axis.text = element_blank(), axis.title.y = element_text(size = 18)) +
      #facet_wrap(vars(cluster), ncol = 1) +
      facet_grid(cluster ~ .) +
      theme(strip.background = element_rect(fill = NA, colour = NA), strip.text.y = element_blank()) + 
      #theme(strip.background = element_rect(fill =NA, colour = NA),strip.text.y =element_text(size = 5,angle =0))  +
      theme(legend.position = 'top')
      #pp <- p0 + p1 +  plot_layout(ncol = 2, heights = c(1.5, 2))

pp <- patchwork::wrap_plots(p0, p1, ncol = 2, widths = c(3, 7))
ggsave(pp, file = "Beeswarm_plot.pdf", width = 12, height = 6, limitsize = F)

