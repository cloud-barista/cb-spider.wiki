# CB-Spider Authentication Guide

> **Language**: [English](#) | [한국어](Authentication-Guide.(KR))

This guide describes authentication methods for CB-Spider server configuration and authentication using spctl and curl.

## Server Environment Variables

Configure in the `./setup.env` file:

```bash
export SPIDER_USERNAME=admin
export SPIDER_PASSWORD=your-password
```

> **Note**: Password must be changed to a different value

> Server restart required after changes

---

## CLI (spctl) Authentication

| Method | Usage Example |
|--------|---------------|  
| Environment Variables (Recommended) | `export SPIDER_USERNAME=admin`<br/>`export SPIDER_PASSWORD=your-password`<br/>`./spctl connection list` |
| Command Flags | `./spctl -u admin -p your-password connection list` |

- Command flags have higher priority than environment variables

<br>

## curl Authentication

| Method | Usage Example |
|--------|---------------|  
| `-u` Option | `curl -u admin:your-password http://localhost:1024/spider/connectionconfig` |
| Authorization Header (base64 encoding) | `curl -H 'Authorization: Basic YWRtaW46c2FtcGxl' http://localhost:1024/spider/connectionconfig` |

| Operation | Command | Example |
|-----------|---------|---------|
| Encoding | `echo -n "username:password" \| base64` | `admin:sample` → `YWRtaW46c2FtcGxl` |
| Decoding | `echo "encoded-value" \| base64 -d` | `YWRtaW46c2FtcGxl` → `admin:sample` |

---