#!/usr/bin/env bash
# Project sample onto 1000G PCA space (merge + PCA).
# Needs: ref/1000G/*.bed|bim|fam and poplabels.tsv (FID/IID/POP)
# Usage: bash scripts/pca_1000g.sh out/23andme
set -euo pipefail
IN="$1"
OUTDIR="${2:-out/pca}"
REF="ref/1000G/1000G_pca"
mkdir -p "$OUTDIR"
if [[ ! -f "${REF}.bed" ]]; then
  echo "Missing 1000G reference at $REF.*"; exit 1
fi
if [[ -f "${IN}.bed" ]]; then
  BFILE="$IN"
elif [[ -f "$IN" ]]; then
  echo "[i] Converting VCF → PLINK"
  plink --vcf "$IN" --double-id --make-bed --out "$OUTDIR/vcf2plink"
  BFILE="$OUTDIR/vcf2plink"
else
  echo "Input not found: $IN"; exit 1
fi
# Intersect SNPs & merge (simple path)
plink --bfile "$BFILE" --bmerge "${REF}" --make-bed --out "$OUTDIR/merged" || {
  echo "[!] Merge failed, trying flip list"
  plink --bfile "$BFILE" --flip "${REF}.missnp" --make-bed --out "$OUTDIR/fixed"
  plink --bfile "$OUTDIR/fixed" --bmerge "${REF}" --make-bed --out "$OUTDIR/merged"
}
plink --bfile "$OUTDIR/merged" --pca 10 --out "$OUTDIR/pca10"
echo "[i] PCA complete. Plot via notebooks/02_PCA_plot.ipynb"
