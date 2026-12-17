CaseMatch <- function (search, match, ignore.case = TRUE) {
		if ( ignore.case ) {
				search.match <- sapply(X = search, FUN = function(s) { return(grep(pattern = paste0("^", s, "$"), x = match, ignore.case = ignore.case, perl = TRUE, value = TRUE)) }  )
		} else {
				search.match <- search[search %in% match]
		}

		return(unlist(x = search.match))
}

write.gsva <- function(data, name) {
		write.table(cbind(GeneSet = rownames(data), data), file = name, sep = "\t", quote = F, col.names = T, row.names = F )
}

plot.gsva <-function(gsva, outpref = NULL, show_name_thres = NULL, show_rownames = TRUE, scale = 'row', ...) {
		if ( max(nchar(rownames(gsva))) > 42 ) {
				format_name <- gsub("_", " ", rownames(gsva))
				format_name <- stringr::str_wrap(format_name, width = 40, exdent = 0)
				format_name <- gsub(" ", "_", format_name)

				h <- 0.12 * nrow(gsva)
		}else{
				format_name <- NULL
				h <- 0.1 * nrow(gsva) 
		}

		w <- ncol(gsva) * 0.3 + 0.1
		if ( h < 7 ) h <- 7 else if (h > 100) h <- 100
		if ( w < 7 ) w <- 7 else if (w > 100) w <- 100

		if ( ! is.null(show_name_thres) ) {
			if ( nrow(gsva) > show_name_thres ) {
				show_rownames <- FALSE
			}
		}
		p <- pheatmap::pheatmap(gsva, scale = scale, border_color = "grey90",
						show_rownames = show_rownames,
						labels_row = format_name, lineheight = 0.8,
						file = paste0(outpref, ".pdf"), fontsize_row = 4, 
						height = h, width = w, ...)

		write.gsva(gsva[p$tree_row$order, p$tree_col$order], paste0(outpref, ".xls") )
}
