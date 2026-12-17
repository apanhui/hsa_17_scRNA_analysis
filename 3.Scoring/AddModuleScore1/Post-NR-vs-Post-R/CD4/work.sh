ls *.sym | sed 's/.sym//g' | while read i; do fish ${i}.sym /kfs/Database/pipRef/Homo_sapiens/Ensembl_release113/ref4singlecell/Ensembl/genes/name_list.xls -fc 3 | cut -f1 > ${i}.glist; done
py regroup.py group.dict task/cluster/UMAP.data.xls cell_group
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript Seurat.R

ls *.sym | sed 's/.sym//g' | while read i; do /state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript Plot.R ${i}.plot.xls ${i}; done
