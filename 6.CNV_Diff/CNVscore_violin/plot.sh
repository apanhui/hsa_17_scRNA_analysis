cat {AR,BR,ANR}.CNV_score.xls | cut -f1,2 | awk '!a[$0]++' > all.score.tmp
grep -v Ref ../4.inferCNV/cell_cluster | fish - all.score.tmp > all.score.xls

cut -f1,7 task/cluster/UMAP.data.xls | sed '1s/cell/Cells/1' > all.cluster.tmp
py ~/pycode/merge_df.py all.score.xls all.cluster.tmp plot.xls left Cells
rm -rf *.tmp

/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript Plot.R plot.xls Epithelials
