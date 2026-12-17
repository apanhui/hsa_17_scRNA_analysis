mkdir -p Post-NR-vs-Post-R
cut -f6,7 task/cluster/UMAP.data.xls | sed 1d > Post-NR-vs-Post-R/sample_cluster.tmp
grep "Post-R" /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Post-NR-vs-Post-R/2.GroupDiff/CD4/group.dict | fish - Post-NR-vs-Post-R/sample_cluster.tmp | awk '{print$0"\tPost-R"}' | sort | uniq -c | awk '{print$2"\t"$4"\t"$3"\t"$1}' | sed '1i Sample\tGroup\tCluster\tNum' > Post-NR-vs-Post-R/plot.tmp
grep "Post-NR" /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Post-NR-vs-Post-R/2.GroupDiff/CD4/group.dict | fish - Post-NR-vs-Post-R/sample_cluster.tmp | awk '{print$0"\tPost-NR"}' | sort | uniq -c | awk '{print$2"\t"$4"\t"$3"\t"$1}' >> Post-NR-vs-Post-R/plot.tmp
py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_10/1.BoxPlot/FillBlank.py Post-NR-vs-Post-R/plot.tmp Post-NR-vs-Post-R/plot.xls
sed -i 's?-V2??g' Post-NR-vs-Post-R/plot.xls
cd Post-NR-vs-Post-R
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/3.Diff/1.DiffTest/Plot.R plot.xls
cva; cd -

mkdir -p Non-Responder-vs-Responder
cut -f6,7 task/cluster/UMAP.data.xls | sed 1d > Non-Responder-vs-Responder/sample_cluster.tmp
grep -v "Non-Responder" /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Non-Responder-vs-Responder/1.AddModuleScore/CD4/group.dict | fish - Non-Responder-vs-Responder/sample_cluster.tmp | awk '{print$0"\tResponder"}' | sort | uniq -c | awk '{print$2"\t"$4"\t"$3"\t"$1}' | sed '1i Sample\tGroup\tCluster\tNum' > Non-Responder-vs-Responder/plot.tmp
grep "Non-Responder" /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Non-Responder-vs-Responder/1.AddModuleScore/CD4/group.dict | fish - Non-Responder-vs-Responder/sample_cluster.tmp | awk '{print$0"\tNon-Responder"}' | sort | uniq -c | awk '{print$2"\t"$4"\t"$3"\t"$1}' >> Non-Responder-vs-Responder/plot.tmp
py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_10/1.BoxPlot/FillBlank.py Non-Responder-vs-Responder/plot.tmp Non-Responder-vs-Responder/plot.xls
sed -i 's?-V2??g' Non-Responder-vs-Responder/plot.xls
cd Non-Responder-vs-Responder
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Non-Responder-vs-Responder/2.GroupDiff/All/Plot.R plot.xls
cva; cd -

#rm -rf */*.tmp
