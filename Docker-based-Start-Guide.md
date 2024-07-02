- **Docker Image Registry**
  - https://hub.docker.com/r/cloudbaristaorg/cb-spider/tags

- **Supported Tag Types**
  - `latest`: Tag for the latest stable and pre-release versions.
  - `0.8.21`: Semantic versioning tag for releases.
  - `edge`: Tag for Merged PRs.

---

- **Start CB-Spider Server(latest)**

  ```
  sudo docker run --rm -p 1024:1024 -p 2048:2048 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  --name cb-spider \
  cloudbaristaorg/cb-spider
  ```
  ```
  sudo docker run --rm -p 1024:1024 -p 2048:2048 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  --name cb-spider \
  cloudbaristaorg/cb-spider:latest
  ```

- **Start CB-Spider Server with Authorization Mode**

  ```
  sudo docker run --rm -p 1024:1024 -p 2048:2048 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  --name cb-spider \
  -e API_USERNAME="default" -e API_PASSWORD="default" \
  cloudbaristaorg/cb-spider:0.8.19
  ```

- **Start CB-Spider Server with the specific Tag Version**
  ```
  sudo docker run --rm -p 1024:1024 -p 2048:2048 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  --name cb-spider \
  cloudbaristaorg/cb-spider:0.7.0
  ```

- **Start CB-Spider Server with the Log Level Setup** 
  ```
  sudo docker run --rm -p 1024:1024 -p 2048:2048 \
  -v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
  --name cb-spider \
  -e SPIDER_LOG_LEVEL="error" -e SPIDER_HISCALL_LOG_LEVEL="error" \
  cloudbaristaorg/cb-spider:0.8.14
  ```
  - Log Level Options
    ``` 
    * SPIDER_LOG_LEVEL: trace | debug | info | warn/warning | error | fatal | panic
    * SPIDER_HISCALL_LOG_LEVEL: info | error
    ```

- **Start CB-Spider Server with Service Address Configuration**
  - cf) [Service Address Configuration](CB-Spider-Service-Address-Configuration)

  ```
  sudo docker run -e SERVICE_ADDRESS="1.2.3.4:1024" --rm -p 1024:1024 -p 2048:2048 \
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

- **Server Configurations**
  - [Configurations (Korean)](https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-%EC%84%9C%EB%B2%84-%EC%9A%B4%EC%98%81-%ED%99%98%EA%B2%BD-%EC%84%A4%EC%A0%95-%EB%B0%A9%EB%B2%95-(Korean))

- **Initialize Meta Info**
  ```
  - stop Server
  - $ rm -rf cb-spider/meta_db/*
  - start Server
  ```