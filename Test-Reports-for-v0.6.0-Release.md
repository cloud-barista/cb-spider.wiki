- #### [Target Spider] https://github.com/cloud-barista/cb-spider/releases/tag/v0.5.12-p1

- #### [Spider Env.] MetaInfo-storetype: NUTSDB, PLUGIN_SW=OFF

- #### [Target CSP] AWS, Azure, GCP, Alibaba, Tencent, IBM, OpenStack, Cloudit 

- #### [Target Resources] VPC/Subnet, SecurityGroup, KeyPair, VM

- #### [Test Tools] Functional Test Scripts with spctl(Go API) 
  - ##### https://github.com/cloud-barista/cb-spider/tree/master/test/functional-test-cli

- #### [Tester/Date] powerkimhub / Jun.27.2022 ~ Jul.5.2022

- #### [Test Results] 
API | AWS | Azure | GCP | Alibaba | Tencent | IBM | OpenStack | Cloudit
-- | :--: | :--: | :--: | :--: | :--: | :--: | :--: | :--:
VPC-Create | O | O | O | O | O | O | O | O
VPC-List | O | O | O | O | O | O | O | O
VPC-Get | O | O | O | O | O | O | O | O
Subnet-Add | O | O | O | O | O | O | O | O
Subnet-Remove | O | O | O | O | O | O | O | O
VPC-Delete | O | O | O | O | O | O | O | O
  |   |   |   |   |   |   |   |  
SG-Create | O | O | O | O | O | O | O | O
SG-List | O | O | O | O | O | O | O | O
SG-Get | O | O | O | O | O | O | O | O
Rule-Add | O | O | O | O | O | O | O | O
Rule-Remove | O | O | O | O | O | O | O | O
SG-Delete | O | O | O | O | O | O | O | O
  |   |   |   |   |   |   |   |  
KeyPair-Create | O | O | O | O | O | O | O | O
KeyPair-List | O | O | O | O | O | O | O | O
KeyPair-Get | O | O | O | O | O | O | O | O
KeyPair-Delete | O | O | O | O | O | O | O | O
  |   |   |   |   |   |   |   |  
VM-Start | O | O | O | O | O | O | O | O
VM-List | O | O | O | O | O | O | O | O
VM-Get | O | O | O | O | O | O | O | O
VM-Suspend | O | O | O | O | O | O | O | O
VM-Resume | O | O | O | O | O | O | O | O
VM-Reboot | O | O | O | O | O | O | O | X(Driver 개선중)
VMStatus-List | O | O | O | O | O | O | O | O
VMStatus-Get | O | O | O | O | O | O | O | O
VM-Terminate | O | O | O | O | O | O | O | O


<br>
<br>

#### [Additional Info for tester]


Test   Env. | AWS | Azure | GCP | Alibaba | Tencent | IBM | OpenStack | Cloudit
-- | -- | -- | -- | -- | -- | -- | -- | --
Region/Zone : <br> VM Image : <br> VM Spec :  | -   aws-oregon-config <br>    - ami-090717c950a5c34d3  <br>   - t2.micro | -   azure-northeu-config <br>    - Canonical:UbuntuServer:18.04-LTS:18.04.202106220  <br>   - Standard_B1ls | -   gcp-iowa-config  <br>   -   https://www.googleapis.com/compute/v1/projects/ubuntu-os-cloud/global/images/ubuntu-1804-bionic-v20220505  <br>   - f1-micro | -alibaba-beijing-config  <br>   - ubuntu_18_04_x64_20G_alibase_20220322.vhd  <br>    - ecs.t5-lc1m2.small | -   tencent-beijing3-config  <br>   - img-pi0ii46r  <br>   - S3.MEDIUM8 | -   ibmvpc-us-east-1-config  <br>   - r014-a044e2f5-dfe1-416c-8990-5dc895352728  <br>   - bx2-2x8 | -   etri new openstack  <br>   - 52208390-9f6c-4907-af90-8be14151f972  <br>   - ds2G | -cloudit-config01  <br>   - ee441331-0872-49c3-886c-1873a6e32e09  <br>   - small-2

