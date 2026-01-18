---
layout: default
title: "Pipelines"
tags: [pipelines, scripts]
---

# Pipelines

- `scripts/tsv_to_vcf.sh` — Convert vendor TSV into VCF (GRCh37).
- `scripts/harmonize_and_compare.py` — Compare 23andMe vs Ancestry rsID genotypes.
- `scripts/qc_panel.sh` — QC: missingness, HWE, sex check, heterozygosity, relatedness.
- `scripts/pca_1000g.sh` — Merge with 1000G and run PCA.
- `scripts/run_admixture.sh` — LD prune + ADMIXTURE K=3..7 with CV.
- `scripts/traits_join.py` — Join VEP-annotated VCF with a curated traits table.
- `scripts/imputation_prep.sh` — Normalize VCF and split per-chromosome for imputation.
- `workflows/pgs.nf` — Minimal Nextflow wrapper around pgsc_calc container.
