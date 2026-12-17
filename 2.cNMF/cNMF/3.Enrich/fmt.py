# coding=UTF-8
import math
import sys

s, ipf, opf = sys.argv

fi, fo = open(ipf, "rt"), open(opf, "w+")
fo.write("Gene\tprogram\n")
genes = []
for line in fi:
    ls = line.strip().split("\t")
    if len(genes) == 0:
        for i in range(len(ls)):
            genes.append(ls[i])
    else:
        score = []
        g2s_dict = {}
        for i in range(1, len(ls)):
            score.append(float(ls[i]))
        index = ls[0]
        for i, j in zip(genes, score):
#            if i.startswith("ENSG") or i.startswith("LINC"):
#                continue
#            else:
#                g2s_dict[i] = j
             g2s_dict[i] = j
        sorted_dict = sorted(g2s_dict.items(), key=lambda x: x[1], reverse=True)
        clock = 0
        for k, v in sorted_dict:
            if clock < 50:
                fo.write(k + "\tProgram" + index + "\t" + str(v) + "\n")
                clock = clock + 1
fo.close()
fi.close()
