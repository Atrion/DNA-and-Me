---
layout: default
title: "Imputation"
tags: [imputation, michigan]
---

# Imputation (optional)

1. Prepare VCF:
   ```bash
   bash scripts/imputation_prep.sh out/ancestry.vcf.gz out/imputation
   ```
2. Upload each `chr*.vcf.gz` to the imputation server of your choice.
3. Download results; re-run VEP/SnpEff and PRS on imputed VCFs.
