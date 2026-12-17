# coding=UTF-8
import os
import sys
import pandas as pd

s, tbf, ipf, opf, is_rowname = sys.argv

ft, lt = open(tbf, "rt"), []
for line in ft:
    lt.append(line.strip())
ft.close()

data = pd.read_csv(ipf, sep='\t', header=0, index_col=0)
data = data.T
data.to_csv("temp.tmp", sep='\t')

sp = str(opf).replace(".tmp", "")
fi, fo = open("temp.tmp", "rt"), open(opf, "w+")
di = {}
is_hd = 1
hd, empty = '', ''
for line in fi:
    ls = line.strip().split("\t")
    if is_hd == 1:
        #fo.write('id')
        if int(is_rowname):
            hd = hd + 'id'
        for i in ls:
            hd = hd + '\t' + sp + '_Program' + i
            empty = empty + '\tNA'
        fo.write(hd.strip() + '\n')
        empty = empty + '\n'
        is_hd = 0
    else:
        di[ls[0]] = line
fi.close()

for i in lt:
    if int(is_rowname):
        if i in di.keys():
            fo.write(di[i])
        else:
            fo.write(i + empty)
    else:
        if i in di.keys():
            fo.write(di[i].replace(i + '\t', ''))
        else:
            fo.write(empty.strip() + '\n')
fo.close()

os.system('rm -rf temp.tmp')

