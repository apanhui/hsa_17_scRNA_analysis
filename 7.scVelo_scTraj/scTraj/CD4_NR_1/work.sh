mkdir -p Post-NR-vs-Post-R Non-Responder-vs-Responder
ln -sf /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/3.Diff/3.Milo/CD4Tex/Post-NR-vs-Post-R/cell_group $PWD/Post-NR-vs-Post-R/
ln -sf /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/3.Diff/3.Milo/CD4Tex/Non-Responder-vs-Responder/cell_group $PWD/Non-Responder-vs-Responder/
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript Seurat.R
