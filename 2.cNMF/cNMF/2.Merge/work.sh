ls /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/*/Aneuploid/Aneuploid.gene_spectra_tpm.*.txt | while read i; do head -1 ${i} | sed 's/\t/\n/g' | sed 1d ; done | sort -u > all.glist

py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR1/Aneuploid/Aneuploid.gene_spectra_tpm.k_13.dt_0_1.txt ANR1.tmp 1
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR2/Aneuploid/Aneuploid.gene_spectra_tpm.k_8.dt_0_1.txt ANR2.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR3/Aneuploid/Aneuploid.gene_spectra_tpm.k_9.dt_0_1.txt ANR3.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR4/Aneuploid/Aneuploid.gene_spectra_tpm.k_9.dt_0_1.txt ANR4.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR5/Aneuploid/Aneuploid.gene_spectra_tpm.k_12.dt_0_1.txt ANR5.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR6/Aneuploid/Aneuploid.gene_spectra_tpm.k_6.dt_0_1.txt ANR6.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/ANR7/Aneuploid/Aneuploid.gene_spectra_tpm.k_7.dt_0_1.txt ANR7.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/AR1/Aneuploid/Aneuploid.gene_spectra_tpm.k_7.dt_0_1.txt AR1.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/AR2/Aneuploid/Aneuploid.gene_spectra_tpm.k_11.dt_0_1.txt AR2.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/AR3/Aneuploid/Aneuploid.gene_spectra_tpm.k_11.dt_0_1.txt AR3.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/AR4/Aneuploid/Aneuploid.gene_spectra_tpm.k_7.dt_0_1.txt AR4.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/BR1/Aneuploid/Aneuploid.gene_spectra_tpm.k_10.dt_0_1.txt BR1.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/BR2/Aneuploid/Aneuploid.gene_spectra_tpm.k_8.dt_0_1.txt BR2.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/BR3/Aneuploid/Aneuploid.gene_spectra_tpm.k_10.dt_0_1.txt BR3.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/BR4/Aneuploid/Aneuploid.gene_spectra_tpm.k_8.dt_0_1.txt BR4.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/BR5/Aneuploid/Aneuploid.gene_spectra_tpm.k_5.dt_0_1.txt BR5.tmp 0
py reform.py all.glist /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_5/1.Split/BR6/Aneuploid/Aneuploid.gene_spectra_tpm.k_5.dt_0_1.txt BR6.tmp 0

paste ANR1.tmp ANR2.tmp ANR3.tmp ANR4.tmp ANR5.tmp ANR6.tmp ANR7.tmp AR1.tmp AR2.tmp AR3.tmp AR4.tmp BR1.tmp BR2.tmp BR3.tmp BR4.tmp BR5.tmp BR6.tmp > allSamples.xls
grep -v "NA" allSamples.xls > allSamples.filtered.xls

/Bio/Bin/pipeline//System_Programs/Rscript /Bio/Bin/pipeline/Small_pipe/v6.4/R_plot/src/cor.r $PWD/allSamples.filtered.xls NA $PWD/allPearson.xls col pearson Var1 Var2 0 1 corr
/Bio/Bin/pipeline//System_Programs/Rscript.3.6.0 /Bio/Bin/pipeline/Small_pipe/v6.4/R_plot/src/ggplot2_pheatmap.r $PWD/allPearson.xls $PWD/allPearson "#FFFFFF,#C4DEEC,#2166AC" "Sample-Program Correlation"
