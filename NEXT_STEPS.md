# How to safely set up, encrypt, analyze, and (optionally) use GitHub Actions

This guide walks you through **everything you need to do now** to run the `DNA-and-Me` toolbox safely with **encrypted** inputs in a **public** repo.
Follow it top to bottom the first time.

---

## 0) What you have

- A full repo scaffold with:
  - `scripts/` (conversion, QC, PCA, traits, PRS wrapper)
  - `notebooks/` (QC, PCA, traits)
  - `docs/` (setup, usage, pipelines, imputation, security)
  - `sops/` (SOPS + age config)  
  - `env/env.yml` (reproducible toolchain)
  - `resources/traits_catalog.tsv` (starter)
  - GitHub Actions workflows (optional)

---

## 1) Prerequisites

- macOS or Linux (Windows works via WSL2; instructions note when different)
- Terminal basics
- Storage: a few GB free for references and caches
- **Do not** commit raw DNA files. We’ll keep them encrypted with SOPS.

Install these (any order):

1. **Micromamba** (or Conda)
   - macOS/Linux: https://mamba.readthedocs.io/
2. **age** and **sops**
   - macOS: `brew install age sops`
   - Ubuntu/Debian: `sudo apt-get install age` and download sops release from GitHub
3. **Git** and **GitHub CLI** (optional but handy)

> If using Windows, install **WSL2 (Ubuntu)** and run these steps inside the Linux shell.

---

## 2) Get the repo on your machine

**Clone from GitHub**
```bash
gh repo clone Atrion/DNA-and-Me
cd DNA-and-Me
```

---

## 3) Generate your SOPS/age keys (one-time)

```bash
age-keygen -o ~/.config/sops/age/keys.txt
age -y -i ~/.config/sops/age/keys.txt
```

Copy the **public** recipient printed by the second command (string that starts with `age1...`).

Open `sops/.sops.yaml` and **replace** the placeholder with your public recipient.

Example:
```yaml
creation_rules:
  - path_regex: ^(data|out)/.*$
    age: ["age1abc...your_public_recipient_here...xyz"]
```

---

## 4) Set up the environment

```bash
micromamba create -f env/env.yml -y
micromamba activate dna
```

Confirm tool availability:
```bash
plink --version || true
bcftools --version
vep --help | head -n 5 || true
snpEff -version || true
nextflow -version
```

> If `vep` complains about cache, that’s normal until you download it (see step 6.4).

---

## 5) Put *encrypted* copies of your raw files into `data/`

Place the **plaintext** files temporarily:
```
data/23andme.txt     # raw export from 23andMe
data/ancestry.tsv    # raw export from Ancestry (tsv/csv; columns: rsid chrom pos genotype)
```

**Encrypt and remove plaintext**:
```bash
sops -e data/23andme.txt > data/23andme.txt.enc && rm data/23andme.txt
sops -e data/ancestry.tsv > data/ancestry.tsv.enc && rm data/ancestry.tsv
```

Verify they’re **not** tracked as plaintext:
```bash
git status
# you should only see *.enc, not the plaintext files
```

> ⚠️ Keep your **private key** at `~/.config/sops/age/keys.txt` safe and backed up.  
> Without it, you cannot decrypt.

---

## 6) References (kept local, not committed)

### 6.1 GRCh37 FASTA (required by bcftools/normalization and VEP)
- Put files into `ref/` as:
```
ref/GRCh37.fa
ref/GRCh37.fa.fai
```
- Index with `samtools faidx ref/GRCh37.fa` if needed.

### 6.2 1000 Genomes PCA reference (optional, for PCA script)
- Put into `ref/1000G/`:
```
1000G_pca.bed
1000G_pca.bim
1000G_pca.fam
poplabels.tsv   # columns: FID  IID  POP
```

### 6.3 SnpEff database (optional alternative/extra to VEP)
- First run of `snpEff GRCh37.75 ...` will prompt to download.

### 6.4 VEP cache (recommended for offline)
- Match cache version to your `vep` version.
- Then run annotation with `--cache --offline`.

> Keep all references **out** of git (they’re big and not needed upstream).

---

## 7) Decrypt locally when you want to analyze

```bash
sops -d data/23andme.txt.enc > data/23andme.txt
sops -d data/ancestry.tsv.enc > data/ancestry.tsv
```

> Tip: Decrypt into a **temp working directory** if you prefer, and point scripts at that path.

---

## 8) Run the analysis (end-to-end)

### 8.1 Convert raw files
```bash
# 23andMe → PLINK
plink --23file data/23andme.txt --make-bed --out out/23andme

# Ancestry → VCF (GRCh37)
bash scripts/tsv_to_vcf.sh data/ancestry.tsv ref/GRCh37.fa ref/chrom_map.GRCh37.tsv YOU out/ancestry.vcf.gz
```

### 8.2 QC panel
```bash
bash scripts/qc_panel.sh out/23andme
# outputs into out/qc/
```

### 8.3 PCA against 1000G (optional once ref is present)
```bash
bash scripts/pca_1000g.sh out/23andme
# outputs into out/pca/
```

