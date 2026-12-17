
.Inputs <- function() {
### Deal arguements
args <- commandArgs(T)

file    <- args[1]
outdir  <- args[2]
add_lib <- args[3]
if ( is.null( file ) | is.na( file ) ){
		warning( "\n  Usage : Seurat.R <parameter.yaml> (<outdir>)\n" )
		quit()
}


### Loading Library
handlers <- list("bool#no" = function(x){if ( x %in% c("false", "FALSE") ) FALSE else x}, "bool#yes" = function(x){if ( x %in% c("true", "TRUE") ) TRUE else x})
parameter <- yaml::yaml.load_file( file, handlers = handlers)

library(Seurat)
library(dplyr)
library(ggplot2)
library(patchwork)
library(harmony)

library(future)
options(future.globals.maxSize = 100 * 1024 * 1024^2)
plan("multicore", workers = 4)
#plan("sequential")

#source("/home/xushuyang/Pipeline/R/SCellWare/R/Seurat_lib.R", chdir = T)
if ( ! is.na(add_lib) ) source(add_lib, chdir = T)


### Let's shake it
if ( ! is.na(outdir) ) setwd(outdir)
}

.Initial <- function() {
### Creat Seurat Object
message( "==>Reading 10x data<==" )
obj <- MakeSeuratObj(parameter)

if ( ! is.null(parameter$is.decontX) && parameter$is.decontX ) {
	obj <- DoDecontX(obj)
}

obj <- OverrideFeatures(obj, parameter)

### Add some check flag
message( "==>Adding MetaData<==" )
obj <- StatFeatures(obj, parameter$marker$mito_list, col.name = "percent.mito", stat_pct = T, add_to_pdata = T)
obj <- StatFeatures(obj, parameter$marker$plastid_list, col.name = "percent.plastid", stat_pct = T, add_to_pdata = T)
obj <- StatFeatures(obj, parameter$marker$rrna_list, col.name = "percent.rrna", stat_pct = T, add_to_pdata = T)
obj <- StatFeatures(obj, parameter$marker$hgb_list, col.name = "percent.hgb", stat_pct = T, add_to_pdata = T)
obj <- StatFeatures(obj, parameter$marker$expected, col.name = "expected.marker")
obj <- StatFeatures(obj, parameter$marker$excluded, col.name = "exclude.marker")
obj@misc[["more.marker"]] <- FindFeaturesID(obj, parameter$marker$more, unlist = T)
WriteTable(tibble::rownames_to_column(obj@meta.data, var = "Cells"), file = "metadata.xls")
} ## .Initial

.StatBasicInfo <- function() {
### Data Stat - before filter
message( "==>Stat before BasicInfo<==" )
if ( is.null(parameter$filter$filter.cells) ) {
		PlotBasicStat(obj, "BasicInfo", nRow = 1)
		if ( ! is.null(parameter$Groups) ) {
				PlotBasicStat(obj, "BasicInfo.groups", group.by = "Groups", nRow = 1)
		}
} else {
		obj[["DF"]] <- "Singlet"
		filter.cells <- readLines(parameter$filter$filter.cells)
		obj@meta.data[filter.cells, "DF"] <- "Doublet"
		PlotBasicStat(obj, "BasicInfo", group.point.by = "DF", group.point.color = c("Singlet" = "black", "Doublet" = "red"), nRow = 1)
		if ( ! is.null(parameter$Groups) ) {
				PlotBasicStat(obj, "BasicInfo.groups", group.by = "Groups", group.point.by = "DF", group.point.color = c("Singlet" = "black", "Doublet" = "red"), nRow = 1)
		}
}


### Filter
message( "==>Filter<==" )
obj <- FilterGenes(obj, parameter)
obj <- FilterCells(obj, parameter, do.stat = FALSE)
StatFilterCells(obj, group.by = "orig.ident", outfile = "Filter.stat.xls")
if ( ! is.null(parameter$Groups) ) {
		StatFilterCells(obj, group.by = "Groups", outfile = "Filter.stat.groups.xls")
}

### Data Stat - after filter
message( "==>Stat after BasicInfo<==" )
PlotBasicStat(obj, "AfterFilter.BasicInfo", nRow = 1)
if ( ! is.null(parameter$Groups) ) {
		PlotBasicStat(obj, "AfterFilter.BasicInfo.groups", group.by = "Groups", nRow = 1)
}
} ## .StatBasicInfo


