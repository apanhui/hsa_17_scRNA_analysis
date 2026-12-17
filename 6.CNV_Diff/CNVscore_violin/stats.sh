for i in AR BR ANR; do
	/Bio/Bin/pipeline/InferCNV/dev/Rsc4 /kfs2/Bio/Project/lianglili/GHR24080178/GHR24080178_sup_7/2.CNV_score/CNV_score.R /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_19/4.inferCNV/pipe/1.CNV/infercnv/0.infercnv.subcluster.leiden.${i}.rds /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_19/4.inferCNV/pipe/1.CNV/infercnv/1.infercnv.${i}.predict.xls $PWD/${i};
done
