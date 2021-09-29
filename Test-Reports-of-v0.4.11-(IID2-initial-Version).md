- #### [Target Spider] https://github.com/cloud-barista/cb-spider/releases/tag/v0.4.11

- #### [Spider Env.] MetaInfo-storetype: NUTSDB, PLUGIN_SW=OFF

- #### [Target CSP] Mock, AWS, GCP, Azure, Alibaba, ~~CloudIt~~, OpenStack

- #### [Target Resources] VPC/Subnet, SecurityGroup, KeyPair, VM

- #### [Test Tools] Test Scripts with curl(REST API) 
  - ##### From Create to Delete VPC/SG/KeyPair/VM test: https://github.com/cloud-barista/cb-spider/tree/master/api-runtime/rest-runtime/test/full-test/*

- #### [Tester/Date] powerkimhub / Sep.29. 2021.

- #### [Test Results] 

  | Provider(CloudOS) | Image Get | Spec Get| VPC/Subnet | Security Group | Key Pair| VM   |
  |:-------------:|:-------------:|:-------------|:-------------|:-------------|:-------------|:-------------|
  | MOCK | PASS          | PASS          | PASS          | PASS          | PASS             | PASS          |
  | AWS           | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | GCP         | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | Azure           | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | Alibaba       | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | OpenStack       | PASS          | PASS          | PASS          | PASS          | PASS             | PASS          |

  - CloudIt: Temporarily unavailable
  - Find Bug(OpenStack): https://github.com/cloud-barista/cb-spider/issues/473

<br>

#### [Additional Info for tester]
- #### Mock
```
CONN_CONFIG=mock-config01
IMAGE_NAME=mock-vmimage-01
SPEC_NAME=mock-vmspec-01
```

- ##### AWS
```
CONN_CONFIG=aws-ohio-config
IMAGE_NAME=ami-0bbe28eb2173f6167
SPEC_NAME=t3.micro
```

- #### GCP
```
CONN_CONFIG=gcp-ohio-config
IMAGE_NAME=https://www.googleapis.com/compute/v1/projects/ubuntu-os-cloud/global/images/ubuntu-minimal-1804-bionic-v20191024
SPEC_NAME=f1-micro

```

- #### Azure 
```
CONN_CONFIG=azure-northeu-config
IMAGE_NAME=Canonical:UbuntuServer:18.04-LTS:18.04.202109180
SPEC_NAME=Standard_B1ls
```

- #### Alibaba
```
CONN_CONFIG=alibaba-tokyo-config
IMAGE_NAME=ubuntu_18_04_x64_20G_alibase_20200220.vhd
SPEC_NAME=ecs.t5-lc1m2.small
```

- #### OpenStack (Public)
```
CONN_CONFIG=openstack-config01
IMAGE_NAME=ubuntu18.04
SPEC_NAME=DS-Demo
```
