#!/bin/bash
set -e
/Bio/Bin/pipeline/System_Programs/qsub_sge_monitor/qsub-sge.pl --queue centos7 --interval 2 --convert no --maxjob 4 --resource mf=100G --ppn 1 --reqsub /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/prepare/q1.Cellranger.sh >> /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/prepare/q1.Cellranger.sh.log 2>&1

/Bio/Bin/pipeline/System_Programs/qsub_sge_monitor/qsub-sge.pl --queue mem.q,centos7 --interval 60 --convert no --maxjob 10 --resource mf=64G --ppn 1 --reqsub /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/prepare/q2.asloom.sh >> /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/prepare/q2.asloom.sh.log 2>&1
