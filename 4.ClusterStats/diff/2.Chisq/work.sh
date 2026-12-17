cut -f6,7 task/cluster/UMAP.data.xls > plot.tmp

mkdir -p Post-NR-vs-Post-R
py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/1.chisq/CD4/SetGroup.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/1.chisq/CD4/Post-NR-vs-Post-R.group plot.tmp Post-NR-vs-Post-R/plot.xls
sed -i 's?-V2??g' Post-NR-vs-Post-R/plot.xls
cd Post-NR-vs-Post-R
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/3.Diff/2.Chisq/Plot.R plot.xls ../../1.StatCompareMeans/Post-NR-vs-Post-R/plot.xls Post-NR Post-R
cva; cd -

mkdir -p Non-Responder-vs-Responder
py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/1.chisq/CD4/SetGroup.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/1.chisq/CD4/Non-Responder-vs-Responder.group plot.tmp Non-Responder-vs-Responder/plot.xls
sed -i 's?-V2??g' Non-Responder-vs-Responder/plot.xls
cd Non-Responder-vs-Responder
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/3.Diff/2.Chisq/Plot.R plot.xls ../../1.StatCompareMeans/Non-Responder-vs-Responder/plot.xls Non-Responder Responder
cva; cd -

