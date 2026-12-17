set -e
sh /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/shell/s1_1.bam2loom.sh >/kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/shell/s1_1.bam2loom.sh.log 2>&1

# step s1_2: loom2adata
echo [`date +"%F %T"`] start to run step 2, loom2adata ...
/opt/gridengine/bin/linux-x64/qsub -wd /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/shell -S /bin/sh -sync y -q centos7 -l vf=60G -pe smp 3  /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/shell/s1_2.loom2adata.sh
echo [`date +"%F %T"`] finished step 2, loom2adata.


# step s1_3: scTraj
echo [`date +"%F %T"`] start to run step 3, scTraj ...
/opt/gridengine/bin/linux-x64/qsub -wd /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/shell -S /bin/sh -sync y -q centos7 -l vf=10G  /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/shell/s1_3.scTraj.sh
echo [`date +"%F %T"`] finished step 3, scTraj.


# step s1_4: merge
echo [`date +"%F %T"`] start to run step 4, merge ...
/opt/gridengine/bin/linux-x64/qsub -wd /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/shell -S /bin/sh -sync y -q centos7 -l vf=60G -pe smp 3  /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/shell/s1_4.merge.sh
echo [`date +"%F %T"`] finished step 4, merge.


