cat samples.list | while read i; do
	mkdir -p ${i};
	awk2 -v sp=$i '$1~sp||NR==1' /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_3/1.cNMF/cell_cluster > ${i}/cell_cluster;
done
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript GetRawMtx.R

cat samples.list | while read i; do echo "cd $PWD/${i}; source /Bio/User/yehaibing/miniconda3/bin/activate cnmf_env; /Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py prepare --output-dir $PWD/${i} --name Aneuploid -c Aneuploid.counts.tsv -k 5 6 7 8 9 10 11 12 13 --n-iter 100 --total-workers 1 --seed 14 --numgenes 2000"; done > step1.sh
perl /Bio/Bin/pipeline//System_Programs/qsub_sge_monitor/qsub-sge.pl -time 300 --interval 3 --convert no --ppn 1 --queue centos7 --maxjob 6 step1.sh

cat samples.list | while read i; do echo "cd $PWD/${i}; source /Bio/User/yehaibing/miniconda3/bin/activate cnmf_env; /Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py factorize --output-dir $PWD/${i} --name Aneuploid --worker-index 0"; done > step2.sh
perl /Bio/Bin/pipeline//System_Programs/qsub_sge_monitor/qsub-sge.pl -time 300 --interval 3 --convert no --ppn 1 --queue centos7 --maxjob 6 step2.sh

cat samples.list | while read i; do echo "cd $PWD/${i}; source /Bio/User/yehaibing/miniconda3/bin/activate cnmf_env; /Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py combine --output-dir $PWD/${i} --name Aneuploid"; done > step3.sh
perl /Bio/Bin/pipeline//System_Programs/qsub_sge_monitor/qsub-sge.pl -time 300 --interval 3 --convert no --ppn 1 --queue centos7 --maxjob 6 step3.sh

rm $PWD/*/Aneuploid/cnmf_tmp/Aneuploid.spectra.k_*.iter_*.df.npz

source /Bio/User/yehaibing/miniconda3/bin/activate cnmf_env; cat samples.list | while read i; do /Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py k_selection_plot --output-dir $PWD/${i} --name Aneuploid; done

/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/ANR1 --name Aneuploid --components 13 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/ANR2 --name Aneuploid --components 8 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/ANR3 --name Aneuploid --components 9 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/ANR4 --name Aneuploid --components 9 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/ANR5 --name Aneuploid --components 12 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/ANR6 --name Aneuploid --components 6 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/ANR7 --name Aneuploid --components 7 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/AR1 --name Aneuploid --components 7 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/AR2 --name Aneuploid --components 11 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/AR3 --name Aneuploid --components 11 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/AR4 --name Aneuploid --components 7 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/BR1 --name Aneuploid --components 10 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/BR2 --name Aneuploid --components 8 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/BR3 --name Aneuploid --components 10 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/BR4 --name Aneuploid --components 8 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/BR5 --name Aneuploid --components 5 --local-density-threshold 0.1 --show-clustering
/Bio/User/yehaibing/miniconda3/envs/cnmf_env/bin/python /Bio/User/yehaibing/software/cNMF-master/cnmf.py consensus --output-dir $PWD/BR6 --name Aneuploid --components 5 --local-density-threshold 0.1 --show-clustering
