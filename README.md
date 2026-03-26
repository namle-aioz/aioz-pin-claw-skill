# AIOZ Pin MCP Server Skill for OpenClaw/Clawbot

Tài liệu này hướng dẫn chi tiết cách để OpenClaw (hoặc Clawbot) chạy được skill này khi bạn đã host hệ thống thành công.

---

## 1) Mục tiêu và kiến trúc

Skill này là một thư mục chứa:

- `SKILL.md`: mô tả intent + cách agent nên route sang script nào
- `_meta.json`: metadata phát hành (owner, slug, version, publish time)
- `scripts/*.sh`: lệnh thực thi thực tế gọi AIOZ Pin MCP Server API
- `references/*`: tài liệu tham khảo API

OpenClaw/Clawbot sẽ:

1. Quét thư mục skill
2. Đọc `SKILL.md` để hiểu khi nào dùng skill
3. Dùng script trong `scripts/` để thực thi tác vụ

---

## 2) Điều kiện tiên quyết

### Trên máy host

- Docker + Docker Compose
- Repo skill đã có sẵn mã nguồn
- AIOZ Pin MCP Server đang chạy (Docker hoặc local)

### Trong container OpenClaw

Theo `SKILL.md`, cần đủ binary:

- `bash`
- `curl`
- `jq`

Nếu thiếu, script sẽ lỗi khi chạy.

---

## 3) Cấu trúc thư mục chuẩn của skill

```text
Clawbot-skill-aioz-pin-mcp/
├─ _meta.json
├─ SKILL.md
├─ README.md
├─ references/
│  └─ api_reference.md
└─ scripts/
   ├─ generate_api_key.sh
   ├─ get_list_api_keys.sh
   ├─ delete_api_key.sh
   ├─ pin_files_or_directory.sh
   ├─ pin_by_cid.sh
   ├─ get_pin_details.sh
   ├─ list_pins.sh
   ├─ unpin_file.sh
   ├─ get_history_usage_data.sh
   ├─ get_top_up.sh
   └─ get_month_usage_data.sh
```

---

## 4) Cấu hình AIOZ Pin MCP Server

Trước khi chạy scripts, hãy đảm bảo:

1. **AIOZ Pin MCP Server đang listen** trên địa chỉ và cổng nào (mặc định: `https://api.aiozpin.network/api/`)
2. **Có JWT token** để xác thực cho API key management
3. **Có Pinning API Key và Secret Key** để pin files

---

## 5) Sử dụng scripts

### Ví dụ 1: Tạo API Key mới

```bash
./scripts/generate_api_key.sh "your_jwt_token" "my-api-key" false true false false true true false false
```

### Ví dụ 2: Pin file từ URL

```bash
./scripts/pin_files_or_directory.sh "https://example.com/file.txt" "your_pinning_api_key" "your_pinning_secret_key"
```

### Ví dụ 3: List tất cả pins

```bash
./scripts/list_pins.sh "your_pinning_api_key" "your_pinning_secret_key"
```

### Ví dụ 4: Xem history usage

```bash
./scripts/get_history_usage_data.sh "your_pinning_api_key" "your_pinning_secret_key"
```

---

## 6) Troubleshooting

- **curl: command not found** → Cài đặt curl
- **jq: command not found** → Cài đặt jq
- **Connection refused** → Kiểm tra AIOZ Pin MCP Server có đang chạy hay không
- **401 Unauthorized** → Kiểm tra lại JWT token hoặc API keys

---

## References

- [AIOZ Pin Documentation](https://docs.pin.aioz.io/)
- [AIOZ Pin MCP Server README](../aioz-pin-mcp-server/README.md)
