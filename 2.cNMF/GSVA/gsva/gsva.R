#! /public2/Bio/pipeline/Toolkit/miniconda/miniconda3/envs/R432/bin/Rscript
bin  <- dirname(normalizePath(sub('--file=', '', grep('--file=', commandArgs(), value = T))))

Rversion <- numeric_version(paste0(R.Version()[c("major","minor")], collapse = "."))
if ( Rversion >= 4.0 && Rversion < 4.2 ) {
		.libPaths("/home/xushuyang/R/x86_64-unknown-linux-gnu-library/4.0/")
}

getopt <- function(){
		library(optparse)
		option_list <- list(
				make_option(c("-i", "--infile"), type = "character",
						help = "required. Seurat object. not compatible with --expfile."),
				make_option(c("-e", "--expfile"), type = "character",
						help = "required. expression file. not compatible with --infile." ),

				make_option(c("-o", "--outdir"), type = "character",
						help = "required"),

				make_option(c("-d", "--msigdb"), type = "character", default = paste0(bin, "/database/msigdb_v7.5.1.xml"),
						help = 'optional, msigdb. default "%default". not compatible with --gmt'),
				make_option(c("-t", "--gmt"), type = "character",
						help = 'optional, self-made .gmt file. not compatible with --msigdb' ),
				make_option(c("-m", "--method"), type = "character", default = "gsva",
						help = 'optional, one of [ "gsva", "ssgsea", "zscore", "plage" ]. default "%default".' ),

				make_option(c("-u", "--use.group"), action = "store_true", default = FALSE,
						help = 'optional. calculate average exps by "--group.by" before running GSVA. work only with --infile.'),
				make_option(c("-g", "--group.by"), type = "character", default = "seurat_clusters",
						help = 'optional, default "%default". work only with --infile.'),

				make_option(c("-l", "--add_lib"), type = "character",
						help = 'optional')
		)
		opts.obj <- OptionParser(option_list = option_list)
		opts <- parse_args(opts.obj)

		if ( ( is.null(opts$infile) && is.null(opts$expfile) ) || is.null(opts$outdir) ) {
				print_help(opts.obj)
				q()
		}
		return(opts)
}

opts <- getopt()

##### load library #####
library("GSEABase")
library("GSVA")
library("Seurat")

source(paste0(bin, "/gsva_lib.R"), chdir = T)
if( !is.null(opts$add_lib) ) source(opts$add_lib, chdir = T)

##### _main_ ######

message("[Running] reading database ... " )
if ( is.null(opts$gmt) ) {
		gsc <- getBroadSets(uri = opts$msigdb )

		gsc.types <- sapply(gsc, function(elt) bcCategory(collectionType(elt)))
		msigdb.type <- c( "h", "c1", "c2", "c3", "c4", "c5", "c6", "c7", "c8" )
		names(msigdb.type) <- toupper(msigdb.type)

		save.name <- "gsva.msigdb.Rda"
} else {
		gsc <- getGmt(con = opts$gmt)

		gsc.types <- names(gsc)
		msigdb.type <- list(gsc.types)
		names(msigdb.type) <- gsub(".gmt", "", basename(opts$gmt))

		save.name <- paste("gsva", names(msigdb.type), "Rda", sep = ".")
}
gsc.geneid <- unique(unlist(geneIds(gsc)))

message("[Running] reading infile ... " )
if ( ! is.null(opts$infile) ) {
		obj <- Load(opts$infile)
		exp <- GetAssayData(obj)
		if ( opts$use.group ) {
				exp <- expm1(exp)
				exp <- cal.mean(exp, obj@meta.data[[opts$group.by]])
		}
		exp.name <- as.vector(FindFeaturesName(obj, rownames(exp)))
		if ( sum(exp.name %in% gsc.geneid) > sum(rownames(exp) %in% gsc.geneid) ) {
				rownames(exp) <- exp.name
		} else {
				exp.name <- rownames(exp)
		}
} else {		
		exp <- read.table(opts$expfile, header = TRUE, sep = "\t", check.name = FALSE, quote = '')
		exp <- do.call(rbind, by(seq(nrow(exp)), exp[[1]], function(i) Matrix::colMeans(exp[i,-1]))) ## to remove rownames duplicate
		exp.name <- rownames(exp)
}


message( "[Running] checking input's gene names ..." )
m1 <- CaseMatch(gsc.geneid, exp.name, F)
m2 <- CaseMatch(gsc.geneid, exp.name[!exp.name %in% m1], T)
if ( length(m2) > 0 ) {
	m2_rev <- `names<-`(names(m2), m2)
	rownames(exp)[exp.name %in% m2] <- as.vector(m2_rev[exp.name[exp.name %in% m2]])
}
message( "          total gene names : ", length(exp.name) )
message( "            in which match database : ", length(m1) )
message( "            in which match database only if ignoring case: ", length(m2) )
message( "            in which not match : ", length(exp.name) - length(m1) - length(m2) )
message( "                they are : [[" )
message( "                             ", paste(exp.name[!exp.name %in% c(m1,m2)], collapse = ", " ) )
message( "                           ]]" )


message( "[Running] running gsva ..." )
gsva.list <- list()
for ( i in names(msigdb.type) ) {
		gsva.list[[i]]  <- gsva(exp, gsc[gsc.types %in% msigdb.type[[i]]], parallel.sz = 4, method = opts$method)
}


message( "[Running] plot results ..." )
for ( i in names(gsva.list) ) {
		if ( ! is.null(opts$infile) ) {
				if ( opts$use.group ) {
						tmp <- gsva.list[[i]]
				} else {
						tmp <- cal.mean(gsva.list[[i]], obj@meta.data[[opts$group.by]])
				}
		}else {
			tmp <- gsva.list[[i]]
		}
		plot.gsva(tmp,  paste0( opts$outdir, "/", i, ".heatmap" ), show_name_thres = 100)
}


message( "[Running] output gsva matrix ..." )
for ( i in names(gsva.list) ) {
		write.gsva(gsva.list[[i]],  paste0( opts$outdir, "/", i, ".gsva.xls" ) )
}


message( "[Running] save gsva Rdata ... " )
save(gsva.list, file = paste0( opts$outdir, "/", save.name ) )


message( "[Finish] ALL DONE !" )


