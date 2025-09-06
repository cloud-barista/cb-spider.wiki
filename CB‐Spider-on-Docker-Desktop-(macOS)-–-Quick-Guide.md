# CB-Spider on Docker Desktop (macOS) – Quick Guide 🐳

**Table of Contents**  
- [Method 1 — Use Docker CLI (`docker run`)](#method-1--use-docker-cli-docker-run)  
- [[Method 2 — Use Docker Compose](#method-2--use-docker-compose)]  
- [[Cleanup](#cleanup) ] 
- [[Notes](#notes)]

> CB-Spider may bind to `127.0.0.1:1024` inside the container, so plain `-p 1024:1024` might not be reachable from the host.  
> This guide pairs CB-Spider with a tiny **socat** sidecar to expose `eth0:1024 → 127.0.0.1:1024` **without changing CB-Spider settings**.

---

## Method 1 — Use Docker CLI (`docker run`)

1) **Run CB-Spider**
```bash
docker run -d --name cb-spider \
  -p 1024:1024 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  cloudbaristaorg/cb-spider:latest
```

2) **Add a socat sidecar** (shares the same network namespace)

```bash
docker run -d --name cb-spider-proxy \
  --network container:cb-spider \
  alpine sh -lc '
    apk add --no-cache socat >/dev/null &&
    IP=$(hostname -i) &&
    exec socat -dd TCP-LISTEN:1024,bind=${IP},fork TCP:127.0.0.1:1024
  '
```

3) **Open the UI / health-check**

```bash
open http://localhost:1024/spider/adminweb          # macOS
# or:
curl http://localhost:1024/spider/readyz
```

---

## Method 2 — Use Docker Compose

1) **Create `docker-compose.yaml`**

```yaml
version: "3.8"

services:
  cb-spider:
    image: cloudbaristaorg/cb-spider:latest
    container_name: cb-spider
    ports:
      - "1024:1024"
    volumes:
      - ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db
    # Optionally also mount setup.env if you use one:
    # - ${HOME}/cloud-barista/cb-spider/setup.env:/root/go/src/github.com/cloud-barista/cb-spider/setup.env:ro

  cb-spider-proxy:
    image: alpine:3.20
    container_name: cb-spider-proxy
    # Share the exact same network namespace as cb-spider
    network_mode: "service:cb-spider"
    depends_on:
      - cb-spider
    command: >
      sh -lc "
        apk add --no-cache socat >/dev/null &&
        IP=$(hostname -i) &&
        exec socat -dd TCP-LISTEN:1024,bind=${IP},fork TCP:127.0.0.1:1024
      "
```

2) **Up & verify**

```bash
docker compose up -d
open http://localhost:1024/spider/adminweb
# or:
curl http://localhost:1024/spider/readyz
```

---

## Cleanup

* **Docker CLI method**

```bash
docker rm -f cb-spider-proxy cb-spider
```

* **Docker Compose method**

```bash
docker compose down
```

---

## Notes

* This setup is **reachable from the host Mac only** via `http://localhost:1024/...`.
* Docker Desktop (macOS) **does not support** `--network host`.
* Troubleshooting proxy:

```bash
docker logs -f cb-spider-proxy
```