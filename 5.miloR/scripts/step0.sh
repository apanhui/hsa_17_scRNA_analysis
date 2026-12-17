## prepare
mkdir -p Post-NR-vs-Post-R
/home/sunyong/Python-3.5.2/bin/python /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Post-NR-vs-Post-R/3.Milo/CD4/regroup.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Post-NR-vs-Post-R/3.Milo/CD4/group.dict task/cluster/UMAP.data.xls Post-NR-vs-Post-R/cell_group
mkdir -p Non-Responder-vs-Responder
/home/sunyong/Python-3.5.2/bin/python /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Non-Responder-vs-Responder/3.Milo/CD4/regroup.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Non-Responder-vs-Responder/3.Milo/CD4/group.dict task/cluster/UMAP.data.xls Non-Responder-vs-Responder/cell_group
