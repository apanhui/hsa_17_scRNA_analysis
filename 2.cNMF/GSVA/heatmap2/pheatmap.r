args <- commandArgs(trailingOnly = FALSE) 
Bin = dirname(sub("--file=", "",args[grep("--file=", args)]))
source(paste(Bin,"ggplot2.r",sep="/"))
#args 1=>file 2=>scale 3,4=>cluster 5=>colors 6,7=>cell w&h  8=>display_num
args = commandArgs(TRUE)
library(pheatmap)

## input from command line
#glistfile=args[1]
infile = args[1]  ## input file
outpath = args[2]
outpfx = args[3]
col_list = args[4]
incolors = args[5]  # "steelblue,white,red"  "green,black,red"
iscluster_col = args[6]  ## cluster_col or not
name_col = args[7]
filter_NA = args[8]
iscluster_row = args[9]
isscale = args[10]  #'row'  ## scale or not
incell_width = args[11]
incell_height = args[12]
infontsize = as.numeric(args[13])
inborder_color = args[14]
legend  = as.logical(args[15])

iscluster_col = ifelse(iscluster_col=="TRUE",TRUE,FALSE)

#isscale = 'row'  ## scale or not
isdisplay_num =  F #args[8]  ## display number in cell
#isdisplay_num =  T #args[8]  ## display number in cell
inborder_color  = ifelse(inborder_color=="NA",NA,inborder_color)
#inborder_color = NA  #args[9] ## border color
#outpath = './' #args[10]       ## output path
#infontsize = 10 #as.numeric(args[11])    ## fontsize
isshow_rowname = T #as.logical(args[12])   ## show rowname or not
isshow_colname = T #as.logical(args[13])   ## show rowname or not

#glist = read.table(glistfile,header=T,row.names=1,sep="\t",check.names = F,quote = "",comment.char = "")
## read data
data = read.table(infile,header=T,row.names=1,sep="\t",check.names = F,quote = "",comment.char = "")

if(name_col == "none"){
}else{
	show_name = data[,as.numeric(name_col)-1]
	data = data[show_name!="--",]
	rownames(data) = paste(rownames(data),show_name[show_name!="--"])
	if(nrow(data) == 0) q()
}
if(col_list != "NA"){
	col_list = as.numeric(unlist(strsplit(col_list,",")))
	col_list2 = col_list[col_list > 1] - 1
	data = data[,col_list2]
}
if(filter_NA == "yes"){
	na_num = apply(data,1,function(x){length(x[is.na(x)])})
	data = data[na_num == 0,,drop=F]
}
#head(data)

getcol = grep("_fpkm|_rpkm|_tpm|_rpm|_CPM|_TPM",colnames(data))
if(length(getcol) > 0){ ## draw fpkm,rpkm,tpm,CPM,TPM
	data=data[,getcol]
	colnames(data) = gsub("_fpkm|_rpkm|_tpm|_rpm|_CPM|_TPM","", colnames(data))
}
sds = apply(data,1,sd)
isscale
if(isscale=="row") data = data[sds!=0,]
if(length(data[is.na(data)]) > 0){
	iscluster_row = FALSE
}
#head(data)

if(ncol(data) < 3){
	isscale = 'none'
	data[data==0] = 0.001
	data = log10(data)
}

#str(data)
#if(nrow(data) > 60){
#	isshow_rowname =  F
#}

## scale data 
data = MyScale(data,scale=isscale)


## GSEA colors
breaks = NA
if(incolors == "GSEA"){
	color_num = 32
	max = max(abs(min(data)),max(data))
	color1 = colorRampPalette(c("blue","white"))(color_num/2)
	color2 = colorRampPalette(c("pink","red"))(color_num/2)
	mycolors = c(color1,"red",color2)
	breaks = c(seq(-max,-0.001,length.out=length(color1)),-0.00001,seq(0.001,max,length.out=length(color2)))
}else{
	color=(unlist(strsplit(incolors,',')))
	mycolors=colorRampPalette(color)(100)
}

#breaks
#mycolors
#data = data.frame(data)
#data
#str(data)
## check nrow and ncol of data, 1 can't scale and cluster
if(nrow(data)==1){
	if(isscale == 'column'){
	    cat("=>Attention: Can't scale by column with only one column!! So will not scale the data!!\n")
	    isscale = 'none'
	}
	iscluster_row = 'FALSE'
}

if(ncol(data)==1){
	if(isscale == 'row'){
	    cat("=>Attention: Can't scale by row with only one row!! So will not scale the data!!\n")
	    isscale = 'none'
	}
	iscluster_col = 'FALSE' ##Don't cluster col when only one column
}


##too many rows, can't defined cell width and height
if(nrow(data)>1900){
	incell_width='NA'
	incell_height='NA'
}

if(nrow(data) > 10000){
	cat("[pheatmap warnings] genes more than 10000, use the first 10000 only\n")
	data = data[1:10000,]
}
## get maxchar of rowname, if maxchar too big, the fig will be small
maxchar= max(nchar(rownames(data),allowNA = TRUE),na.rm=TRUE)

if(maxchar>40) ##if(max(nchar(rownames(data))>40))
{
	if(incell_width == 'NA'){
		incell_width = 25
	}
}

if(incell_width == 'NA'){
	incell_width = as.logical(incell_width)
}
if(incell_height == 'NA'){
	incell_height = as.logical(incell_height)
}


setwd(outpath)
outfile=paste(outpfx,".pdf",sep="")

pheatmap(data,
	scale="none",  #normalization
	cluster_rows = as.logical(iscluster_row),cluster_cols = as.logical(iscluster_col),#cluster
	#color = mycolors, #color
	breaks = breaks,
	cellwidth = as.numeric(incell_width),cellheight = as.numeric(incell_height),#cell width and height
	display_numbers = isdisplay_num, #display number in the cells
	border=as.character(inborder_color),#cell border
	fontsize = infontsize,
	show_rownames = isshow_rowname,
	show_colnames = isshow_colname,
	legend = legend,
	filename = outfile#save file
)
#outfile=paste(args[10],"pheatmap.png",sep="/")
#outfile="pheatmap.png"
outfile=paste(outpfx,".png",sep="")
aa=pheatmap(data,scale="none",  #normalization
	cluster_rows = as.logical(iscluster_row),cluster_cols = as.logical(iscluster_col),#cluster
	color = mycolors, #color
	breaks = breaks,
	cellwidth = as.numeric(incell_width),cellheight = as.numeric(incell_height),#cell width and height
	display_numbers = isdisplay_num, #display number in the cells
	border=as.character(inborder_color),#cell border
	fontsize = infontsize,
	show_rownames = isshow_rowname,
	show_colnames = isshow_colname,
	legend = legend,
	filename = outfile#save file
)
files = dir()
#files
if("Rplots.pdf" %in% files) a=file.remove("Rplots.pdf")
q()
if(iscluster_row == "TRUE" || iscluster_col == "TRUE"){
	outfile="pheatmap_reorder.xls"
	order_row = 1:nrow(data)
	order_col = 1:ncol(data)
	if(iscluster_row == "TRUE"){
		order_row = aa$tree_row$order
	}
	if(iscluster_col == "TRUE"){
		order_col = aa$tree_col$order
	}
	
	datat = data.frame(data[order_row,order_col])
	datat = data.frame(rownames(datat),datat,check.names =F)
	colnames(datat)[1] = "id"
	write.table(datat,file=outfile,row.names=FALSE,quote = FALSE,sep='\t')
}

1
## cutree
