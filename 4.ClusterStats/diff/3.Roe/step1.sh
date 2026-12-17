## Post-NR-vs-Post-R
mkdir -p Post-NR-vs-Post-R
/home/sunyong/Python-3.5.2/bin/python /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Post-NR-vs-Post-R/5.Roe/CD4/regroup.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Post-NR-vs-Post-R/5.Roe/CD4/group.dict task/cluster/UMAP.data.xls Post-NR-vs-Post-R/cell_group
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/3.Diff/4.Roe/All/Seurat.R $PWD/Post-NR-vs-Post-R

## Non-Responder-vs-Responder
mkdir -p Non-Responder-vs-Responder
/home/sunyong/Python-3.5.2/bin/python /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Non-Responder-vs-Responder/5.Roe/CD4/regroup.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Non-Responder-vs-Responder/5.Roe/CD4/group.dict task/cluster/UMAP.data.xls Non-Responder-vs-Responder/cell_group
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/3.Diff/4.Roe/All/Seurat.R $PWD/Non-Responder-vs-Responder
