#!/usr/bin/env bash
# cloudflare_upsert_txt.sh NAME VALUE
# Requires: CF_API_TOKEN, CF_ZONE_ID
set -euo pipefail
NAME="${1:?record name}"
VALUE="${2:?txt value}"

api="https://api.cloudflare.com/client/v4/zones/${CF_ZONE_ID}/dns_records"
auth=(-H "Authorization: Bearer ${CF_API_TOKEN}" -H "Content-Type: application/json")

# Try to find an existing record
rec_id=$(curl -sS -X GET "$api?type=TXT&name=${NAME}" "${auth[@]}" | jq -r '.result[0].id // empty')

payload=$(jq -cn --arg name "$NAME" --arg value "$VALUE" '{type:"TXT",name:$name,content:$value,ttl:3600}')

if [[ -n "${rec_id:-}" ]]; then
  curl -sS -X PUT "$api/$rec_id" "${auth[@]}" --data "$payload" >/dev/null
  echo "Updated TXT ${NAME}"
else
  curl -sS -X POST "$api" "${auth[@]}" --data "$payload" >/dev/null
  echo "Created TXT ${NAME}"
fi
