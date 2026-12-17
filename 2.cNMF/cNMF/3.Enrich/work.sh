py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR1/Aneuploid/Aneuploid.gene_spectra_tpm.k_13.dt_0_1.txt ANR1.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR2/Aneuploid/Aneuploid.gene_spectra_tpm.k_8.dt_0_1.txt ANR2.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR3/Aneuploid/Aneuploid.gene_spectra_tpm.k_9.dt_0_1.txt ANR3.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR4/Aneuploid/Aneuploid.gene_spectra_tpm.k_9.dt_0_1.txt ANR4.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR5/Aneuploid/Aneuploid.gene_spectra_tpm.k_12.dt_0_1.txt ANR5.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR6/Aneuploid/Aneuploid.gene_spectra_tpm.k_6.dt_0_1.txt ANR6.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR7/Aneuploid/Aneuploid.gene_spectra_tpm.k_7.dt_0_1.txt ANR7.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/AR1/Aneuploid/Aneuploid.gene_spectra_tpm.k_7.dt_0_1.txt AR1.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/AR2/Aneuploid/Aneuploid.gene_spectra_tpm.k_11.dt_0_1.txt AR2.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/AR3/Aneuploid/Aneuploid.gene_spectra_tpm.k_11.dt_0_1.txt AR3.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/AR4/Aneuploid/Aneuploid.gene_spectra_tpm.k_7.dt_0_1.txt AR4.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/BR1/Aneuploid/Aneuploid.gene_spectra_tpm.k_10.dt_0_1.txt BR1.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/BR2/Aneuploid/Aneuploid.gene_spectra_tpm.k_8.dt_0_1.txt BR2.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/BR3/Aneuploid/Aneuploid.gene_spectra_tpm.k_10.dt_0_1.txt BR3.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/BR4/Aneuploid/Aneuploid.gene_spectra_tpm.k_8.dt_0_1.txt BR4.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/BR5/Aneuploid/Aneuploid.gene_spectra_tpm.k_5.dt_0_1.txt BR5.top50.xls
py fmt.py /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/BR6/Aneuploid/Aneuploid.gene_spectra_tpm.k_5.dt_0_1.txt BR6.top50.xls

## 客户选好module后，按各module内所有program top50的基因并集来进行富集
mkdir -p enrich
for i in Module1 Module2 Module3 Module4 Module5; do py GetGene.py ${i}.list ${i}.sym.tmp; sort -u ${i}.sym.tmp | fish - /kfs/Database/pipRef/Homo_sapiens/Ensembl_release113/ref4singlecell/Ensembl/genes/name_list.xls -fc 3 | cut -f1 > enrich/${i}.glist; done
/Bio/bin/perl /Bio/Bin/pipeline/Small_pipe/v6.0/enrich/enrich.pl -i $PWD/enrich -ref /kfs/Database/pipRef/Homo_sapiens/Ensembl_release113/ref4singlecell/Ensembl/annot/ref -summary 1 -run_do 0 -run_reactome 0
