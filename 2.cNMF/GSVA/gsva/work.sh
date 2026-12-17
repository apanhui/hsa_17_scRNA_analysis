mkdir -p GSVA
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript gsva.R -e $PWD/exp.xls -o $PWD/GSVA -t $PWD/hallmarkcancersea.gmt
