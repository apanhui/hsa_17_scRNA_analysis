set -e
export HDF5_USE_FILE_LOCKING='FALSE'
rm -rf /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/2.scVelo/cache
/state/partition1/NASDATA1/software/hnlin/mambaforge/envs/SingleCell/bin/python /state/partition1/NASDATA1/pipeline/scVelo/v2.1/src/Run_scvelo.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/2.scVelo/scvelo_param.yaml /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/2.scVelo /state/partition1/NASDATA1/pipeline/scVelo/v2.1/src/lib
/Bio/bin/perl /state/partition1/NASDATA1/pipeline/scVelo/v2.1/src/add_annot.pl /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/2.scVelo /kfs/Database/pipRef/Homo_sapiens/Ensembl_release113/ref4singlecell/Ensembl/annot/ref.Annot.txt
for i in `find /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/2.scVelo -name "*svg"`;do j=${i/svg/png};/Bio/bin/convert -density 100 $i $j;done
for i in `find /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_21/1.sup14/CD4/Non-Responder-vs-Responder/var1k/2.scVelo -name "*pdf"`;do j=${i/pdf/png};/Bio/bin/convert -density 300 $i $j;done

