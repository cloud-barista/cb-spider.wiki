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

  ```
  sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  --name cb-spider \
  cloudbaristaorg/cb-spider
  ```
  ```
  sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  --name cb-spider \
  cloudbaristaorg/cb-spider:latest
  ```

- **Start CB-Spider Server with Authorization Mode**

  ```
  sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  --name cb-spider \
  -e API_USERNAME="default" -e API_PASSWORD="default" \
  cloudbaristaorg/cb-spider
  ```

- **Start CB-Spider Server with the specific Tag Version**
  ```
  sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  --name cb-spider \
  cloudbaristaorg/cb-spider:0.11.7
  ```

- **Start CB-Spider Server with the Log Level Setup** 
  ```
  sudo docker run --rm -p 1024:1024 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  --name cb-spider \
  -e SPIDER_LOG_LEVEL="info" -e SPIDER_HISCALL_LOG_LEVEL="info" \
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
  sudo docker run -e SERVICE_ADDRESS="1.2.3.4:1024" --rm -p 1024:1024 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  --name cb-spider \
  cloudbaristaorg/cb-spider
  ```

- **check CB-Spider Server**
  ```
  $ curl -sX GET http://{server}:1024/spider/readyz
      or
  $ curl -sX GET http://{server}:1024/spider/cloudos |json_pp
      or
  <Browser> http://{server}:1024/spider
      or
  <Browser> http://{server}:1024/spider/adminweb

  ```

- **stop CB-Spider Server**
  ```
  Ctl + C
     or
  $ sudo docker stop cb-spider
  ```

- **CB-Spider Configurations**
  - [Server Configuration](https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-%EC%84%9C%EB%B2%84-%ED%99%98%EA%B2%BD%EB%B3%80%EC%88%98-%EC%84%A4%EC%A0%95-%EB%B0%A9%EB%B2%95-(Korean))
  - [Log Configuration](https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-%EC%84%9C%EB%B2%84-%EB%A1%9C%EA%B7%B8%EC%B6%9C%EB%A0%A5-%ED%99%98%EA%B2%BD-%EC%84%A4%EC%A0%95-%EB%B0%A9%EB%B2%95-(Korean))


- **Initialize Meta Info**
  ```
  - stop Server
  - $ rm -rf cb-spider/meta_db/*
  - start Server
  ```

---
- **Using Docker Desktop on macOS?**  
👉 [CB-Spider Quickstart on Docker Desktop (macOS)](CB‐Spider-Quickstart-on-Docker-Desktop-(macOS))