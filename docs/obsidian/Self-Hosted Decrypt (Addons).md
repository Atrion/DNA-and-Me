---
title: "Self-Hosted Decrypt (Addons)"
tags: [obsidian, ci, security]
---

# Self-Hosted Decrypt & Run (CI)

> **Only decrypt on runners you control.** Do **not** decrypt on public `ubuntu-latest` runners.

## Steps
1) Provision a self-hosted runner for your repo/org on a machine you trust.  
2) Store your passphrase(s) in repository **Secrets** (e.g., `DNA_GPG_PASSPHRASE` or `DNA_AGE_PASSPHRASE`).  
3) Commit **only** the encrypted blob (e.g., `data/me_dna.txt.gpg`).  
4) Use the sample workflow `.github/workflows/self_hosted_decrypt.yml`:
   - It checks out the repo, decrypts to a temp path, runs scripts, and deletes the plaintext.

## Notes
- SSDs make true secure deletion tricky; rely on ephemeral workspaces and **never** archive plaintext.
- Prefer GPG `--symmetric` or `age -p`. Keep passphrases strong and rotated.
