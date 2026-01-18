---
layout: default
title: "Setup"
tags: [setup, conda, references]
---

# Setup

## 1) Install micromamba/conda
```bash
micromamba create -f env/env.yml -y
micromamba activate dna
```

## 2) SOPS + age (recommended for public repos)
- Install `age` and `sops` from your package manager.
- Generate keys:
  ```bash
  age-keygen -o ~/.config/sops/age/keys.txt
  age -y -i ~/.config/sops/age/keys.txt
  ```
  Copy the printed **public recipient** into `sops/.sops.yaml` (replace placeholder).

## 3) References
- Place GRCh37 FASTA and index in `ref/` (see `ref/README.md`).
- (Optional) 1000 Genomes PCA reference and labels in `ref/1000G/`.
- VEP cache (GRCh37) if you want offline annotation.

## 4) Repo hygiene
- Keep decrypted inputs in `data/` **locally only**.
- Commit only the encrypted `*.enc` files.
- Never upload decrypted outputs; keep `out/` out of git or encrypt it.
