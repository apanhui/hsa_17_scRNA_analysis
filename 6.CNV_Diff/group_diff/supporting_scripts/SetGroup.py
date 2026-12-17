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
for line in fi:
    ls = line.strip().split("\t")
    if ls[0] == "Sample":
        fo.write(line.strip() + "\tGroup\n")
    elif ls[0] in dt.keys():
        fo.write(line.strip() + "\t" + dt[ls[0]] + "\n")
fi.close()
fo.close()

