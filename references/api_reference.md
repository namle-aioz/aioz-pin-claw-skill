# AIOZ Pin MCP Server - API Reference

This document provides a comprehensive reference for the AIOZ Pin MCP Server API tools and their corresponding HTTP endpoints.

---

## Base URL

```
https://api.aiozpin.network/api/
```

---

## API Key Management

### 1. Generate API Key

**Tool Name:** `generate-api-key`

**Endpoint:**

```
POST /api/apikeys/create
```

**Parameters:**
| Parameter | Type | Required | Description |
| -------------- | ------- | -------- | ----------------------------------------- |
| `keyName` | string | Yes | Name of the API key |
| `admin` | boolean | Yes | If true, grants full access to all scopes |
| `pinList` | boolean | Yes | Allow listing pins |
| `nftList` | boolean | Yes | Allow listing NFTs |
| `unpin` | boolean | Yes | Allow unpinning content |
| `pinByHash` | boolean | Yes | Allow pinning by hash |
| `pinFileToIPFS`| boolean | Yes | Allow uploading files to IPFS |
| `unpinNFT` | boolean | Yes | Allow unpinning NFTs |
| `pinNFTToIPFS` | boolean | Yes | Allow uploading NFTs to IPFS |

**Headers:**

```
Authorization: Bearer {jwtToken}
Content-Type: application/json
```

**Example:**

```bash
curl -X POST "https://api.aiozpin.network/api/apikeys/create?keyName=my-key&admin=false&pinList=true&nftList=false&unpin=true&pinByHash=true&pinFileToIPFS=true&unpinNFT=false&pinNFTToIPFS=false" \
  -H "Authorization: Bearer your_jwt_token" \
  -H "Content-Type: application/json"
```

---

### 2. Get List of API Keys

**Tool Name:** `get-list-api-keys`

**Endpoint:**

```
GET /api/apikeys
```

**Headers:**

```
Authorization: Bearer {jwtToken}
Content-Type: application/json
```

**Example:**

```bash
curl -X GET "https://api.aiozpin.network/api/apikeys" \
  -H "Authorization: Bearer your_jwt_token" \
  -H "Content-Type: application/json"
```

---

### 3. Delete API Key

**Tool Name:** `delete-api-key`

**Endpoint:**

```
DELETE /api/apikeys/{keyId}
```

**Parameters:**
| Parameter | Type | Required | Description |
| --------- | ------ | -------- | ------------------------ |
| `keyId` | string | Yes | ID of the API key to delete |

**Headers:**

```
Authorization: Bearer {jwtToken}
Content-Type: application/json
```

**Example:**

```bash
curl -X DELETE "https://api.aiozpin.network/api/apikeys/key123" \
  -H "Authorization: Bearer your_jwt_token" \
  -H "Content-Type: application/json"
```

---

## Pinning Operations

### 4. Pin Files or Directory

**Tool Name:** `pin-files-or-directory`

**Endpoint:**

```
POST /api/files/pin
```

**Parameters:**
| Parameter | Type | Required | Description |
| ----------------- | ------ | -------- | -------------------- |
| `fileUrl` | string | Yes | Public downloadable file URL |

**Headers:**

```
pinning-api-key: {pinningApiKey}
pinning-secret-key: {pinningSecretKey}
Content-Type: application/json
```

**Example:**

```bash
curl -X POST "https://api.aiozpin.network/api/files/pin?fileUrl=https://example.com/file.txt" \
  -H "pinning-api-key: your_api_key" \
  -H "pinning-secret-key: your_secret_key" \
  -H "Content-Type: application/json"
```

---

### 5. Pin by CID

**Tool Name:** `pin-by-cid`

**Endpoint:**

```
POST /api/files/pin-by-cid
```

**Body Parameters:**
| Parameter | Type | Required | Description |
| -------------- | ------ | -------- | -------------------------------- |
| `hashToPin` | string | Yes | CID hash to pin |
| `metadataName` | string | No | Optional name metadata for pinned content |

**Headers:**

```
pinning-api-key: {pinningApiKey}
pinning-secret-key: {pinningSecretKey}
Content-Type: application/json
```

**Example:**

```bash
curl -X POST "https://api.aiozpin.network/api/files/pin-by-cid" \
  -H "pinning-api-key: your_api_key" \
  -H "pinning-secret-key: your_secret_key" \
  -H "Content-Type: application/json" \
  -d '{"hashToPin": "QmXxxx...", "metadataName": "my-file"}'
```

---

### 6. Get Pin Details

**Tool Name:** `get-pin-details`

**Endpoint:**

```
GET /api/files/pin/{pinId}
```

**Parameters:**
| Parameter | Type | Required | Description |
| --------- | ------ | -------- | ------------------- |
| `pinId` | string | Yes | Pin ID to fetch details |

**Headers:**

```
pinning-api-key: {pinningApiKey}
pinning-secret-key: {pinningSecretKey}
Content-Type: application/json
```

**Example:**

```bash
curl -X GET "https://api.aiozpin.network/api/files/pin/pin123" \
  -H "pinning-api-key: your_api_key" \
  -H "pinning-secret-key: your_secret_key" \
  -H "Content-Type: application/json"
```