### 8.4 Annotation with VEP (or SnpEff)
```bash
vep -i out/ancestry.vcf.gz -o out/ancestry.vep.vcf --cache --assembly GRCh37 --vcf
# optional:
# snpEff GRCh37.75 out/ancestry.vcf.gz > out/ancestry.snpeff.vcf
```

### 8.5 Trait join (your curated table)
```bash
python scripts/traits_join.py out/ancestry.vep.vcf resources/traits_catalog.tsv > out/traits.tsv
```

### 8.6 Polygenic scores (optional)
```bash
nextflow run workflows/pgs.nf   --input out/ancestry.vcf.gz   --pgs_id PGS000XXX   --build GRCh37   --outdir out/pgs
```

> You can also use the **Makefile**:
```bash
make convert
make qc
make pca
make annotate
make traits
make prs   # requires env var PGS_ID or .env (see .env.example)
```

---

## 9) Notebooks (local only)

```bash
bash scripts/notebooks_local.sh
# open:
# - notebooks/01_QC_overview.ipynb
# - notebooks/02_PCA_plot.ipynb
# - notebooks/03_Annotated_traits_report.ipynb
```

> Don’t commit notebooks that include private outputs, unless you’re comfortable with that.

---

## 10) Optional: GitHub Actions (CI) with encrypted inputs

Keep the repo **public**, keep your data **encrypted**:

1) Add secret **AGE_PRIVATE_KEY** to your repo (`Settings → Secrets and variables → Actions`)  
   - Value = entire contents of `~/.config/sops/age/keys.txt`

2) Commit encrypted files only:
```
data/23andme.txt.enc
data/ancestry.tsv.enc
```

3) Manually trigger workflows (Actions tab):
   - `dna-pipeline` or `qc-pca` with `run_mode=ci`
   - (Optional) provide `pgs_id` for PRS

> ⚠️ **Do not** configure workflows to upload decrypted artifacts.  
> ⚠️ CI runners are ephemeral but treat them as untrusted for **plaintext DNA**.

---

## 11) Safety & hygiene checklist

- ✅ Public repo **only** contains `.enc` files under `data/` (and possibly `out/` if you encrypt outputs).
- ✅ References stored locally, not committed.
- ✅ `AGE_PRIVATE_KEY` secret set **only** if you plan to use CI decryption.
- ✅ No plaintext DNA in commit history (`git log -p` to double-check).
- ✅ After analysis, securely delete plaintext:
  - macOS/Linux: `shred -u data/23andme.txt data/ancestry.tsv` (if available)
  - Or securely remove the temp directory you used.

---

## 12) Troubleshooting

**bcftools: “FASTA index not found”**  
→ Ensure `ref/GRCh37.fa.fai` exists. Run `samtools faidx ref/GRCh37.fa`.

**VEP: missing cache**  
→ Download the cache that matches your `vep` version. Re-run with `--cache --offline`.

**PCA merge fails (`.missnp`)**  
→ The script attempts a flip. If it still fails, check build/strand consistency or reduce to intersecting SNPs.

**KING errors**  
→ Some analyses depend on array content. Skip relatedness if insufficient SNPs.

**SOPS decrypt fails**  
→ Verify you replaced the public recipient in `.sops.yaml` and that your `AGE_PRIVATE_KEY` is correct (for CI). Locally, confirm `~/.config/sops/age/keys.txt` exists.

---

## 13) Obsidian tips

- Point Obsidian at your repo folder.
- The files in `docs/` are Markdown with simple frontmatter—fully compatible.
- Create links between your personal notes and `/docs/*.md` as you wish.

---

## 14) What to do **after** first run

- Expand `resources/traits_catalog.tsv` with your curated rsIDs and citations.
- Add `ADMIXTURE` runs from `scripts/run_admixture.sh` if desired.
- (Advanced) Try imputation:  
  ```bash
  bash scripts/imputation_prep.sh out/ancestry.vcf.gz out/imputation
  ```
  Upload to your imputation service, then re-run annotation and PRS on imputed VCFs.

---

## 15) Keep your keys safe

- Back up `~/.config/sops/age/keys.txt` securely (e.g., password manager file storage).
- You can rotate keys by re-encrypting with a new recipient (see SOPS docs).

---

## 16) Summary (minimal flow)

```bash
# one-time:
micromamba create -f env/env.yml -y && micromamba activate dna
age-keygen -o ~/.config/sops/age/keys.txt
# add public recipient to sops/.sops.yaml

# each analysis:
sops -d data/23andme.txt.enc > data/23andme.txt
sops -d data/ancestry.tsv.enc > data/ancestry.tsv
plink --23file data/23andme.txt --make-bed --out out/23andme
bash scripts/tsv_to_vcf.sh data/ancestry.tsv ref/GRCh37.fa ref/chrom_map.GRCh37.tsv YOU out/ancestry.vcf.gz
bash scripts/qc_panel.sh out/23andme
bash scripts/pca_1000g.sh out/23andme
vep -i out/ancestry.vcf.gz -o out/ancestry.vep.vcf --cache --assembly GRCh37 --vcf
python scripts/traits_join.py out/ancestry.vep.vcf resources/traits_catalog.tsv > out/traits.tsv
```

That’s it. You’re set to keep your repo public and your DNA private, while running robust analyses locally (or selectively in CI).
