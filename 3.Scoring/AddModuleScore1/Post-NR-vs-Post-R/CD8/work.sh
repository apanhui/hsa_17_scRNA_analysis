py regroup.py group.dict task/cluster/UMAP.data.xls cell_group
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript Seurat.R
ls *.glist | sed 's/.glist//g' | while read i; do /state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript Plot.R ${i}.plot.xls ${i}; done
