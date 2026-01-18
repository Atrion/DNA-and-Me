#!/usr/bin/env python3
# Join a VEP-annotated VCF with a simple traits table.
# Usage:
#   python scripts/traits_join.py out/ancestry.vep.vcf resources/traits_catalog.tsv > out/traits.tsv

import sys, gzip, pandas as pd
vcf_path = sys.argv[1]
traits_path = sys.argv[2]
rows = []
opener = gzip.open if vcf_path.endswith('.gz') else open
with opener(vcf_path, 'rt') as f:
    for line in f:
        if line.startswith('#'): continue
        parts = line.strip().split('\t')
        if len(parts) < 8: continue
        chrom, pos, vid, ref, alt = parts[0], parts[1], parts[2], parts[3], parts[4]
        if vid.startswith('rs'):
            rows.append({'rsid': vid, 'chrom': chrom, 'pos': int(pos), 'ref': ref, 'alt': alt})
vcf_df = pd.DataFrame(rows).drop_duplicates('rsid')
traits = pd.read_csv(traits_path, sep='\t')
out = vcf_df.merge(traits, on='rsid', how='inner').sort_values(['trait_category','trait_name','rsid'])
out.to_csv(sys.stdout, sep='\t', index=False)
