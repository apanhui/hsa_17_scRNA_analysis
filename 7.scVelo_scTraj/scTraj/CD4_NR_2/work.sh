mkdir -p Post-NR-vs-Post-R
/home/sunyong/Python-3.5.2/bin/python /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Post-NR-vs-Post-R/5.Roe/CD4/regroup.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Post-NR-vs-Post-R/5.Roe/CD4/group.dict task/cluster/UMAP.data.xls Post-NR-vs-Post-R/cell_group

mkdir -p Non-Responder-vs-Responder
/home/sunyong/Python-3.5.2/bin/python /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Non-Responder-vs-Responder/5.Roe/CD4/regroup.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Non-Responder-vs-Responder/5.Roe/CD4/group.dict task/cluster/UMAP.data.xls Non-Responder-vs-Responder/cell_group

/public2/Bio/pipeline/Toolkit_ycli/miniforge3/conda/envs/seurat5/bin/Rscript /public2/Bio/pipeline/Toolkit_ycli/Eula/dev2/R/bin/seurat/seurat5to4.R task/cluster/obj.Rda obj.Rda
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript Seurat.R
