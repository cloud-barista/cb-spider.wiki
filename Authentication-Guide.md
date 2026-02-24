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

| Method | Description | Usage Example |
|--------|-------------|---------------|  
| Environment Variables (Recommended) | Set environment variables for easy use | `export SPIDER_USERNAME=admin`<br/>`export SPIDER_PASSWORD=your-password`<br/>`./spctl connection list` |
| Command Flags | Pass credentials directly in command | `./spctl -u admin -p your-password connection list` |

- Command flags have higher priority than environment variables

<br>

## curl Authentication

| Method | Description | Usage Example |
|--------|-------------|---------------|  
| `-u` Option | Pass credentials directly | `curl -u admin:your-password http://localhost:1024/spider/connectionconfig` |
| Authorization Header | Pass Base64 encoded credentials in header | `curl -H 'Authorization: Basic YWRtaW46c2FtcGxl' http://localhost:1024/spider/connectionconfig` |

| Operation | Command | Example |
|-----------|---------|---------|
| Encoding | `echo -n "username:password" \| base64` | `admin:sample` → `YWRtaW46c2FtcGxl` |
| Decoding | `echo "encoded-value" \| base64 -d` | `YWRtaW46c2FtcGxl` → `admin:sample` |
<br>

## AdminWeb Authentication

| Method | Usage Example |
|--------|---------------|  
| Web Browser Login | Access <a href="http://localhost:1024/spider/adminweb" target="_blank">http://localhost:1024/spider/adminweb</a> and login |

#### Session Management

- Session Validity: 4 hours (Sliding Expiry)
- Logout: Immediate session deletion
- Server Restart: All sessions destroyed
---