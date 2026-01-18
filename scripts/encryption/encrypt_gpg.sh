#!/usr/bin/env bash
# encrypt_gpg.sh INFILE OUTFILE.gpg
set -euo pipefail
in="${1:?infile}"; out="${2:?outfile.gpg}"
gpg --symmetric --cipher-algo AES256 --output "$out" "$in"
echo "Wrote $out"
