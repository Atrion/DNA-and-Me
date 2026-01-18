#!/usr/bin/env bash
# decrypt_gpg.sh INFILE.gpg OUTFILE
set -euo pipefail
enc="${1:?encrypted.gpg}"; out="${2:?outfile}"
trap 'rm -f "$out"' EXIT
gpg --output "$out" --decrypt "$enc"
echo "Decrypted to $out (will be removed on EXIT by trap)"
