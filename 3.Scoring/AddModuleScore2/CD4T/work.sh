for i in Exhaustion Infiltrating; do
	fish ${i}.sym /kfs/Database/pipRef/Homo_sapiens/Ensembl_release113/ref4singlecell/Ensembl/annot/ref.gen2sym -fc 2 | cut -f1 > ${i}.glist;
done

sed 's?,"new":"?\t?g; s?"},{"old":?\n?g; s?\[{"old":??g; s?"}\]??g; s?\"??g' task/cluster.json > cluster.dict
recluster2 cluster.dict task/cluster/UMAP.data.xls cell_cluster
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript Seurat.R

