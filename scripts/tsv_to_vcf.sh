#!/usr/bin/env bash
# Convert a 23andMe/Ancestry-style TSV to VCF (GRCh37 coords).
# Usage: scripts/tsv_to_vcf.sh input.tsv ref/GRCh37.fa ref/chrom_map.GRCh37.tsv YOU out/my.vcf.gz
set -euo pipefail
IN="$1"; REF="$2"; CHROMMAP="$3"; SAMPLE="$4"; OUT="$5"
bcftools convert --tsv2vcf "$IN"       --fasta-ref "$REF"       --chrom-map "$CHROMMAP"       -s "$SAMPLE"       -Oz -o "$OUT"
tabix -f "$OUT"
