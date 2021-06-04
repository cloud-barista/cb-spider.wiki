============== In this case: Ubuntu 18.04.5 LTS, Ubuntu 20.04.2 LTS

- **install Go dev-env.**

  ```
  $ sudo apt update
  $ sudo apt install -y make gcc
  $ sudo snap install go --classic
  ```
  
  → one line cmd
  ```
  sudo apt update; sudo apt install -y make gcc; sudo snap install go --classic
  ```

- **install CB-Spider Source**
  ```
  git clone https://github.com/cloud-barista/cb-spider.git $HOME/go/src/github.com/cloud-barista/cb-spider
  ```

- **start CB-Spider Server**
  ```
  $ cd $HOME/go/src/github.com/cloud-barista/cb-spider
  $ source setup.env;source develop.env;
  $ make
  $ cd bin
  $ ./start.sh
    <CB-Spider> Multi-Cloud Infrastructure Federation Framework
       - AdminWeb: http://{server}:1024/spider/adminweb
       - REST API: http://{server}:1024/spider
       - grpc://{server}:2048
  ```

  → one line cmd
  ```
  cd $HOME/go/src/github.com/cloud-barista/cb-spider; source setup.env; source develop.env; make; cd bin; ./start.sh
  ```

- **check the health of CB-Spider Server**
  ```
  <Browser> http://{server}:1024/spider/adminweb
         or
  <Browser> http://{server}:1024/spider
         or
  $ curl -sX GET http://{server}:1024/spider/cloudos |json_pp
  ```

- **stop CB-Spider Server**
  ```
  $ cd bin;
  $ ./stop.sh;
  ```
  or
  ```
  Ctl + C
  ```

- **Server Configurations**
  - [Configurations (Korean)](https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-%EC%84%9C%EB%B2%84-%EC%9A%B4%EC%98%81-%ED%99%98%EA%B2%BD-%EC%84%A4%EC%A0%95-%EB%B0%A9%EB%B2%95-(Korean))

- **Initialize Meta Info**
  ```
  - stop CB-Spider Server
  - $ rm -rf $HOME/go/src/github.com/cloud-barista/cb-spider/cloud-driver-libs/.ssh-*
  - $ rm -rf $HOME/go/src/github.com/cloud-barista/cb-spider/meta_db/*
  - start CB-Spider Server
  ```