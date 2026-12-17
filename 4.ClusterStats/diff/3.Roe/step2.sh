task=CAFs

## Post-NR-vs-Post-R
cd Post-NR-vs-Post-R
/home/sunyong/Python-3.5.2/bin/python /kfs/Bio/Project/202312/GHI23050002-3/GHI23050002-3_sup_4/clean.py Cluster.stat.Groups.xls plot.xls
sed -i 's?-V2??g' plot.xls; rm -rf *.pdf
Rscript /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Post-NR-vs-Post-R/5.Roe/CD4/statsRoe.r plot.xls ${task}
cva; cd -
## Non-Responder-vs-Responder
cd Non-Responder-vs-Responder
/home/sunyong/Python-3.5.2/bin/python /kfs/Bio/Project/202312/GHI23050002-3/GHI23050002-3_sup_4/clean.py Cluster.stat.Groups.xls plot.xls
sed -i 's?-V2??g' plot.xls; rm -rf *.pdf
Rscript /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_12/Post-NR-vs-Post-R/5.Roe/CD4/statsRoe.r plot.xls ${task}
cva; cd -
