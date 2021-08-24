- #### [Target Spider] https://github.com/cloud-barista/cb-spider/releases/tag/v0.3.19

- #### [Spider Env.] MetaInfo-storetype: NUTSDB, PLUGIN_SW=OFF on WIP

- #### [Target CSP] AWS

- #### [Target Resources] Image, Spec, VPC/Subnet, SecurityGroup, KeyPair, VM

- #### [Test Tools] Test Scripts with curl(REST API)
  - ##### Cloud Connection mgmt test: https://github.com/cloud-barista/cb-spider/blob/master/api-runtime/rest-runtime/test/connect-config/1.aws-conn-config-for-gateway.sh
  - #### Image List test: https://github.com/cloud-barista/cb-spider/blob/master/api-runtime/rest-runtime/test/image-test/1.aws-list-test-for-gateway.sh
  - #### Image Get test: https://github.com/cloud-barista/cb-spider/blob/master/api-runtime/rest-runtime/test/image-test/1.aws-list-test-for-gateway.sh
  - #### VM Spec List test: https://github.com/cloud-barista/cb-spider/blob/master/api-runtime/rest-runtime/test/spec-test/1.aws-list-test-for-gateway.sh
  - #### VM spec Get test: https://github.com/cloud-barista/cb-spider/blob/master/api-runtime/rest-runtime/test/spec-test/1.aws-list-test-for-gateway.sh
  - ##### VPC/Subnet/SG/KeyPair/VM mgmt test: https://github.com/cloud-barista/cb-spider/blob/master/api-runtime/rest-runtime/test/full-test/1.aws-test-gateway.sh

- #### [Tester/Date] powerkimhub / Aug.24. 2021.

- #### [Test Results] 
  - Provider(CloudOS) : AWS 

  | Resources \ Features| Create | List | Get | Delete | Suspend | Resume | Reboot | List Status | Get Status |
  |:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|
  | VM Image | - | O | O | - | - | - | - | - | - |
  | VM Spec | - | O | O | - | - | - | - | - | - |
  | VPC/Subnet | O | O | O | O | - | - | - | - | - |
  | SecurityGroup | O | O | O | O | - | - | - | - | - |
  | VM KeyPair | O | O | O | O | - | - | - | - | - |
  | VM | O | O | O | O | O | O | O | O | O |


<br>

#### [Additional Info for tester]
- ##### AWS
```
CONN_CONFIG=aaws-ohio-config
IMAGE_NAME=ami-0bbe28eb2173f6167
SPEC_NAME=t3.micro
```
