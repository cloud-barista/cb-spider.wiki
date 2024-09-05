<br>

### [CB-Spider Swagger 정보]
- CB-Spider는 Swagger 기반의 REST API Documentation 제공
  - Swagger Docs: [https://github.com/cloud-barista/cb-spider/tree/master/api](https://github.com/cloud-barista/cb-spider/tree/master/api)
  - Swagger UI: [On Your Local Spider](http://localhost:1024/spider/api) `(http://localhost:1024/spider/api)`
  - Swagger UI: [Without Your Spider](https://cloud-barista.github.io/api?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/master/api/swagger.yaml) `(https://cloud-barista.github.io/api)`

<br>

### [Swagger UI를 이용한 원격 Spider Test Guide]
- **(1) Terminal: Port forwarding 설정**
  ```
  ssh -L 1024:localhost:1024 ubuntu@{Spider_Server_IP}
  ```
- **(2) Browser: http://localhost:1024/spider/api**

<br>

- **(3) Browser(Swagger UI): Spider Test**