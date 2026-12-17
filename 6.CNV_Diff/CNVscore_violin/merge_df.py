# coding=UTF-8
from sys import argv
import pandas as pd

script, df_cor, df_edge, outputf, _how_, _on_ = argv

df1 = pd.read_csv(argv[1], sep='\t', header=0)
df2 = pd.read_csv(argv[2], sep='\t', header=0)

if len(str(_on_).split(",")) == 1:
    dfo = pd.merge(df1, df2, how=str(_how_), on=str(_on_))
else:
    keys = str(_on_).split(",")
    dfo = pd.merge(df1, df2, how=str(_how_), on=keys)

# noinspection PyTypeChecker
dfo.to_csv(argv[3], sep='\t', index=False, encoding="utf-8", na_rep = 'NA')

