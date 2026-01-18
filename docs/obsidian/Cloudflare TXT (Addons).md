---
title: "Cloudflare TXT (Addons)"
tags: [obsidian, dns, cloudflare]
---

# Cloudflare — TXT Record Setup (Step by Step)

## Prereqs
- A domain on Cloudflare.
- Create an API Token with **Zone.DNS:Edit** for the zone (least privilege).

### 1) Create API Token
Cloudflare Dashboard → **My Profile** → **API Tokens** → **Create token**:
- Permissions: **Zone.DNS:Edit**
- Zone Resources: Include → Specific zone → *your-domain*
- Save the token securely.

### 2) Find your Zone ID
Cloudflare Dashboard → **Overview** → right sidebar shows **Zone ID**.

### 3) Upsert TXT via cURL
Set environment variables (do NOT commit them):
```bash
export CF_API_TOKEN="paste-token-here"
export CF_ZONE_ID="paste-zone-id-here"
export DNS_NAME="dna.example.org"            # record name
export DNS_CONTENT='tag=abc123...'
```

Run the helper script:
```bash
./scripts/dns/cloudflare_upsert_txt.sh "$DNS_NAME" "$DNS_CONTENT"
```

### 4) Verify
```bash
dig +short TXT dna.example.org
```

## Notes
- TXT records can include multiple strings; keep values short and simple.
- You can add additional fields like `sha256=<truncated_hex>`.
- Never store your **raw DNA** in DNS. Publish only the **non-reversible tag** derived with a **secret salt**.
