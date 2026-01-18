# SOPS + age

1) Install age + sops.
2) Generate key:
   ```bash
   age-keygen -o ~/.config/sops/age/keys.txt
   age -y -i ~/.config/sops/age/keys.txt
   ```
   Copy the printed **public** recipient into `.sops.yaml` (replace placeholder).
3) Encrypt files:
   ```bash
   sops -e data/23andme.txt > data/23andme.txt.enc && rm data/23andme.txt
   sops -e data/ancestry.tsv > data/ancestry.tsv.enc && rm data/ancestry.tsv
   ```
4) Decrypt locally when needed:
   ```bash
   sops -d data/23andme.txt.enc > data/23andme.txt
   ```
5) CI use: add repository secret **AGE_PRIVATE_KEY** with the full contents of your private key file (`keys.txt`); run workflows with `run_mode=ci`.
