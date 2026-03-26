#!/bin/bash
# Pin a file to IPFS from a public URL
# Usage: ./pin_files_or_directory.sh FILE_URL PINNING_API_KEY PINNING_SECRET_KEY

FILE_URL="$1"
PINNING_API_KEY="$2"
PINNING_SECRET_KEY="$3"

if [ -z "$FILE_URL" ] || [ -z "$PINNING_API_KEY" ] || [ -z "$PINNING_SECRET_KEY" ]; then
    echo "Usage: $0 FILE_URL PINNING_API_KEY PINNING_SECRET_KEY"
    exit 1
fi

# URL encode function
urlencode() {
    local string="${1}"
    local strlen=${#string}
    local encoded=""
    local pos c o

    for (( pos=0 ; pos<strlen ; pos++ )); do
        c=${string:$pos:1}
        case "$c" in
            [-_.~a-zA-Z0-9] ) o="${c}" ;;
            * ) printf -v o '%%%02x' "'$c"
        esac
        encoded+="${o}"
    done
    echo "${encoded}"
}

# URL encode the file URL
ENCODED_URL=$(urlencode "$FILE_URL")

# Send request to pin file
RESPONSE=$(curl -s -X POST "https://api.aiozpin.network/api/files/pin?fileUrl=$FILE_URL" \
  -H "pinning-api-key: $PINNING_API_KEY" \
  -H "pinning-secret-key: $PINNING_SECRET_KEY" \
  -H "Content-Type: application/json")

echo "$RESPONSE" | jq . || echo "$RESPONSE"
