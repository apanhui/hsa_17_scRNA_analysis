for i in "split_by_mean" "split_by_Q3"; do
	for j in "Post-R-vs-Post-NR" "Responder-vs-Non-Responder"; do
		R432 Plot.Heatmap.R /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_32/2.interaction/${i}/pipe/1.CellPhoneDB/2.differ/${j}/cellchat.Rds ${i}.CellPhoneDB.${j};
		R432 Plot.Network.R /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_32/2.interaction/${i}/pipe/1.CellPhoneDB/2.differ/${j}/cellchat.Rds ${i}.CellPhoneDB.${j};
		R432 Plot.Heatmap.R /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_32/2.interaction/${i}/pipe/2.CellChat/2.differ/${j}/cellchat.Rds ${i}.CellChat.${j};
		R432 Plot.Network.R /kfs2/Bio/Project/yfchen/GHI24110463/GHI24110463_sup_32/2.interaction/${i}/pipe/2.CellChat/2.differ/${j}/cellchat.Rds ${i}.CellChat.${j};
	done;
done
