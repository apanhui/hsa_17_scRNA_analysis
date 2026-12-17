# coding=UTF-8
import sys

s, ipf, opf = sys.argv

fi, fo = open(ipf, "rt"), open(opf, "w+")

samples, clusters = [], []
for line in fi:
    ls = line.strip().split("\t")
    if (ls[0] != "Sample") and (ls[0] not in samples):
        samples.append(ls[0])
    if (ls[2] != "Cluster") and (ls[2] not in clusters):
        clusters.append(ls[2])
print(samples)
print(clusters)

di = {}
group_info = {}
fi.seek(0)
for line in fi:
    ls = line.strip().split("\t")
    if ls[0] != "Sample":
        di[ls[0] + "-" + ls[2]] = line
        group_info[ls[0]] = ls[1]
    else:
        fo.write(line)
fi.close()

for i in samples:
    for j in clusters:
        if (i + "-" + j) in di.keys():
            fo.write(di[i + "-" + j])
        else:
            fo.write(i + "\t" + group_info[i] + "\t" + j + "\t0\n")
fo.close()