.Normalization <- function() {
### sketch if large cells
if ( ! is.null(parameter$Sketching$is_larger) && ncol(obj) > parameter$Sketching$is_larger ) {
	if ( is.null(parameter$Sketching$select_num) ) {
		parameter$Sketching$select_num <- parameter$Sketching$is_larger
	}
	if ( ncol(obj) > parameter$Sketching$select_num ) {
		obj@misc$sketching <- as.integer(parameter$Sketching$select_num)
	}
}
is.sketch <- ! is.null(obj@misc$sketching)

is.norm <- TRUE
if ( is.sketch ) {
	message( "==>Sketching<==" )
	## this DoNormalization is for RNA
	obj <- DoNormalization(obj, parameter, is.scale = FALSE, vars.regress = 'none',
		vfeature.must = obj@misc[['expected.marker']],
		vfeature.remove = obj@misc[['exclude.marker']])
	obj <- SketchData(obj, ncells = obj@misc$sketching, assay = 'RNA', over.write = T, layer = NULL)
	is.norm <- FALSE
}


### Normalization Data
message( "==>Normalization Data<==" )
obj <- DoNormalization(obj, parameter, is.norm = is.norm,
		scale.only.var.genes = TRUE,
		vfeature.must = obj@misc[['expected.marker']],
		vfeature.remove = obj@misc[['exclude.marker']])
} ## .Normalization

.DimReduc <- function() {
if ( ! is.null(obj@misc$sketching) ) {
	DefaultAssay(obj) <- 'sketch'
}

### Reduce dimension
message( "==>Reduce dimension<==" )
obj <- DoDimReduc(obj)

if ( ! is.null(parameter$integration$method) ) {
	if ( length(table(obj[["orig.ident"]])) > 1 ) {
		assay <- DefaultAssay(obj)

		### Integration
		message( "==> Do Integration <==" )
		integ.method <- parameter$integration$method
		obj <- DoIntegrateLayers(obj, reduction = 'pca', method = integ.method, split.by = "orig.ident")
		reduction <- paste0(integ.method, '_', assay)
		obj[[integ.method]] <- obj[[reduction]]
		obj <- DoDimReduc(obj, reduction = reduction, reduction.surfix = reduction)
		obj@misc$reduction.use <- reduction
	}
}

if ( ! is.null(obj@misc$sketching) ) { # is.sketch
	message( "==>Sketch to Full<==" )
	obj <- Sketch2Full(obj, dims = NULL, sketched.reduction = 'pca', sketched.umap = 'umap',
		to.reduction = 'pca_RNA', to.umap = 'umap_RNA', to.tsne = 'tsne_RNA',cluster_name = NULL)
	obj[['pca']] <- obj[['pca_RNA']]
	obj[['umap']] <- obj[['umap_RNA']]
	obj[['tsne']] <- obj[['tsne_RNA']]
}

} ## .DimReduc

.Cluster <- function() {
if ( ! is.null(obj@misc$sketching) ) {
	DefaultAssay(obj) <- 'sketch'
	if ( 'pca_sketch' %in% Reductions(obj) ) obj[['pca']] <- obj[['pca_sketch']]
}

### Find clusters
message( "==>Find clusters<==" )
obj <- DoFindClusters(obj, reduction = "pca", resolution = parameter$cluster_resolution)

if (! is.null(obj@misc$reduction.use) && obj@misc$reduction.use != 'pca') {
	assay <- DefaultAssay(obj)
	reduction <- obj@misc$reduction.use
	## check before integration visualization
	obj[["beforeInteg.cluster"]] <- Idents(object = obj)
	PlotCluster(obj, reduction = paste0('umap_', assay), outpref = "UMAP_before" )
	PlotCluster(obj, reduction = paste0('tsne_', assay), outpref = "tSNE_before" )
	if ( ! is.null(parameter$Groups) ) {
		PlotCluster(obj, reduction = paste0('umap_', assay), outpref = "UMAP_before.groups", split.by = "Groups", p1.group.by = "Groups" )
		PlotCluster(obj, reduction = paste0('tsne_', assay), outpref = "tSNE_before.groups", split.by = "Groups", p1.group.by = "Groups" )
	}
	obj <- DoFindClusters(obj, reduction = reduction, resolution = parameter$cluster_resolution)
}

if ( ! is.null(obj@misc$sketching) ) { # is.sketch
	message( "==>Sketch to Full<==" )
	obj <- Sketch2Full(obj, to.reduction = 'pca_RNA', sketched.umap = NULL, to.tsne = NULL)
	obj[['pca']] <- obj[['pca_RNA']]
}
} ## .Cluster


