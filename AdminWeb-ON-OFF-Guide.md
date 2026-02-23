# AdminWeb ON/OFF Guide

CB-Spider provides the `ADMINWEB` option to selectively enable/disable AdminWeb UI and Swagger UI.

## Configuration Methods

### 1. setup.env File Configuration
```bash
# AdminWeb ON/OFF setting
# default: ON
export ADMINWEB=ON  # or OFF
```

### 2. Docker Runtime Configuration
```bash
# ADMINWEB=ON (default)
sudo docker run --rm -p 1024:1024 \
-v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
-e SPIDER_USERNAME="admin" -e SPIDER_PASSWORD="your-password" \
--name cb-spider \
cloudbaristaorg/cb-spider

# ADMINWEB=OFF
sudo docker run --rm -p 1024:1024 \
-e ADMINWEB=OFF \
-v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
-e SPIDER_USERNAME="admin" -e SPIDER_PASSWORD="your-password" \
--name cb-spider \
cloudbaristaorg/cb-spider
```
