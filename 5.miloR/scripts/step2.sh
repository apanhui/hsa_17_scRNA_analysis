cd Post-NR-vs-Post-R
rename "-V2" "" *.xls
perl /public2/Bio/Project/GHRB20050010-4/GHRB20050010-4_sup_66/Work/data_v2.pl .
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/3.Diff/3.Milo/CAFs/Plot.R draw.tmp.txt line.txt
cva; cd -

cd Non-Responder-vs-Responder
rename "-V2" "" *.xls
perl /public2/Bio/Project/GHRB20050010-4/GHRB20050010-4_sup_66/Work/data_v2.pl .
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_14/3.Diff/3.Milo/CAFs/Plot.R draw.tmp.txt line.txt
cva; cd -
