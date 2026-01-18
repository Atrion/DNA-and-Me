#!/usr/bin/env bash
# decrypt_age.sh INFILE.age OUTFILE
set -euo pipefail
enc="${1:?encrypted.age}"; out="${2:?outfile}"
trap 'rm -f "$out"' EXIT
age -d -o "$out" "$enc"
echo "Decrypted to $out (will be removed on EXIT by trap)"
