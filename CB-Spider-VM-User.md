## WIP

- ### CB-Spider VM user : cb-user
- CSP별 VM 기본 사용자 및 cb-user 적용 방법

  | CSP        | VM 기본 사용자          | 비고 | Spider 적용 방법 | 비고 |
  |:-------------:|:-------------:|:-------------:|:-------------:|:-------------:|
  | AWS      | ubuntu 또는 ec2-user 등 | Image에 의존 | Launch시/userdata/cloud-init | 적용완료 |
  | Azure      | azureuser |설정 가능|CSP API 활용/OSProfile|적용 완료|
  | GCP      | ssh 공개키 | 공개키에 계정 추가|공개키에 cb-user 고정|적용 완료|
  | Alibaba | root |CSP 고정| Launch시/userdata/cloud-init | 적용완료 |
  | OpenStack | ubuntu 등|Image에 의존|Launch시/userdata/cloud-init|테스트중|
  | Cloudit | root |sshkey 제공 안함|Launch후/shell script|적용 완료|
  | NCP | root |CSP 고정 |Launch후/shell script|적용 완료|

- WIP
  | CSP        | VM 기본 사용자          | 비고 | Spider 적용 방법 | 비고 |
  |:-------------:|:-------------:|:-------------:|:-------------:|:-------------:|
  | KT Cloud | root |CSP 고정<BR>(기본:Port forwarding log-in) |Launch후/shell script|개발 예정|

    - 관련이슈 : https://github.com/cloud-barista/cb-spider/issues/230

---
## Driver 개발 가이드

### Cloud Driver 적용 방법 우선순위(order:높은순)
1. CSP API 활용(ex. Azure OSProfile)
2. Launch시 적용(ex. AWS userdata) <br>
  (1) cloud-init directive 활용 <br>
  (2) shell scripts 활용
3. Launch후 적용(ex. Azure Run Command) <br>
  (1) cloud-init directive 활용 <br>
  (2) shell scripts 활용

### cb-user Key관련
- StartVM() 인자로 넘겨 받은 Key Name 활용
  - Key Name: KeyPairHandler로 사용자가 생성한 Key 이름
  - Key 자체는 CSP로부터 받아서 처리 또는 Driver에서 관리 중인 Key 활용한 처리

### Error Handling Guide
- Error handling
  - 에러 메시지 출력
    - cblog.error("{CSP}-{VM-Name}:" + "Error adding cb-User to new VM" + ": {CSP 제공 오류 메시지}")
  - return error
  - Driver: 생성한 VM은 별도 처리하지 않음
    - Driver별로 적용 방법 및 CSP에 따라 VM이 생성되어 있을 수도 있고 생성되지 않았을 수도 있음
  - Spider Server: Driver로부터 오류를 리턴 받으면, 대상 VM 삭제 요청 후 오류 메시지 반환 (@todo)


---
#### 참고: cloud-init 지원 CloudOS(CSP) 및 Linux 현황
https://cloudinit.readthedocs.io/en/latest/topics/availability.html <br>

#### 참고: AWS
https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/user-data.html <br>
https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/managing-users.html <br> 
https://aws.amazon.com/ko/premiumsupport/knowledge-center/new-user-accounts-linux-instance/ <br>
https://aws.amazon.com/ko/premiumsupport/knowledge-center/ec2-user-account-cloud-init-user-data/ <br>

#### 참고: Azure
https://docs.microsoft.com/en-us/azure/virtual-machines/linux/create-vm-rest-api <br>
https://docs.microsoft.com/en-us/azure/virtual-machines/linux/run-command <br>
https://docs.microsoft.com/en-us/azure/virtual-machines/linux/using-cloud-init <br>

#### 참고: GCP
https://cloud.google.com/compute/docs/instances/access-overview?hl=ko <br>
#### 참고: Alibaba
#### 참고: OpenStack
#### 참고: Cloudit
#### 참고: NCP
https://guide.ncloud-docs.com/docs/compute-compute-3-1-v2
