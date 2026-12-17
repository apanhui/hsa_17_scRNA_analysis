## Left
cat /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/3.Enrich/Module5.list /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/3.Enrich/Module4.list /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/3.Enrich/Module3.list /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/3.Enrich/Module2.list /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/3.Enrich/Module1.list > order.list
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript Plot.R

## right
head -1 ../4.pt/all.gsva.xls > plot.gsva.xls
cat target.pathways | while read i; do awk2 -v pathway=$i '$1==pathway' ../4.pt/all.gsva.xls; done | tr A-Z a-z >> plot.gsva.xls
sed -i 's/_/ /g' plot.gsva.xls
# vi plot.gsva.xls
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript Plot2.R
