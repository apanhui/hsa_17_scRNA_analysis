# coding=UTF-8
import sys
import numpy as np

s, ipf, opf = sys.argv

fi, fo = open(ipf, 'rt'), open(opf, 'w+')
for line in fi:
    ls = line.strip().split("\t")
    if ls[0] == "id" or ls[0] == "GeneSet":
        continue
    else:
        score = []
        for i in range(1, len(ls)):
            score.append(float(ls[i]))
    fo.write(ls[0] + "\t")
    arr = np.array(score)
    ord = np.argsort(arr)
    fo.write(str(ord).replace(" ", "-") + "\n")
fi.close()
fo.close()

