perl /Bio/Bin/pipeline//System_Programs/qsub_sge_monitor/qsub-sge.pl -time 300 --interval 3 --convert no --ppn 1 --queue centos7 --maxjob 6 step1.sh
perl /Bio/Bin/pipeline//System_Programs/qsub_sge_monitor/qsub-sge.pl -time 300 --interval 3 --convert no --ppn 1 --queue centos7 --maxjob 6 step2.sh
perl /Bio/Bin/pipeline//System_Programs/qsub_sge_monitor/qsub-sge.pl -time 300 --interval 3 --convert no --ppn 1 --queue centos7 --maxjob 6 step3.sh
