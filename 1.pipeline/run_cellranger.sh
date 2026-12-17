cat sample_list.txt | while read i; do
	echo "export SGE_CLUSTER_NAME=SGE; cd pipe_out/1.CellRanger/Samples; rm -f pipe_out/1.CellRanger/Samples/BR1/_lock; cellranger/TRANSCRIPTOMICS/cellranger-8.0.0/cellranger count --id ${i} --transcriptome /Database/pipRef/Homo_sapiens/Ensembl_release113/ref4singlecell/Ensembl --disable-ui --fastqs upload/${i} --create-bam=true --sample ${i} --expect-cells 3000 --chemistry fiveprime --include-introns true --localcores 4 --localmem 100";
done
