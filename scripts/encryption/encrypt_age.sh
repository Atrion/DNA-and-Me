#!/usr/bin/env bash
# encrypt_age.sh INFILE OUTFILE.age (uses -p prompt)
set -euo pipefail
in="${1:?infile}"; out="${2:?outfile.age}"
age -p -o "$out" "$in"
echo "Wrote $out"
