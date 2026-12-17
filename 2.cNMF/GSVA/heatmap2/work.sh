sed 's/ /_/g' /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_7/1.GSVA/GSVA/hallmarkcancersea.gsva.xls > all.gsva.xls
cut -f1,3- /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_7/1.GSVA/hallmarkcancersea.gmt | sed 's/ /_/g' > all.geneset
fish target.pathways all.gsva.xls > target.gsva.xls

py SortIndex.py target.gsva.xls target.pathway.order.xls
py SortIndex.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_6/1.GSVA/exp.xls all.gene.order.xls

cat target.pathway.order.xls | while read i j; do
	awk2 -v pathway=$i '$1==pathway' all.geneset | cut -f2- | sed 's/\t/\n/g' | fish - all.gene.order.xls | awk2 -v pathway=$i -v order=$j '$2==order{print$1,pathway}';
done > all.plot.tmp
#cut -f1 all.plot.tmp | sort -u > plot.glist

head -1 /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_6/1.GSVA/exp.xls > plot.xls
cat target.pathways | while read i; do
	awk2 -v pathway=$i '$2==pathway{print$1}' all.plot.tmp | fish - /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_6/1.GSVA/exp.xls >> plot.xls;
done

/Bio/Bin/pipeline//System_Programs/Rscript.3.6.0 pheatmap.r plot.xls . TargetGenes.heatmap NA "#2F70AD,#FFFFFF,#BA2831" no none no FALSE row NA 12 10 NA TRUE

## table
cat target.pathways | while read i; do
	awk2 -v pathway=$i '$2==pathway{print$1}' all.plot.tmp | fish - /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_6/1.GSVA/exp.xls | awk2 -v pathway=$i '{print pathway,$0}';
done | sed '1i Pathway\tGene\tM1-Exp\tM2-Exp\tM3-Exp\tM4-Exp\tM5-Exp' > part1.xls

cat target.pathways | while read i; do
	awk2 -v pathway=$i '$1==pathway' all.gsva.xls;
done | sed '1i Pathway\tM1-Score\tM2-Score\tM3-Score\tM4-Score\tM5-Score' > part2.xls

cut -f2- /kfs/Database/pipRef/Homo_sapiens/Ensembl_release113/ref4singlecell/Ensembl/annot/ref.Annot.txt | sed '1s/Symbol/Gene/1' > part3.xls

py ~/pycode/merge_df.py part1.xls part2.xls result.tmp left Pathway
py ~/pycode/merge_df.py result.tmp part3.xls result.xls left Gene
