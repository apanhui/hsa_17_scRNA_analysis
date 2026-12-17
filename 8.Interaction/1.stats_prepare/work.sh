/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript Seurat.R
awk2 'NR>1{print "seurat","seurat","seurat",$2}' Aldoa.exp.xls | sed '1i cluster\tsample\tgroup\texp' > use.tmp
py STATS.py use.tmp stats.xls
