- #### [Target Spider] https://github.com/cloud-barista/cb-spider/tree/8cc1ca53f517beb7d94359d09b46fb4e3052d0d7

- #### [Spider Env.] MetaInfo-storetype: ETCD, PLUGIN_SW=ON

- #### [Target CSP] AWS, Azure, GCP, Alibaba, OpenStack, Cloudit, Docker

- #### [Target Resources] VPC/Subnet, SecurityGroup, KeyPair, VM, Image(list, get), Spec(list, get)

- #### [Test Tools] Test Scripts with REST API 
  - ##### VPC/SG/KeyPair/VM test: https://github.com/cloud-barista/cb-spider/tree/master/api-runtime/rest-runtime/test/full-test
  - ##### image test: https://github.com/cloud-barista/cb-spider/tree/master/api-runtime/rest-runtime/test/image-test
  - ##### spec test: https://github.com/cloud-barista/cb-spider/tree/master/api-runtime/rest-runtime/test/spec-test

- #### [Tester/Date] powerkimhub / Dec.9. 2020.

- #### [Test Results] 

  | Provider(CloudOS) | Image List/Get | Spec List/Get| VPC/Subnet | Security Group | Key Pair| VM   |
  |:-------------:|:-------------:|:-------------|:-------------|:-------------|:-------------|:-------------|
  | AWS           | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | Azure         | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | GCP           | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | Alibaba       | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | OpenStack     | PASS          | PASS          | PASS          | PASS          | PASS          | PASS          |
  | Cloudit       | PASS          | PASS          | PASS          | PASS          | -             | PASS          |
  | Docker        | PASS          | -             | -             | -             | -             | PASS          |

- #### Additional Info and issues
  - Azure
    - Some resources have beend deleted late. Sometimes It makes problems.
    - Get Image Info List: very late (elapsed: 10m23sec, need to enhance)

  - GCP
    - Fetch VPC Info List: late response, need to enhance
    - Fetch Image Info List: not bad (elapse: 0m17sec)

  - Cloudit
    - VPC: Single VPC supported
    - KeyPair: not supported

  - Docker
    - Only Images and VMs are supported
