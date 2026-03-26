---
name: aioz-pin-mcp-toolkit
description: Respond to user requests for AIOZ Pin MCP Server API. Use provided scripts to manage API keys, pin files to IPFS, track usage, and more.
metadata:
  openclaw:
    emoji: "📌"
    requires:
      bins:
        - curl
        - jq
---

# AIOZ Pin MCP Server Operations

Interact with AIOZ Pin MCP Server quickly with JWT and pinning key authentication. A suite of integrated bash scripts are provided to automatically call the REST APIs.

## When to use this skill

- User wants to generate, list, or delete API keys for AIOZ Pin
- User mentions "pin file", "pin to IPFS", "unpin", or "IPFS pinning"
- User wants to pin by CID hash or download and pin files from URLs
- User wants to retrieve pin details or list all pins
- User wants to check usage data, top-ups, or monthly statistics
- User wants to manage AIOZ Pin resources

## Authentication

This skill uses two types of authentication:

### For API Key Management:
- `jwtToken`: JWT token for authorization (required for key management operations)

### For Pinning and Usage Operations:
- `pinningApiKey`: AIOZ Pinning API key
- `pinningSecretKey`: AIOZ Pinning secret key

Ask the user for these credentials if not provided.

## Usage Options (Available Scripts)

When the user asks for a feature, use one of the bash scripts located in the `scripts/` directory.

### Script Routing Map (for Clawbot)

#### API Key Management

- Generate new API key: `./scripts/generate_api_key.sh JWT_TOKEN KEY_NAME [admin] [pinList] [nftList] [unpin] [pinByHash] [pinFileToIPFS] [unpinNFT] [pinNFTToIPFS]`
- List all API keys: `./scripts/get_list_api_keys.sh JWT_TOKEN`
- Delete API key: `./scripts/delete_api_key.sh JWT_TOKEN KEY_ID`

#### Pinning Operations

- Pin file from URL: `./scripts/pin_files_or_directory.sh FILE_URL PINNING_API_KEY PINNING_SECRET_KEY`
- Pin by CID hash: `./scripts/pin_by_cid.sh CID_HASH PINNING_API_KEY PINNING_SECRET_KEY [METADATA_NAME]`
- Get pin details: `./scripts/get_pin_details.sh PIN_ID PINNING_API_KEY PINNING_SECRET_KEY`
- List pins: `./scripts/list_pins.sh PINNING_API_KEY PINNING_SECRET_KEY [OFFSET] [LIMIT] [PINNED] [SORT_BY] [SORT_ORDER]`
- Unpin file: `./scripts/unpin_file.sh PIN_ID PINNING_API_KEY PINNING_SECRET_KEY`

#### Usage and Statistics

- Get history usage data: `./scripts/get_history_usage_data.sh PINNING_API_KEY PINNING_SECRET_KEY [OFFSET] [LIMIT]`
- Get top-up data: `./scripts/get_top_up.sh PINNING_API_KEY PINNING_SECRET_KEY [OFFSET] [LIMIT]`
- Get monthly usage data: `./scripts/get_month_usage_data.sh PINNING_API_KEY PINNING_SECRET_KEY [OFFSET] [LIMIT]`

### 1. API Key Management (JWT Flow)

Use these scripts to manage AIOZ Pin API keys via JWT token:

```bash
# Generate API key with permissions:
./scripts/generate_api_key.sh "JWT_TOKEN" "KEY_NAME" false true false false true true false false

# List API keys:
./scripts/get_list_api_keys.sh "JWT_TOKEN"

# Delete API key:
./scripts/delete_api_key.sh "JWT_TOKEN" "KEY_ID"
```

Actual behavior in scripts:

- `generate_api_key.sh` calls `POST /api/apikeys/create` with query params for permission flags.
- Default permission values are `false` if not provided.
- `get_list_api_keys.sh` calls `GET /api/apikeys`.
- `delete_api_key.sh` calls `DELETE /api/apikeys/{keyId}`.

### 2. Pinning Operations

To pin, inspect, list, and unpin content:

- **Pin File by URL:** `./scripts/pin_files_or_directory.sh FILE_URL PINNING_API_KEY PINNING_SECRET_KEY`
  - Calls `POST /api/files/pin?fileUrl=...`
  - Expects a public downloadable URL.
- **Pin by CID:** `./scripts/pin_by_cid.sh CID_HASH PINNING_API_KEY PINNING_SECRET_KEY [METADATA_NAME]`
  - Calls `POST /api/files/pin-by-cid`
  - Sends JSON body with `hashToPin` and optional `metadataName`.
- **Get Pin Details:** `./scripts/get_pin_details.sh PIN_ID PINNING_API_KEY PINNING_SECRET_KEY`
  - Calls `GET /api/files/pin/{pinId}`.
