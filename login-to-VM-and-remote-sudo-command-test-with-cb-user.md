- #### [Target Spider] https://github.com/cloud-barista/cb-spider/releases/tag/v0.3.9

- #### [Spider Env.] MetaInfo-storetype: NUTSDB, PLUGIN_SW=OFF

- #### [Target CSP] AWS, Azure, GCP, OpenStack, Alibaba
  - NCP, Cloudit: driver 수준 시험 완료.

- #### [Test Tools] 
  - ##### Test Scripts with REST API:  
    - https://github.com/cloud-barista/cb-spider/tree/master/api-runtime/rest-runtime/test/99.only-vm-create-test
    - https://github.com/cloud-barista/cb-spider/tree/master/api-runtime/rest-runtime/test/99.only-vm-delete-test

- #### [Tester/Date] powerkimhub / May.09. 2021.

- #### [시험 결과] 
  - AWS: Pass
	```
	cb-user@ip-192-168-1-50:~$ pwd
	/home/cb-user
	cb-user@ip-192-168-1-50:~$ groups
	cb-user sudo
	```

  - Azure: Pass
	```
	cb-user@azure-northeu-config-vm-01:~$ pwd
	/home/cb-user
	cb-user@azure-northeu-config-vm-01:~$ groups
	cb-user adm dialout cdrom floppy sudo audio dip video plugdev lxd netdev
	```

  - GCP: Pass
	```
	cb-user@gcp-ohio-config-vm-01:~$ pwd
	/home/cb-user
	cb-user@gcp-ohio-config-vm-01:~$ groups
	cb-user adm dialout cdrom floppy audio dip video plugdev lxd netdev ubuntu google-sudoers
	```

  - Alibaba: Pass
	```
	cb-user@iZ6we6h999i4ql8evei4sxZ:$ pwd
	/home/cb-user
	cb-user@iZ6we6h999i4ql8evei4sxZ:$ groups
	cb-user
	```

  - OpenStack(ETRI): Pass
	```
	cb-user@vm-01:~$ pwd
	/home/cb-user
	cb-user@vm-01:~$ groups
	cb-user sudo
	```

  - Cloudit / NCP: 생략 (Driver Layer 시험 결과로 대체)


- #### [시험 고찰] 
  - cb-user 생성 처리 중 오류 발생시 에러 처리에 미흡함이 있음.
    - cf) https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-VM-User#error-handling-guide

