set -e
/opt/gridengine/bin/linux-x64/qsub -q all.q,avx.q,centos7 -l mf=10G -cwd -S /bin/bash -V -sync yes /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_19/4.inferCNV/pipe/shell/GHI24110463_sup_19_Step0.sh
/opt/gridengine/bin/linux-x64/qsub -q all.q,avx.q,centos7 -l mf=10G -cwd -S /bin/bash -V -sync yes /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_19/4.inferCNV/pipe/shell/GHI24110463_sup_19_Step1.sh
/opt/gridengine/bin/linux-x64/qsub -q all.q,avx.q,centos7 -l mf=10G -cwd -S /bin/bash -V -sync yes /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_19/4.inferCNV/pipe/shell/GHI24110463_sup_19_Step2.sh
/opt/gridengine/bin/linux-x64/qsub -q all.q,avx.q,centos7 -l mf=10G -cwd -S /bin/bash -V -sync yes /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_19/4.inferCNV/pipe/shell/GHI24110463_sup_19_Step3.sh
/opt/gridengine/bin/linux-x64/qsub -q all.q,avx.q,centos7 -l mf=10G -cwd -S /bin/bash -V -sync yes /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_19/4.inferCNV/pipe/shell/GHI24110463_sup_19_Step4.sh
/opt/gridengine/bin/linux-x64/qsub -q all.q,avx.q,centos7 -l mf=10G -cwd -S /bin/bash -V -sync yes /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_19/4.inferCNV/pipe/shell/GHI24110463_sup_19_Step5.sh
/opt/gridengine/bin/linux-x64/qsub -q all.q,avx.q,centos7 -l mf=10G -cwd -S /bin/bash -V -sync yes /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_19/4.inferCNV/pipe/shell/GHI24110463_sup_19_Step6.sh
/opt/gridengine/bin/linux-x64/qsub -q all.q,avx.q,centos7 -l mf=10G -cwd -S /bin/bash -V -sync yes /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_19/4.inferCNV/pipe/shell/GHI24110463_sup_19_Step7.sh
/opt/gridengine/bin/linux-x64/qsub -q all.q,avx.q,centos7 -l mf=10G -cwd -S /bin/bash -V -sync yes /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_19/4.inferCNV/pipe/shell/GHI24110463_sup_19_Step8.sh