- **List Pins:** `./scripts/list_pins.sh PINNING_API_KEY PINNING_SECRET_KEY [OFFSET] [LIMIT] [PINNED] [SORT_BY] [SORT_ORDER]`
  - Calls `GET /api/files/list?...`
  - Defaults: `OFFSET=0`, `LIMIT=10`, `PINNED=true`, `SORT_BY=name`, `SORT_ORDER=ASC`.
- **Unpin File:** `./scripts/unpin_file.sh PIN_ID PINNING_API_KEY PINNING_SECRET_KEY`
  - Calls `DELETE /api/files/unpin/{pinId}`.

### 3. Usage & Billing Data

To retrieve usage and top-up data:

- **History Usage:** `./scripts/get_history_usage_data.sh PINNING_API_KEY PINNING_SECRET_KEY [OFFSET] [LIMIT]`
  - Calls `GET /api/usage/history?offset=...&limit=...`
- **Top-up Data:** `./scripts/get_top_up.sh PINNING_API_KEY PINNING_SECRET_KEY [OFFSET] [LIMIT]`
  - Calls `GET /api/usage/topup?offset=...&limit=...`
- **Monthly Usage:** `./scripts/get_month_usage_data.sh PINNING_API_KEY PINNING_SECRET_KEY [OFFSET] [LIMIT]`
  - Calls `GET /api/usage/month?offset=...&limit=...`

Pagination notes:

- `OFFSET` default is `0`
- `LIMIT` default is `10`

## Full Pinning Flow (Common Operational Path)

For a typical pin lifecycle, use this sequence:

1. Pin a file URL (or CID)
2. Get pin details
3. List pins to verify status and sorting
4. Unpin when no longer needed

### Step 1: Pin File by URL

```bash
./scripts/pin_files_or_directory.sh "https://example.com/file.zip" "PINNING_API_KEY" "PINNING_SECRET_KEY"
```

Equivalent API call:

```bash
curl -s -X POST "https://api.aiozpin.network/api/files/pin?fileUrl=https://example.com/file.zip" \
  -H "pinning-api-key: PINNING_API_KEY" \
  -H "pinning-secret-key: PINNING_SECRET_KEY" \
  -H "Content-Type: application/json"
```

### Step 2: Check Pin Details

```bash
./scripts/get_pin_details.sh "PIN_ID" "PINNING_API_KEY" "PINNING_SECRET_KEY"
```

### Step 3: List Pins

```bash
./scripts/list_pins.sh "PINNING_API_KEY" "PINNING_SECRET_KEY" 0 10 true name ASC
```

### Step 4: Unpin File

```bash
./scripts/unpin_file.sh "PIN_ID" "PINNING_API_KEY" "PINNING_SECRET_KEY"
```

## API Key Flow (Manual cURL Reference)

### Step 1: Generate API Key

```bash
curl -s -X POST "https://api.aiozpin.network/api/apikeys/create?keyName=my-key&admin=false&pinList=true&nftList=false&unpin=false&pinByHash=true&pinFileToIPFS=true&unpinNFT=false&pinNFTToIPFS=false" \
  -H "Authorization: Bearer JWT_TOKEN" \
  -H "Content-Type: application/json"
```

### Step 2: List Existing API Keys

```bash
curl -s -X GET "https://api.aiozpin.network/api/apikeys" \
  -H "Authorization: Bearer JWT_TOKEN" \
  -H "Content-Type: application/json"
```

### Step 3: Delete API Key

```bash
curl -s -X DELETE "https://api.aiozpin.network/api/apikeys/KEY_ID" \
  -H "Authorization: Bearer JWT_TOKEN" \
  -H "Content-Type: application/json"
```

## Response Handling

1. Run the appropriate script from the `scripts/` directory.
2. All scripts output JSON and attempt pretty print via `jq`.
3. Return useful fields explicitly (IDs, status, CID/hash, pagination totals, permission flags).
4. If response indicates pending/processing status, inform the user to retry later.

## Error Handling

- **401**: Invalid JWT token or pinning credentials. Ask user to verify token/key pair.
- **Missing Parameters**: Scripts validate arguments and print usage when required args are absent.
- **404**: Resource not found (invalid pin ID or key ID).
- **500**: Server-side error. Suggest retry and check MCP server logs.
- **Connection refused / timeout**: AIOZ Pin MCP server may be down; verify local server on `https://api.aiozpin.network/api/`.

## Example Interaction Flow

1. User: "Pin this file URL to IPFS"
2. Ask for `pinningApiKey` and `pinningSecretKey` if not available
3. Ask for file URL
4. Execute: `./scripts/pin_files_or_directory.sh FILE_URL PINNING_API_KEY PINNING_SECRET_KEY`
5. Return pin response (pin ID/CID/status)
6. Offer optional follow-up: check details (`get_pin_details.sh`) or list pins (`list_pins.sh`)
