#!/usr/bin/env bash
# Prepare LD-pruned bed/bim/fam and run ADMIXTURE across K=3..7
set -euo pipefail
BFILE="$1"   # prefix WITHOUT extension
OUTDIR="${2:-out/admixture}"
mkdir -p "$OUTDIR"
plink --bfile "$BFILE" --indep-pairwise 200 50 0.1 --out "$OUTDIR/prune"
plink --bfile "$BFILE" --extract "$OUTDIR/prune.prune.in" --make-bed --out "$OUTDIR/data_pruned"
for K in 3 4 5 6 7; do
  admixture --cv "$OUTDIR/data_pruned.bed" $K | tee "$OUTDIR/K${K}.log"
done
grep -h CV "$OUTDIR"/K*.log > "$OUTDIR/cv.txt"
echo "CV by K:"
cat "$OUTDIR/cv.txt"