---

### 7. List Pins

**Tool Name:** `list-pins`

**Endpoint:**

```
GET /api/files/list
```

**Query Parameters:**
| Parameter | Type | Default | Description |
| --------- | ------- | ------- | ------------------------ |
| `offset` | number | 0 | Pagination offset |
| `limit` | number | 10 | Pagination limit |
| `pinned` | boolean | true | Filter by pinned state |
| `sortBy` | string | name | Sort field |
| `sortOrder` | string | ASC | Sort order ASC or DESC |

**Headers:**

```
pinning-api-key: {pinningApiKey}
pinning-secret-key: {pinningSecretKey}
Content-Type: application/json
```

**Example:**

```bash
curl -X GET "https://api.aiozpin.network/api/files/list?offset=0&limit=10&pinned=true&sortBy=name&sortOrder=ASC" \
  -H "pinning-api-key: your_api_key" \
  -H "pinning-secret-key: your_secret_key" \
  -H "Content-Type: application/json"
```

---

### 8. Unpin File

**Tool Name:** `unpin-file`

**Endpoint:**

```
DELETE /api/files/unpin/{pinId}
```

**Parameters:**
| Parameter | Type | Required | Description |
| --------- | ------ | -------- | --------------- |
| `pinId` | string | Yes | Pin ID to remove |

**Headers:**

```
pinning-api-key: {pinningApiKey}
pinning-secret-key: {pinningSecretKey}
Content-Type: application/json
```

**Example:**

```bash
curl -X DELETE "https://api.aiozpin.network/api/files/unpin/pin123" \
  -H "pinning-api-key: your_api_key" \
  -H "pinning-secret-key: your_secret_key" \
  -H "Content-Type: application/json"
```

---

## Usage and Statistics

### 9. Get History Usage Data

**Tool Name:** `get-history-usage-data`

**Endpoint:**

```
GET /api/usage/history
```

**Query Parameters:**
| Parameter | Type | Default | Description |
| --------- | ------ | ------- | ------------------- |
| `offset` | number | 0 | Pagination offset |
| `limit` | number | 10 | Pagination limit |

**Headers:**

```
pinning-api-key: {pinningApiKey}
pinning-secret-key: {pinningSecretKey}
Content-Type: application/json
```

**Example:**

```bash
curl -X GET "https://api.aiozpin.network/api/usage/history?offset=0&limit=10" \
  -H "pinning-api-key: your_api_key" \
  -H "pinning-secret-key: your_secret_key" \
  -H "Content-Type: application/json"
```

---

### 10. Get Top-up Data

**Tool Name:** `get-top-up`

**Endpoint:**

```
GET /api/usage/topup
```

**Query Parameters:**
| Parameter | Type | Default | Description |
| --------- | ------ | ------- | ------------------- |
| `offset` | number | 0 | Pagination offset |
| `limit` | number | 10 | Pagination limit |

**Headers:**

```
pinning-api-key: {pinningApiKey}
pinning-secret-key: {pinningSecretKey}
Content-Type: application/json
```

**Example:**

```bash
curl -X GET "https://api.aiozpin.network/api/usage/topup?offset=0&limit=10" \
  -H "pinning-api-key: your_api_key" \
  -H "pinning-secret-key: your_secret_key" \
  -H "Content-Type: application/json"
```

---

### 11. Get Monthly Usage Data

**Tool Name:** `get-month-usage-data`

**Endpoint:**

```
GET /api/usage/month
```

**Query Parameters:**
| Parameter | Type | Default | Description |
| --------- | ------ | ------- | ------------------- |
| `offset` | number | 0 | Pagination offset |
| `limit` | number | 10 | Pagination limit |

**Headers:**

```
pinning-api-key: {pinningApiKey}
pinning-secret-key: {pinningSecretKey}
Content-Type: application/json
```

**Example:**

```bash
curl -X GET "https://api.aiozpin.network/api/usage/month?offset=0&limit=10" \
  -H "pinning-api-key: your_api_key" \
  -H "pinning-secret-key: your_secret_key" \
  -H "Content-Type: application/json"
```

---

## Common Response Format

All API responses follow a standard JSON format:

**Success Response:**

```json
{
  "code": 0,
  "message": "success",
  "data": {
    "...": "..."
  }
}
```

**Error Response:**

```json
{
  "code": 1,
  "message": "error description"
}
```

---

## Error Codes

| Code | Meaning        | Description                       |
| ---- | -------------- | --------------------------------- |
| 0    | Success        | Request processed successfully    |
| 1    | Error          | General error occurred            |
| 401  | Unauthorized   | Invalid or missing authentication |
| 404  | Not Found      | Resource not found                |
| 500  | Internal Error | Server internal error             |

---

## Authentication

### JWT Token

- Used for API key management operations
- Include in `Authorization: Bearer {token}` header

### Pinning API Key and Secret

- Used for pinning and usage operations
- Include in `pinning-api-key` and `pinning-secret-key` headers

---

## References

- [AIOZ Pin Documentation](https://aiozpin.network/docs)
- [IPFS Documentation](https://docs.ipfs.io/)
- [Model Context Protocol](https://modelcontextprotocol.io/)
