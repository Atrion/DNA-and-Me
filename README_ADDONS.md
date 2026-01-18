# DNA-and-Me — Add‑Ons

This pack extends the core project with **provider-specific DNS automation (Cloudflare & Route53)**, 
**secure decrypt-on-run CI examples (self-hosted runner)**, and **simulation visualizers** (seed → SVG spritesheet & world params).

> These are *optional* add-ons. Use what you need, and keep real DNA **encrypted & local** wherever possible.

## What’s inside
- `docs/addons/Cloudflare-DNS-Setup.md` — step-by-step + curl script.
- `docs/addons/Route53-DNS-Setup.md` — step-by-step + AWS CLI script + minimal IAM policy.
- `docs/addons/Self-Hosted-Decrypt.md` — safe patterns for decrypting in CI on **your** runner.
- `docs/addons/Simulation-Visuals.md` — turn the hash/seed into an SVG spritesheet; world params JSON.
- `scripts/dns/` — provider scripts: `cloudflare_upsert_txt.sh`, `route53_upsert_txt.sh`.
- `scripts/encryption/` — helper encrypt/decrypt shell scripts (GPG & age).
- `scripts/sim_avatar_sprite.py` — generates a simple SVG spritesheet (no external deps).
- `scripts/sim_world_params.py` — generates deterministic world params JSON from a seed/hash.
- `.github/workflows/` — **examples** for Cloudflare/Route53 TXT updates and self-hosted decrypt+run.
- `notebooks/05_dns_api_examples.ipynb` — API examples (placeholders).
- `notebooks/06_sim_visuals.ipynb` — writes an SVG & JSON from a sample seed.

## Quick start
1) **DNS label**: from the core repo you already have a base32 label (see `dna_to_hash.py`).  
2) **Cloudflare TXT** (example):
```bash
export CF_API_TOKEN=...   # Zone.DNS Edit
export CF_ZONE_ID=...     # your zone id
./scripts/dns/cloudflare_upsert_txt.sh dna.example.org "tag=<your_label>"
```
3) **Route53 TXT** (example):
```bash
export AWS_REGION=ca-central-1
export HOSTED_ZONE_ID=Z123ABC456
./scripts/dns/route53_upsert_txt.sh dna.example.org "tag=<your_label>"
```
4) **Simulation visuals**:
```bash
python scripts/sim_avatar_sprite.py --hash <hexsha> --out artifacts/avatar.svg
python scripts/sim_world_params.py --hash <hexsha> --out artifacts/world.json
```

Read the detailed guides under `docs/addons/` first.