.Outputs <- function() {
## Draw t-SNE plot
message( "==>Draw t-SNE plot<==" )
PlotCluster(obj, reduction = 'umap', outpref = "UMAP" )
PlotCluster(obj, reduction = 'tsne', outpref = "tSNE" )
if ( ! is.null(parameter$Groups) ) {
		PlotCluster(obj, reduction = 'umap', outpref = "UMAP.groups", split.by = "Groups", p1.group.by = "Groups" )
		PlotCluster(obj, reduction = 'tsne', outpref = "tSNE.groups", split.by = "Groups", p1.group.by = "Groups" )
}

### Save data object 
message( "==>Output obj.Rda<==" )
DefaultAssay(obj) <- "RNA"
save(obj, file = "obj.Rda")
writeLines(as.character(Version(obj)), '__seurat_version__')

### stat table 
message( "==>Stat table<==" )
StatCluster(obj)
if ( ! is.null(parameter$Groups) ) {
		StatCluster(obj, "Groups")
		PlotClusterTest2(obj)
}
CalAvgExp(obj)
CalAvgExp(obj, group.by = "orig.ident", outfile = "AllGene.avg_exp.Samples.xls")
CalPctExp(obj, outfile = "AllGene.avg_pct.xls")
CalPctExp(obj, group.by = "orig.ident", outfile = "AllGene.avg_pct.Samples.xls")
ListCellCluster(obj)
PlotPresetMarker(obj)
} ## .Outputs


.DeGene <- function() {
### Find maker genes
message( "==>Find maker genes<==" )
obj.markers <- DoFindAllMarkers(obj, parameter)

message( "==>Output markers.Rda<==" )
save( obj.markers, file = "markers.Rda" )
#obj.markers$gene <- ChangeOUTName(obj.markers$gene, object@misc$fdata)

## stat marker
message( "==>stat marker<==" )
StatMarker(obj.markers, color = obj@misc$color.cluster)
ListMarker(obj, obj.markers)

### Top marker
message( "==>display top markers<==" )
top <- FindTopMarker(obj.markers, top_num = parameter$heatmap$top, object = obj)
PlotAboutFeatures(obj, features = unique(top$gene), outpref = "Top")

dir.create("DensityPlot/", showWarnings = F, recursive = T)
unlink("DensityPlot/*", recursive = T)
PlotDensityPlot(obj, unique(top$gene), reduction = 'umap', outpref = "DensityPlot/")

dir.create("ExpPlot/", showWarnings = F, recursive = T)
unlink("ExpPlot/*", recursive = T)
PlotFeaturePlot(obj, unique(top$gene), reduction = 'umap', outpref = "ExpPlot/ExpPlot", is.combine = FALSE)

dir.create("ViolinPlot/", showWarnings = F, recursive = T)
unlink("ViolinPlot/*", recursive = T)
PlotVlnPlot(obj, unique(top$gene), outpref = "ViolinPlot/ViolinPlot")
} ## .DeGene


if ( sys.nframe() == 0 ) {
	for ( f in c(.Inputs, .Initial, .StatBasicInfo,
		.Normalization, .DimReduc, .Cluster, .Outputs, .DeGene) ) {
		eval(body(f), envir = .GlobalEnv)
	}

### Hasta la vista, baby
message( "==>All Done!<==" )
}

