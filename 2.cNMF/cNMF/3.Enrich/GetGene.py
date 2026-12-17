# coding=UTF-8
import sys

s, tbf, opf = sys.argv

ft, fo = open(tbf, "rt"), open(opf, "w+")

for line in ft:
    sample, program = line.strip().split("_")[0], line.strip().split("_")[1]
    fi = open("%s.top50.xls" % sample, "rt")
    for ll in fi:
        ls = ll.strip().split("\t")
        if ls[1] == program:
            fo.write(ls[0] + "\n")
    fi.close()

ft.close()
fo.close()

