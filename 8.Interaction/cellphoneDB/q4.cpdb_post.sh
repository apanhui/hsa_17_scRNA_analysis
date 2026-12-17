rm -f /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_32/2.interaction/split_by_mean/pipe/1.CellPhoneDB/1.sample/*/Rplots.pdf
for i in /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_32/2.interaction/split_by_mean/pipe/1.CellPhoneDB/1.sample/*/*pdf; do convert -density 300 "$i" "${i/pdf/png}"; done
