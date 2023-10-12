- ### Supported Computing Infrastructure Resources
  - **Basic Resources**: Public Image, VM Spec, VPC/Subnet, Security Group, VM KeyPair 
  - **VM Infrastructures**: VM, NLB(Network Load Balancer), Disk, MyImage
  - **Container Infrastructures**: PMKS(Provider-Managed K8S)

- ### Supported CloudOS:

  | Provider, CloudOS       | CloudOS Constant          | Cloud Driver Lib. | Etc |
  |:-------------:|:-------------:|:-------------:|:-------------:|
  | Amazon Web Services | AWS | aws-driver-v1.0.so    | |
  | Microsoft Azure | AZURE |  azure-driver-v1.0.so   | |
  | Google Cloud Platform      | GCP      | gcp-driver-v1.0.so   | |
  | Alibaba Cloud | ALIBABA      |  alibaba-driver-v1.0.so  | |
  | Tencent Cloud | TENCENT | tencent-driver-v1.0.so  | |
  | IBM VPC Cloud | IBM| ibmvpc-driver-v1.0.so   | |
  | OpenStack Platform | OPENSTACK     | openstack-driver-v1.0.so  | |
  | Innogrid Cloudit | CLOUDIT | cloudit-driver-v1.0.so    | Deprecated |
  | Docker Platform | DOCKER      | docker-driver-v1.0.so | Container Machine / PoC Level  |

<br> 

- ### Supported CloudOS(private Driver):
  | Provider, CloudOS       | CloudOS Constant          | Etc |
  |:-------------:|:-------------:|:-------------:|
  | NCP Classic Cloud | NCP |    |
  | NCP VPC Cloud | NCPVPC |    |
  | NHN Toast Cloud | NHNCLOUD |    |
  | KT Classic Cloud | KTCLOUD |    |
  | KT VPC Cloud | KTCLOUDVPC |    |

<br>

- ### Supported Emulator and Drivers:
  - Mock Driver: used for testing and getting started guides.
  - Cloud-Twin Driver: The Cloud-Twin used for monitoring test and performance testing(now, private Repos).

<br>

- ### Latest list: https://github.com/cloud-barista/cb-spider/blob/master/cloud-driver-libs/cloudos.yaml
