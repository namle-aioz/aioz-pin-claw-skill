#!/bin/bash
# Get history usage data
# Usage: ./get_history_usage_data.sh PINNING_API_KEY PINNING_SECRET_KEY [OFFSET] [LIMIT]

PINNING_API_KEY="$1"
PINNING_SECRET_KEY="$2"
OFFSET="${3:-0}"
LIMIT="${4:-10}"

if [ -z "$PINNING_API_KEY" ] || [ -z "$PINNING_SECRET_KEY" ]; then
    echo "Usage: $0 PINNING_API_KEY PINNING_SECRET_KEY [OFFSET] [LIMIT]"
    exit 1
fi

# Build query string
QUERY_STRING="offset=$OFFSET&limit=$LIMIT"

# Send request to get history usage data
RESPONSE=$(curl -s -X GET "https://api.aiozpin.network/api/usage/history?$QUERY_STRING" \
  -H "pinning-api-key: $PINNING_API_KEY" \
  -H "pinning-secret-key: $PINNING_SECRET_KEY" \
  -H "Content-Type: application/json")

echo "$RESPONSE" | jq . || echo "$RESPONSE"
