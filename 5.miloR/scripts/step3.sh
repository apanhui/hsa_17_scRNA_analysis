cd Non-Responder-vs-Responder
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript Milo_Merge.R $PWD/../v4.Rda Non-Responder,Responder clusters.list
cd -

cd Post-NR-vs-Post-R
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript Milo_Merge.R $PWD/../v4.Rda Post-NR,Post-R clusters.list
cd -
