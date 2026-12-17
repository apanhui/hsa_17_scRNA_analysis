awk2 'NR>1{print$1,$4,$4,$5,$2}' /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_26/6.AddModuleScore/CD4T_V2/AddModuleScore.score.xls | sed '1i Cells\torig.ident\tGroups\tseurat_clusters\tScores' > Exhaustion.plot.xls
awk2 'NR>1{print$1,$4,$4,$5,$3}' /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_26/6.AddModuleScore/CD4T_V2/AddModuleScore.score.xls | sed '1i Cells\torig.ident\tGroups\tseurat_clusters\tScores' > Infiltrating.plot.xls

for i in Exhaustion Infiltrating; do
	grep "Post-NR" /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Post-NR-vs-Post-R/2.GroupDiff/CD4/group.dict | fish - ${i}.plot.xls -fc 2 | awk2 '{print$1,$2,"Post-NR","Cluster"$4,$5}' | sed '1i Cells\tSample\tGroup\tCluster\tScore' > Post-NR-vs-Post-R.${i}.plot.xls;
	grep "Post-R" /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Post-NR-vs-Post-R/2.GroupDiff/CD4/group.dict | fish - ${i}.plot.xls -fc 2 | awk2 '{print$1,$2,"Post-R","Cluster"$4,$5}' >> Post-NR-vs-Post-R.${i}.plot.xls;
	grep "Non-Responder" /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Non-Responder-vs-Responder/1.AddModuleScore/CD4/group.dict | fish - ${i}.plot.xls -fc 2 | awk2 '{print$1,$2,"Non-Responder","Cluster"$4,$5}' | sed '1i Cells\tSample\tGroup\tCluster\tScore' > Non-Responder-vs-Responder.${i}.plot.xls;
	grep -v "Non-Responder" /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Non-Responder-vs-Responder/1.AddModuleScore/CD4/group.dict | fish - ${i}.plot.xls -fc 2 | awk2 '{print$1,$2,"Responder","Cluster"$4,$5}' >> Non-Responder-vs-Responder.${i}.plot.xls;
done

for i in Exhaustion Infiltrating; do
	for j in Post-NR-vs-Post-R Non-Responder-vs-Responder; do
		/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript Plot.R ${j}.${i}.plot.xls ${j} ${i};
	done;
done

cat *.SummaryStats.xls | awk '!a[$0]++' > all.SummaryStats.xls 
cat *.ComparisonStats.xls | awk '!a[$0]++' > all.ComparisonStats.xls
