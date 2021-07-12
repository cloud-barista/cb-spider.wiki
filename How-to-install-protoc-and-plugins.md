- Get the URL of the latest `protoc-3.xx.y-linux-x86_64.zip` on https://github.com/protocolbuffers/protobuf/releases .
- Follow these steps
  - Recommendation: Run `go get` commands **outside `cb-spider` directory**. (e.g. `/tmp`)
```shell
wget https://github.com/protocolbuffers/protobuf/releases/download/v3.xx.y/protoc-3.xx.y-linux-x86_64.zip
unzip protoc-3.xx.y-linux-x86_64.zip -d protoc-3.xx.y-linux-x86_64
cd protoc-3.xx.y-linux-x86_64
chmod +x bin/*
sudo cp -rv bin/* /usr/local/bin/
sudo cp -rv include/* /usr/local/include/
sudo ldconfig
go get -u github.com/golang/protobuf/protoc-gen-go
go get github.com/gogo/protobuf/protoc-gen-gofast
go get github.com/gogo/protobuf/protoc-gen-gogofast
go get github.com/gogo/protobuf/protoc-gen-gogofaster
go get github.com/gogo/protobuf/protoc-gen-gogoslick
go env -w GO111MODULE="off"
go get github.com/gogo/protobuf 
go env -w GO111MODULE="on"
```
