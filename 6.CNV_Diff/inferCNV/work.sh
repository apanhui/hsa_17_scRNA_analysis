awk2 '$7=="Fibroblasts-V2"{print$1,"Fibroblasts"}' Version2/cluster/UMAP.data.xls | sed '1i Cells\tCluster' > cell_cluster
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript GetExp.R

rm -rf cell_cluster
awk2 '$7=="Epithelials-V2"{print$1,"Epithelials"}' Version2/cluster/UMAP.data.xls | sed '1i Cells\tCluster' > cell_cluster
sed 1d Markers.exp.xls | sort -nrk2,2 | head -864 | awk2 '{print$1,"Ref"}' >> cell_cluster
/state/partition1/NASDATA1/software/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript Seurat.R
/public2/Bio/pipeline/Toolkit_ycli/miniforge3/conda/envs/seurat5/bin/Rscript /public2/Bio/pipeline/Toolkit_ycli/Eula/dev2/R/bin/seurat/seurat5to4.R obj.Rda v4.Rda
/public2/Bio/pipeline/Toolkit/miniconda/miniconda3/envs/R413/bin/Rscript /public2/Bio/pipeline/subsample/v3.0/lib/subsample_objV2.R conf.yaml v4.Rda subsample.Rda cell_map.xls
## 如果用subsample后的结果跑，会导致某些样本因为ref的细胞太少，跑不出来，最后还是改用原本的细胞来跑，即v4.Rda
## 按组来跑，即分成三份来跑
perl /Bio/Bin/pipeline/InferCNV/latest/CNV.pl CNV_parameter.yml pipe
