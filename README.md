# DNA-and-Me

[![Build](https://img.shields.io/github/actions/workflow/status/Atrion/DNA-and-Me/dna.yml?label=DNA%20pipeline)](../../actions)
[![QC/PCA](https://img.shields.io/github/actions/workflow/status/Atrion/DNA-and-Me/qc_pca.yml?label=QC%20%26%20PCA)](../../actions)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Repo size](https://img.shields.io/github/repo-size/Atrion/DNA-and-Me)](../../)
[![Last commit](https://img.shields.io/github/last-commit/Atrion/DNA-and-Me)](../../commits/main)

A privacy-first, reproducible toolbox to analyze raw genotype files from **23andMe** and **Ancestry**, locally or via GitHub Actions, while keeping your DNA **encrypted** in a **public** repo (SOPS+age recommended).

> **TL;DR**: Put your raw files in `data/` (encrypted as `*.enc`), decrypt locally when needed, run scripts in `scripts/`, view notebooks in `notebooks/`, and keep **outputs untracked or encrypted**.

## Quick start
- Create env: `micromamba create -f env/env.yml -y && micromamba activate dna`
- Decrypt (SOPS): `sops -d data/23andme.txt.enc > data/23andme.txt`
- Convert → VCF: `bash scripts/tsv_to_vcf.sh data/ancestry.tsv ref/GRCh37.fa ref/chrom_map.GRCh37.tsv YOU out/ancestry.vcf.gz`
- QC: `bash scripts/qc_panel.sh out/23andme` (or VCF path)
- PCA: `bash scripts/pca_1000g.sh out/23andme`
- Traits join: `python scripts/traits_join.py out/ancestry.vep.vcf resources/traits_catalog.tsv > out/traits.tsv`
- PRS: `nextflow run workflows/pgs.nf --input out/ancestry.vcf.gz --pgs_id PGS000XXX --build GRCh37 --outdir out/pgs`

## Documentation
See the `docs/` folder for complete setup, usage, pipelines, imputation, and security guides (GitHub + Obsidian friendly).

## Encryption (public repo, private DNA)
See `sops/README.md` — step-by-step SOPS+age with CI notes.

## References
See `ref/README.md` — how to fetch GRCh37 FASTA, 1000G PCA references, and VEP caches.
