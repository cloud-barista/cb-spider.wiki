- Supported Compute Infrastructure Resources
  - VM Image, VM Spec, VPC/Subnet, SecurityGroup, VM KeyPair, VM
  - NLB(Network Load Balancer, In Alpha Testing), etc.

- Supported CloudOS:

  | Provider, CloudOS       | CloudOS Constant          | Cloud Driver Lib. | Etc |
  |:-------------:|:-------------:|:-------------:|:-------------:|
  | Amazon Web Services | AWS | aws-driver-v1.0.so    | |
  | Microsoft Azure | AZURE |  azure-driver-v1.0.so   | |
  | Google Cloud Platform      | GCP      | gcp-driver-v1.0.so   | |
  | Alibaba Cloud | ALIBABA      |  alibaba-driver-v1.0.so  | |
  | Tencent Cloud | TENCENT | tencent-driver-v1.0.so  | |
  | IBM VPC Cloud | IBM| ibmvpc-driver-v1.0.so   | |
  | OpenStack Platform | OPENSTACK     | openstack-driver-v1.0.so  | |
  | Innogrid Cloudit | CLOUDIT | cloudit-driver-v1.0.so    | |
  | Docker Platform | DOCKER      | docker-driver-v1.0.so | Container Machine / PoC Level  |



  - Latest list: https://github.com/cloud-barista/cb-spider/blob/master/cloud-driver-libs/cloudos.yaml

- Supported Emulator and Drivers:
  - Mock Driver: used for testing and getting started guides.
  - Cloud-Twin Driver: The Cloud-Twin used for monitoring test and performance testing(now, private).

<br> 

- WIP CloudOS:
  | Provider, CloudOS       | CloudOS Constant          | Etc |
  |:-------------:|:-------------:|:-------------:|
  | NCP VPC Cloud | NCPVPC |    |
  | NCP Cloud | NCP |    |
  | NHN Toast Cloud | NHNCLOUD |    |
  | ~~KT Cloud~~ | ~~KTCLOUD~~ |    |
  | KT VPC Cloud | KTVPC |    |



