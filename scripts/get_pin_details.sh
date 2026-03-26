#!/bin/bash
# Get pin details by pin ID
# Usage: ./get_pin_details.sh PIN_ID PINNING_API_KEY PINNING_SECRET_KEY

PIN_ID="$1"
PINNING_API_KEY="$2"
PINNING_SECRET_KEY="$3"

if [ -z "$PIN_ID" ] || [ -z "$PINNING_API_KEY" ] || [ -z "$PINNING_SECRET_KEY" ]; then
    echo "Usage: $0 PIN_ID PINNING_API_KEY PINNING_SECRET_KEY"
    exit 1
fi

# Send request to get pin details
RESPONSE=$(curl -s -X GET "https://api.aiozpin.network/api/files/pin/$PIN_ID" \
  -H "pinning-api-key: $PINNING_API_KEY" \
  -H "pinning-secret-key: $PINNING_SECRET_KEY" \
  -H "Content-Type: application/json")

echo "$RESPONSE" | jq . || echo "$RESPONSE"
