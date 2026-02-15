# CB-Spider Docker Guide

- **Docker Image Registry**
  - https://hub.docker.com/r/cloudbaristaorg/cb-spider/tags

- **Supported Docker Image Tags**
  - `0.x.y`: Semantic versioning tag (`MAJOR.MINOR.PATCH`).
    - `y = 0` → official release (e.g. `0.11.0`)
    - `y ≠ 0` → pre-release (e.g. `0.11.7`)
  - `latest`: Points to the most recent pre-release (`0.x.y`).
  - `edge`: Built on latest PR merge; newest features, untested.
---

- **Start CB-Spider Server(latest)**

  > ⚠️ You **must** pass `-e API_USERNAME` and `-e API_PASSWORD` for the server to start.  
  > **Change the default password before deploying to production!**

  ```
  sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  -e API_USERNAME="admin" -e API_PASSWORD="change-me-now!" \
  --name cb-spider \
  cloudbaristaorg/cb-spider
  ```

- **Start CB-Spider Server with Custom Credentials**

  ```
  sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  --name cb-spider \
  -e API_USERNAME="myadmin" -e API_PASSWORD="mysecretpassword" \
  cloudbaristaorg/cb-spider
  ```

  > ⚠️ Both `API_USERNAME` and `API_PASSWORD` are required. The server will not start if either is empty.

- **Start CB-Spider Server with the specific Tag Version**
  ```
  sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  -e API_USERNAME="admin" -e API_PASSWORD="change-me-now!" \
  --name cb-spider \
  cloudbaristaorg/cb-spider:0.12.6
  ```

- **Start CB-Spider Server with the Log Level Setup** 
  ```
  sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  -e API_USERNAME="admin" -e API_PASSWORD="change-me-now!" \
  -e SPIDER_LOG_LEVEL="info" -e SPIDER_HISCALL_LOG_LEVEL="info" \
  --name cb-spider \
  cloudbaristaorg/cb-spider
  ```
  - Log Level Options
    ``` 
    * SPIDER_LOG_LEVEL: trace | debug | info | warn/warning | error | fatal | panic
    * SPIDER_HISCALL_LOG_LEVEL: info | error
    ```

- **Start CB-Spider Server with Service Address Configuration**
  - cf) [Service Address Configuration](CB-Spider-Service-Address-Configuration)

  ```
  sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  -e API_USERNAME="admin" -e API_PASSWORD="change-me-now!" \
  -e SERVICE_ADDRESS="1.2.3.4:1024" \
  --name cb-spider \
  cloudbaristaorg/cb-spider
  ```

- **check CB-Spider Server**
  ```
  $ curl -sX GET http://{server}:1024/spider/readyz
      or
  $ curl -sX GET -u admin:change-me-now! http://{server}:1024/spider/cloudos |json_pp
      or
  <Browser> http://{server}:1024/spider/adminweb  (login required)

  ```

  > REST API calls require Basic Auth (e.g. `-u admin:change-me-now!`).  
  > Health check endpoints (`/readyz`, `/healthcheck`, `/health`, `/ping`) do not require authentication.

- **stop CB-Spider Server**
  ```
  Ctl + C
     or
  $ sudo docker stop cb-spider
  ```

- **CB-Spider Configurations**
  - [Server Configuration](CB‐Spider-Server-Configuration)
  - [Log Configuration](CB-Spider-%EC%84%9C%EB%B2%84-%EB%A1%9C%EA%B7%B8%EC%B6%9C%EB%A0%A5-%ED%99%98%EA%B2%BD-%EC%84%A4%EC%A0%95-%EB%B0%A9%EB%B2%95-(Korean))


- **Initialize Meta Info**
  ```
  - stop Server
  - $ rm -rf cb-spider/meta_db/*
  - start Server
  ```

---
- **Using Docker Desktop on macOS?**  
👉 [CB-Spider Quickstart on Docker Desktop (macOS)](CB‐Spider-Quickstart-on-Docker-Desktop-(macOS))
