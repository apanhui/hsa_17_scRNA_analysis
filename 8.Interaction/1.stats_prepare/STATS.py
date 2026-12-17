# coding=UTF-8
import sys
import numpy as np

s, ipf, opf = sys.argv

fi, fo = open(ipf, "rt"), open(opf, "w+")
clusters, groups, scores = [], [], []

for line in fi:
    ls = line.strip().split("\t")
    if ls[0] != "cluster":
        if not ls[0] in clusters:
            clusters.append(ls[0])
        if not ls[2] in groups:
            groups.append(ls[2])
print(len(clusters))
print(groups)

fo.write("cluster\tgroup\tQ1\tQ2\tQ3\tMean\n")
for i in clusters:
    for j in groups:
        fi.seek(0)
        scores = []
        for line in fi:
            ls = line.strip().split("\t")
            if ls[0] == i and ls[2] == j:
                scores.append(float(ls[3]))
        if len(scores) > 0:
            fo.write(i + "\t" + j + "\t" +
                     str(np.percentile(scores, 25)) + "\t" +
                     str(np.percentile(scores, 50)) + "\t" +
                     str(np.percentile(scores, 75)) + "\t" +
                     str(np.mean(scores)) + "\n")
        else:
            fo.write(i + "\t" + j + "\t-\t-\t-\t-\n")
fi.close()
fo.close()

