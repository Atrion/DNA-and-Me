    SHELL := /bin/bash

    .PHONY: env decrypt convert qc pca annotate traits prs notebooks impute_prep docs

    env:
	micromamba create -f env/env.yml -y || conda env create -f env/env.yml || true

    decrypt:
	sops -d data/23andme.txt.enc > data/23andme.txt || true
	sops -d data/ancestry.tsv.enc > data/ancestry.tsv || true

    convert:
	@if [ -f data/23andme.txt ]; then plink --23file data/23andme.txt --make-bed --out out/23andme; fi
	@if [ -f data/ancestry.tsv ]; then bash scripts/tsv_to_vcf.sh data/ancestry.tsv ref/GRCh37.fa ref/chrom_map.GRCh37.tsv YOU out/ancestry.vcf.gz; fi

    qc:
	bash scripts/qc_panel.sh out/23andme

    pca:
	bash scripts/pca_1000g.sh out/23andme

    annotate:
	vep -i out/ancestry.vcf.gz -o out/ancestry.vep.vcf --cache --assembly GRCh37 --vcf

    traits:
	python scripts/traits_join.py out/ancestry.vep.vcf resources/traits_catalog.tsv > out/traits.tsv

    prs:
	nextflow run workflows/pgs.nf --input out/ancestry.vcf.gz --pgs_id $${PGS_ID} --build GRCh37 --outdir out/pgs

    notebooks:
	bash scripts/notebooks_local.sh

    impute_prep:
	bash scripts/imputation_prep.sh out/ancestry.vcf.gz out/imputation

    docs:
	@echo "See docs/ for full guides."
