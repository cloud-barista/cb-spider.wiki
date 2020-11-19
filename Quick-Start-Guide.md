============== In my case: Ubuntu 18.04.5 LTS

- **install Go dev-env.**

  ```
  $ sudo apt update
  $ sudo apt install -y make gcc
  $ sudo snap install go --classic
  ```

- **install CB-Spider**
  ```
  $ go get -u -v github.com/cloud-barista/cb-spider
  ```

- **start CB-Spider Server**
  ```
  $ cd go/src/github.com/cloud-barista/cb-spider
  $ source setup.env
  $ cd api-runtime
  $ go run apiserver.go
    <CB-Spider> Multi-Cloud Infrastructure Federation Framework
       - AdminWeb: http://{server}:1024/spider/adminweb
       - REST API: http://{server}:1024/spider
       - grpc://{server}:2048
  ```

- **check CB-Spider Server**
  ```
  <Browser> http://{server}:1024/spider/adminweb
         or
  <Browser> http://{server}:1024/spider
         or
  $ curl -sX GET http://{server}:1024/spider/cloudos |json_pp
  ```

- **stop CB-Spider Server**
  ```
  Ctl + C
  ```

- **참고: 메타 정보 초기화 방법**
  ```
  - cb-spider/cloud-driver-libs/.ssh-*/* 파일 삭제
  - cb-spider/meta_db 경로 삭제 후 서버 재가동
  ```