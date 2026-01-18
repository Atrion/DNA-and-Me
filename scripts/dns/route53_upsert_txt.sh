#!/usr/bin/env bash
# route53_upsert_txt.sh NAME VALUE
# Requires: HOSTED_ZONE_ID, AWS CLI configured
set -euo pipefail
NAME="${1:?record name}"
VALUE="${2:?txt value}"

# escape for JSON: wrap with quotes; AWS expects the outer quotes escaped
json_value="\\\"${VALUE}\\\""

aws route53 change-resource-record-sets --hosted-zone-id "${HOSTED_ZONE_ID}" --change-batch "{
  \"Changes\": [{
    \"Action\": \"UPSERT\",
    \"ResourceRecordSet\": {
      \"Name\": \"${NAME}\",
      \"Type\": \"TXT\",
      \"TTL\": 300,
      \"ResourceRecords\": [{\"Value\": \"${json_value}\"}]
    }
  }]
}"
echo "Upserted TXT ${NAME}"
