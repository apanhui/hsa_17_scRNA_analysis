# coding=UTF-8
from sys import argv

s, ipf, opf = argv

fi, fo = open(ipf, "rt"), open(opf, "w+")
for line in fi:
    ls = line.strip().split("\t")
    if ls[0] != "Total":
        newline = ""
        for i in ls:
            if "(" in i:
                newline = newline + i.split("(")[0].strip() + "\t"
            else:
                newline = newline + i + "\t"
        fo.write(newline.strip()+"\n")

fi.close()
fo.close()

