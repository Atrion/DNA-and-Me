#!/usr/bin/env bash
# QC & relatedness checks. Accepts either PLINK prefix (no extension) or a VCF.
# Usage:
#   bash scripts/qc_panel.sh out/23andme
#   bash scripts/qc_panel.sh out/sample.vcf.gz
set -euo pipefail
IN="$1"
OUTDIR="${2:-out/qc}"
mkdir -p "$OUTDIR"
if [[ -f "${IN}.bed" && -f "${IN}.bim" && -f "${IN}.fam" ]]; then
  BFILE="$IN"
elif [[ -f "$IN" ]]; then
  echo "[i] Converting VCF → PLINK"
  plink --vcf "$IN" --double-id --make-bed --out "$OUTDIR/vcf2plink"
  BFILE="$OUTDIR/vcf2plink"
else
  echo "Input not found: $IN"; exit 1
fi
echo "[i] Missingness & HWE"
plink --bfile "$BFILE" --missing --hardy --out "$OUTDIR/basic"
echo "[i] Sex check (array-dependent)"
plink --bfile "$BFILE" --check-sex --out "$OUTDIR/sexcheck" || true
echo "[i] Heterozygosity (rough)"
plink --bfile "$BFILE" --het --out "$OUTDIR/het"
echo "[i] Relatedness (KING)"
king -b "${BFILE}.bed" --related --prefix "$OUTDIR/king" || true
echo "[✓] QC done. See $OUTDIR"
