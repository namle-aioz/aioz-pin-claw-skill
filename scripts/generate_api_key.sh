#!/bin/bash
# Generate a new AIOZ Pin API key
# Usage: ./generate_api_key.sh JWT_TOKEN KEY_NAME [admin] [pinList] [nftList] [unpin] [pinByHash] [pinFileToIPFS] [unpinNFT] [pinNFTToIPFS]

JWT_TOKEN="$1"
KEY_NAME="$2"
ADMIN="${3:-false}"
PIN_LIST="${4:-false}"
NFT_LIST="${5:-false}"
UNPIN="${6:-false}"
PIN_BY_HASH="${7:-false}"
PIN_FILE_TO_IPFS="${8:-false}"
UNPIN_NFT="${9:-false}"
PIN_NFT_TO_IPFS="${10:-false}"

if [ -z "$JWT_TOKEN" ] || [ -z "$KEY_NAME" ]; then
    echo "Usage: $0 JWT_TOKEN KEY_NAME [admin] [pinList] [nftList] [unpin] [pinByHash] [pinFileToIPFS] [unpinNFT] [pinNFTToIPFS]"
    exit 1
fi

# Build query string
ADMIN_PARAM="admin=$ADMIN"
PIN_LIST_PARAM="pinList=$PIN_LIST"
NFT_LIST_PARAM="nftList=$NFT_LIST"
UNPIN_PARAM="unpin=$UNPIN"
PIN_BY_HASH_PARAM="pinByHash=$PIN_BY_HASH"
PIN_FILE_TO_IPFS_PARAM="pinFileToIPFS=$PIN_FILE_TO_IPFS"
UNPIN_NFT_PARAM="unpinNFT=$UNPIN_NFT"
PIN_NFT_TO_IPFS_PARAM="pinNFTToIPFS=$PIN_NFT_TO_IPFS"

QUERY_STRING="$ADMIN_PARAM&$PIN_LIST_PARAM&$NFT_LIST_PARAM&$UNPIN_PARAM&$PIN_BY_HASH_PARAM&$PIN_FILE_TO_IPFS_PARAM&$UNPIN_NFT_PARAM&$PIN_NFT_TO_IPFS_PARAM"

# Send request to generate API key
RESPONSE=$(curl -s -X POST "https://api.aiozpin.network/api/apikeys/create?keyName=$KEY_NAME&$QUERY_STRING" \
  -H "Authorization: Bearer $JWT_TOKEN" \
  -H "Content-Type: application/json")

echo "$RESPONSE" | jq . || echo "$RESPONSE"
