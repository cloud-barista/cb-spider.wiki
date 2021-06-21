- #### [Target Spider] https://github.com/cloud-barista/cb-spider/releases/tag/v0.3.15

- #### [Spider Env.] MetaInfo-storetype: NUTSDB, PLUGIN_SW=ON

- #### [Target CSP] AWS, GCP, Azure, Alibaba, CloudIt, OpenStack, Mock

- #### [Target Resources] Image, Spec, VPC/Subnet, SecurityGroup, KeyPair, VM

- #### [Test Tools] Test Scripts with CLI(spctl) 
  - ##### Create VPC/Subnet/SG/KeyPair test: https://github.com/cloud-barista/cb-spider/tree/master/interface/cli-examples/1.prepare-resources.sh
  - ##### Create VM test: https://github.com/cloud-barista/cb-spider/tree/master/interface/cli-examples/3.vm-start.sh
  - ##### VM Login with cb-user Test: ssh login with cb-user to the VM => $whoami => $pwd
  - ##### Delete VM test: https://github.com/cloud-barista/cb-spider/tree/master/interface/cli-examples/7.vm-terminate.sh
  - ##### Delete KeyPair/SG/KeyPair/VPC/Subnet test: https://github.com/cloud-barista/cb-spider/tree/master/interface/cli-examples/8.clear-resources.sh

- #### [Tester/Date] powerkimhub / Jun.21. 2021.

- #### [Test Results] 

  | Provider(CloudOS) | Image Get | Spec Get| VPC/Subnet | Security Group | Key Pair| VM   |
  |:-------------:|:-------------:|:-------------|:-------------|:-------------|:-------------|:-------------|
  | AWS           | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | GCP         | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | Azure           | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | Alibaba       | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | CloudIt     | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | OpenStack       | PASS          | PASS          | PASS          | PASS          | PASS             | PASS          |
  | MOCK | PASS          | PASS          | PASS          | PASS          | PASS             | PASS          |



<br>

#### [Additional Info for tester]
- ##### AWS
```
CONN_CONFIG=aws-oregon-config
IMAGE_NAME=ami-090717c950a5c34d3
SPEC_NAME=t2.micro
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
IMAGE_NAME=Canonical:UbuntuServer:18.04-LTS:latest
SPEC_NAME=Standard_B1ls
```

- #### Alibaba
```
CONN_CONFIG=alibaba-tokyo-config
IMAGE_NAME=ubuntu_18_04_x64_20G_alibase_20200220.vhd
SPEC_NAME=ecs.t5-lc1m2.small
```

- #### CloudIt
  - VPC: Single VPC supported

```
CONN_CONFIG=cloudit-config01
IMAGE_NAME=CentOS-7
SPEC_NAME=small-2
```

- #### OpenStack/Innogrid 
```
CONN_CONFIG=openstack-config01
IMAGE_NAME=Ubuntu18.04_app
SPEC_NAME=m1
```

- #### Mock
  - Except for VM operations.

```
CONN_CONFIG=mock-config01
IMAGE_NAME=mock-vmimage-01
SPEC_NAME=mock-vmspec-01
```