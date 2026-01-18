---
layout: default
title: "Usage"
tags: [usage, qc, pca, annotation]
---

# Usage

## Decrypt your inputs (local)
```bash
sops -d data/23andme.txt.enc > data/23andme.txt
sops -d data/ancestry.tsv.enc > data/ancestry.tsv
```

## Convert
```bash
plink --23file data/23andme.txt --make-bed --out out/23andme
bash scripts/tsv_to_vcf.sh data/ancestry.tsv ref/GRCh37.fa ref/chrom_map.GRCh37.tsv YOU out/ancestry.vcf.gz
```

## QC
```bash
bash scripts/qc_panel.sh out/23andme
```

## PCA
```bash
bash scripts/pca_1000g.sh out/23andme
```

## Annotation
```bash
vep -i out/ancestry.vcf.gz -o out/ancestry.vep.vcf --cache --assembly GRCh37 --vcf
```

## Trait join
```bash
python scripts/traits_join.py out/ancestry.vep.vcf resources/traits_catalog.tsv > out/traits.tsv
```

## PRS (optional)
```bash
nextflow run workflows/pgs.nf --input out/ancestry.vcf.gz --pgs_id PGS000XXX --build GRCh37 --outdir out/pgs
```

## Notebooks
```bash
bash scripts/notebooks_local.sh
```
