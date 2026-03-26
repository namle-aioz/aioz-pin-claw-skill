#!/bin/bash
# Pin content by CID hash
# Usage: ./pin_by_cid.sh CID_HASH PINNING_API_KEY PINNING_SECRET_KEY [METADATA_NAME]

CID_HASH="$1"
PINNING_API_KEY="$2"
PINNING_SECRET_KEY="$3"
METADATA_NAME="$4"

if [ -z "$CID_HASH" ] || [ -z "$PINNING_API_KEY" ] || [ -z "$PINNING_SECRET_KEY" ]; then
    echo "Usage: $0 CID_HASH PINNING_API_KEY PINNING_SECRET_KEY [METADATA_NAME]"
    exit 1
fi

# Build request body
REQUEST_BODY="{\"hashToPin\": \"$CID_HASH\""

if [ -n "$METADATA_NAME" ]; then
    REQUEST_BODY="$REQUEST_BODY, \"metadataName\": \"$METADATA_NAME\""
fi

REQUEST_BODY="$REQUEST_BODY}"

# Send request to pin by CID
RESPONSE=$(curl -s -X POST "https://api.aiozpin.network/api/files/pin-by-cid" \
  -H "pinning-api-key: $PINNING_API_KEY" \
  -H "pinning-secret-key: $PINNING_SECRET_KEY" \
  -H "Content-Type: application/json" \
  -d "$REQUEST_BODY")

echo "$RESPONSE" | jq . || echo "$RESPONSE"
