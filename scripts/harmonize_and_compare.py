#!/usr/bin/env python3
import pandas as pd, sys
def load_raw(path):
    df = pd.read_csv(path, sep=r"\s+|,|\t", engine="python", comment="#",
                     names=["rsid","chrom","pos","genotype"], usecols=[0,1,2,3])
    valid = set(["AA","AC","AG","AT","CA","CC","CG","CT","GA","GC","GG","GT","TA","TC","TG","TT","--"])
    df = df[df["genotype"].isin(valid)].replace({"genotype":{"--": pd.NA}})
    return df.dropna()
a = load_raw(sys.argv[1])   # 23andMe
b = load_raw(sys.argv[2])   # Ancestry
m = a.merge(b, on="rsid", suffixes=("_23","_anc"))
m["match"] = (m["genotype_23"] == m["genotype_anc"])
print(f"Overlapping SNPs: {len(m):,}")
print(f"Concordance: {m['match'].mean()*100:.2f}%")
print(m.loc[~m["match"], ["rsid","chrom_23","pos_23","genotype_23","genotype_anc"]]
        .head(25).to_string(index=False))
