sed 's?,"new":"?\t?g; s?"},{"old":?\n?g; s?\[{"old":??g; s?"}\]??g; s?\"??g' task/cluster.json > cluster.dict
recluster2 cluster.dict task/cluster/UMAP.data.xls cell_cluster
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript Seurat.R
