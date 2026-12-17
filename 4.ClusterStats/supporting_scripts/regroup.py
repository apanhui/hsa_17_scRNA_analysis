# coding=UTF-8
import platform
import sys

s, tbf, ipf, opf = sys.argv

ft, dt = open(tbf, "rt"), {}
for line in ft:
    ls = line.strip().split("\t")
    dt[ls[0]] = ls[1]
ft.close()

fi, fo = open(ipf, "rt"), open(opf, "w+")
fo.write("Cells\tGroup\n")

for line in fi:
    ls = line.strip().split("\t")
    if ls[5] in dt.keys():
        fo.write(ls[0] + "\t" + dt[ls[5]] + "\n")
fi.close()
fo.close()

