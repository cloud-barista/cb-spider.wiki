# CB-Spider Docker-based Start Guide

> **CB-Spider** — One unified API to control multiple clouds. This guide shows you how to **run CB-Spider using Docker** without building from source.

---

## Prerequisites

> This guide is based on a **Linux environment** (Ubuntu 24.04 LTS recommended).

- **Docker**: Installed and running (`curl -fsSL https://get.docker.com | sh`)
- **curl** / **jq**: for API verification (`sudo apt install -y curl jq`)

---

## Docker Image Registry

- https://hub.docker.com/r/cloudbaristaorg/cb-spider/tags

## Supported Docker Image Tags

| Tag | Description |
|-----|-------------|
| `0.x.y` (`y = 0`) | Official release (e.g. `0.11.0`) |
| `0.x.y` (`y ≠ 0`) | Pre-release (e.g. `0.11.7`) |
| `latest` | Most recent pre-release |
| `edge` | Built on latest PR merge; newest features, untested |

---

## Step 1: Start CB-Spider Server

### Start with Latest Image

> ⚠️ Set `your-server-ip` to your host machine's IP address (e.g., `1.2.3.4:1024`).  
> ⚠️ **Change the default password before deploying to production!**

```bash
sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  -e SERVER_ADDRESS="your-server-ip:1024" \
  -e SPIDER_USERNAME="admin" -e SPIDER_PASSWORD="your-secure-password" \
  -e MC_INSIGHT_API_TOKEN="c72df1af9b1f0c29" \
  --name cb-spider \
  cloudbaristaorg/cb-spider
```

### Start with a Specific Tag Version

```bash
sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  -e SERVER_ADDRESS="your-server-ip:1024" \
  -e SPIDER_USERNAME="admin" -e SPIDER_PASSWORD="your-secure-password" \
  -e MC_INSIGHT_API_TOKEN="c72df1af9b1f0c29" \
  --name cb-spider \
  cloudbaristaorg/cb-spider:0.12.6
```

### Start with PostgreSQL Meta DB (SPIDER_METADB_URL)

```bash
sudo docker run --rm -p 1024:1024 \
  -e SERVER_ADDRESS="your-server-ip:1024" \
  -e SPIDER_USERNAME="admin" -e SPIDER_PASSWORD="your-secure-password" \
  -e MC_INSIGHT_API_TOKEN="c72df1af9b1f0c29" \
  -e SPIDER_METADB_URL="postgresql://postgres:password123@host.docker.internal:5432/cb_spider" \
  --name cb-spider \
  cloudbaristaorg/cb-spider:0.12.37
```

### Start with PostgreSQL Meta DB (SPIDER_METADB_* Key-value Mode)

```bash
sudo docker run --rm -p 1024:1024 \
  -e SERVER_ADDRESS="your-server-ip:1024" \
  -e SPIDER_USERNAME="admin" -e SPIDER_PASSWORD="your-secure-password" \
  -e MC_INSIGHT_API_TOKEN="c72df1af9b1f0c29" \
  -e SPIDER_METADB_USER="postgres" \
  -e SPIDER_METADB_PASSWORD="password123" \
  -e SPIDER_METADB_ENDPOINT="host.docker.internal:5432" \
  -e SPIDER_METADB_DATABASE="cb_spider" \
  -e SPIDER_METADB_SSLMODE="disable" \
  -e SPIDER_METADB_CONNECT_TIMEOUT="10" \
  --name cb-spider \
  cloudbaristaorg/cb-spider:0.12.38
```

> When `SPIDER_METADB_URL` is set, CB-Spider uses user-managed PostgreSQL as Meta DB.
> In this mode, Spider MetaDB backup scheduler is automatically disabled.
> Use only one mode: URL mode (`SPIDER_METADB_URL`) or key-value mode (`SPIDER_METADB_*`), not both.

### Start with Log Level Configuration

```bash
sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  -e SERVER_ADDRESS="your-server-ip:1024" \
  -e SPIDER_USERNAME="admin" -e SPIDER_PASSWORD="your-secure-password" \
  -e MC_INSIGHT_API_TOKEN="c72df1af9b1f0c29" \
  -e SPIDER_LOG_LEVEL="info" -e SPIDER_HISCALL_LOG_LEVEL="info" \
  --name cb-spider \
  cloudbaristaorg/cb-spider
```

**Log Level Options:**

| Environment Variable | Options |
|---------------------|---------|
| `SPIDER_LOG_LEVEL` | `trace` \| `debug` \| `info` \| `warn/warning` \| `error` \| `fatal` \| `panic` |
| `SPIDER_HISCALL_LOG_LEVEL` | `info` \| `error` |

### Start with Service Address Configuration

```bash
sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  -e SERVER_ADDRESS="your-server-ip:1024" \
  -e SPIDER_USERNAME="admin" -e SPIDER_PASSWORD="your-secure-password" \
  -e MC_INSIGHT_API_TOKEN="c72df1af9b1f0c29" \
  -e SERVICE_ADDRESS="5.6.7.8:1024" \
  --name cb-spider \
  cloudbaristaorg/cb-spider
```

📖 [Server Configuration](CB‐Spider-Server-Configuration) | [Authentication Guide](Authentication-Guide)

---

## Step 2: Verify Server

```bash
curl -sX GET http://{your-server-ip}:1024/spider/readyz
```

```bash
# List all supported cloud providers
curl -sX GET -u admin:your-secure-password \
  http://{your-server-ip}:1024/spider/cloudos | jq '.cloudos'
```

Or open in browser:
```
http://{your-server-ip}:1024/spider/adminweb
```

> Health check endpoints (`/readyz`, `/healthcheck`, `/health`, `/ping`) do not require authentication.  
> All other REST API calls require Basic Auth (e.g. `-u admin:your-secure-password`).

Output includes: `"AWS"`, `"GCP"`, `"AZURE"`, and more.

---

## Managing the Server

### Stop Server

```bash
# Ctrl+C in Terminal 1, or:
sudo docker stop cb-spider
```

### Run in Background

```bash
sudo docker run -d --rm -p 1024:1024 \
  -v ${HOME}/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  -e SERVER_ADDRESS="your-server-ip:1024" \
  -e SPIDER_USERNAME="admin" -e SPIDER_PASSWORD="your-secure-password" \
  -e MC_INSIGHT_API_TOKEN="c72df1af9b1f0c29" \
  --name cb-spider \
  cloudbaristaorg/cb-spider
```

### View Logs

```bash
sudo docker logs -f cb-spider
```

### Reset Metadata

```bash
# Reset all metadata (removes all registered clouds/resources)
sudo docker stop cb-spider && rm -rf ${HOME}/cb-spider/meta_db/*
```

---

## Troubleshooting

| Problem | Cause | Solution |
|---------|-------|----------|
| Server won't start | Missing credentials | Set `SPIDER_USERNAME` and `SPIDER_PASSWORD` as environment variables |
| Container name conflict | Previous container not removed | `sudo docker rm cb-spider` then retry |
| Port conflict | Port 1024 in use | `sudo lsof -i :1024` then stop the conflicting process |

---

## Initialize Meta Info

```bash
# 1. Stop server
sudo docker stop cb-spider

# 2. Remove metadata
rm -rf ${HOME}/cb-spider/meta_db/*

# 3. Start server again
sudo docker run ...
```

---