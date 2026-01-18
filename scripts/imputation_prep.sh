#!/usr/bin/env bash
# Prepare per-chromosome, bgzipped, indexed VCFs with normalization.
# Usage: bash scripts/imputation_prep.sh out/ancestry.vcf.gz out/imputation
set -euo pipefail
INVCF="$1"
OUTDIR="${2:-out/imputation}"
mkdir -p "$OUTDIR"
bcftools norm -m -both -f ref/GRCh37.fa -Oz -o "$OUTDIR/normalized.vcf.gz" "$INVCF"
tabix -f "$OUTDIR/normalized.vcf.gz"
for CHR in {1..22} X Y MT; do
  bcftools view -r "$CHR" "$OUTDIR/normalized.vcf.gz" -Oz -o "$OUTDIR/chr${CHR}.vcf.gz"
  tabix -f "$OUTDIR/chr${CHR}.vcf.gz"
done
echo "[✓] Per-chromosome VCFs in $OUTDIR — ready for upload."
