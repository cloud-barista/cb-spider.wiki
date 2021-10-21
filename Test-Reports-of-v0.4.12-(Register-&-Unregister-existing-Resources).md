- #### [Target Spider] https://github.com/cloud-barista/cb-spider/releases/tag/v0.4.12

- #### [Spider Env.] MetaInfo-storetype: NUTSDB, PLUGIN_SW=OFF

- #### [Target CSP] AWS, GCP, Azure, Alibaba, OpenStack 

- #### [Target Resources] VPC/Subnet, SecurityGroup, KeyPair, VM

- #### [Test Steps]
  - Force the target resource to dangling
    - start Spider => Create Res. => stop Spider => delete Metadata => start Spider
  - Scenario-I: Register Resources => Unregister Resources.
  - Scenario-II: Register Resources => Delete Resources.

- #### [Test Tools] Test Scripts with curl(REST API) 
  - ##### https://github.com/cloud-barista/cb-spider/tree/master/api-runtime/rest-runtime/test/register-test

- #### [Tester/Date] powerkimhub / Oct.21. 2021.

- #### [Test Results] 

  | Provider(CloudOS) | Image Get | Spec Get| VPC/Subnet | Security Group | Key Pair| VM   |
  |:-------------:|:-------------:|:-------------|:-------------|:-------------|:-------------|:-------------|
  | AWS           | -| -| PASS          | PASS          | PASS          | PASS          |
  | GCP         | -| -| PASS          | PASS          | PASS          | PASS          |
  | Azure           | -| -| PASS          | PASS          | PASS          | PASS          |
  | Alibaba       | -| -| PASS          | PASS          | PASS          | PASS          |
  | OpenStack       | -| -| PASS          | PASS          | PASS             | PASS          |

  - CloudIt: Temporarily unavailable

<br>

#### [Additional Info for tester]

- #### AWS(ohio)
```
[VPC]
vpc-083ea788789eca5ed

[SG]
sg-0a678b184cfff36e3

[KEY]
keypair-0-c5n7ukaba5oalu4862g0

[VM]
i-00c02fd9f22978552
```

- #### GCP(ohio)
```
[VPC]
vpc-01-c5nb1kaba5obd4ubjrd0

[SG]
sg01-c5nb25iba5obd4ubjre0

[KEY]
keypair-0-c5nb2ciba5obd4ubjreg

[VM]
vm-01-c5nb2i2ba5obd4ubjrf0
```

- #### Azure(northeu)
```
[VPC]
vpc-01-c5n272iba5ofr0fnbcj0

[SG]
sg01-c5n27e2ba5ofr0fnbck0     

[KEY]
keypair-0-c5n27t2ba5ofr0fnbckg

[VM]
vm-01-c5n282aba5ofr0fnbcl0
```

- #### Alibaba(tokyo)
```
[VPC]
vpc-6wey7ks4jxe4u731xgfc5

[SG]
sg-6wei6s8t3ndb6a9t5vlo

[KEY]
keypair-0-c5ns76aba5obb3hiliig

[VM]
i-6webbmkw2gw4mrgjha6p
```

- #### OpenStack(devstack)
```
[VPC]
f7291145-22ac-4ce0-9d25-2ab60e219da0

[SG]
87395a11-55ea-44cb-ab63-f778e2f913d8

[KEY]
keypair-0-c5n8cn2ba5oasri20p3g

[VM]
96ef241f-4681-40de-a54a-23ba5f7e2efe
```