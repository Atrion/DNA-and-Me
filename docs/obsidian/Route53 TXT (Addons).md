---
title: "Route53 TXT (Addons)"
tags: [obsidian, dns, route53]
---

# AWS Route53 — TXT Record Setup (Step by Step)

## Prereqs
- AWS account with **Route53 hosted zone** for your domain.
- AWS CLI configured (`aws configure`) or use environment variables.
- An IAM user/role with minimal permissions (see `route53_minimal_policy.json`).

### 1) Identify your Hosted Zone
```bash
aws route53 list-hosted-zones-by-name --dns-name example.org
# Note the Hosted Zone ID (e.g., Z123ABC456)
```

### 2) Export basics
```bash
export AWS_REGION=ca-central-1
export HOSTED_ZONE_ID="Z123ABC456"
export DNS_NAME="dna.example.org"
export DNS_CONTENT='tag=abc123...'
```

### 3) Upsert TXT
```bash
./scripts/dns/route53_upsert_txt.sh "$DNS_NAME" "$DNS_CONTENT"
```

### 4) Verify
```bash
dig +short TXT dna.example.org
```

## Notes
- TXT value must be quoted as a single string (`"tag=..."`). The helper script escapes it.
- Keep secrets out of Git. Use environment variables or your CI secrets store.
