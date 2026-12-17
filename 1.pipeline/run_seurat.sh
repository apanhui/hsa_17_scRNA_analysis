sed -n '/Doublet/p' pipe_out/2.Seurat/doubletfinder/*/DF.classify.*xls | cut -f1 > pipe_out/2.Seurat/doubletfinder/doublet.xls
miniconda/miniconda3/envs/R432/bin/Rscript Seurat.R parameter.yaml pipe_out/2.Seurat Seurat_lib.R
