#!/bin/bash
set -e
/state/partition1/NASDATA1/pipeline/System_Programs/qsub_sge_monitor/qsub-sge.pl --queue centos7 --interval 2 --convert no --maxjob 1 --resource mf=60G --ppn 4 --reqsub  /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_38/2.scDiffer/CD4T_V2/pipe/shell/Step1/q1.Seurat.sh >> /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_38/2.scDiffer/CD4T_V2/pipe/shell/Step1/q1.Seurat.sh.log 2>&1

sh /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_38/2.scDiffer/CD4T_V2/pipe/shell/Step1/q2.post.sh > /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_38/2.scDiffer/CD4T_V2/pipe/shell/Step1/q2.post.sh.log 2>&1

