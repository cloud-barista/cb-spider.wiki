============== In this case: Big Sur 11.5.2

- [ ] **basic reference**
  - [Docker-based Start Guide](Docker-based-Start-Guide)

- [ ] **prerequisites**
- install Docker Desktop
  - https://docs.docker.com/desktop/mac/install/
- run Docker Desktop
  - `command+space`(spotlight)에서 Docker 실행
  - 또는, `launchpad`에서 Docker 실행


- [ ] **check docker environment**
  - $ docker version


- [ ] start CB-Spider server

	```
	sudo docker run -e SERVICE_ADDRESS="localhost:1024" --rm -p 1024:1024 -p 2048:2048 \
	-v ${HOME}/cloud-barista/cb-spider/meta_db:/root/go/src/github.com/cloud-barista/cb-spider/meta_db \
	--name cb-spider \
	cloudbaristaorg/cb-spider
	```

- [ ] connect AdminWeb
  - In your Browser: http://localhost:1024/spider/adminweb
