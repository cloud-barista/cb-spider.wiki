## WIP

- ### CB-Spider VM user : cb-user
- CSP별 VM 기본 사용자 및 cb-user 적용 방법

  | CSP        | VM 기본 사용자          | 비고 | 적용 방법 | 비고 |
  |:-------------:|:-------------:|:-------------:|:-------------:|:-------------:|
  | AWS      | ubuntu 또는 ec2-user 등 | Image에 의존 | Launch시/userdata/cloud-init | WIP(작성 예시임) |
  | Azure      | ||CSP API 활용/OSProfile|적용완료|
  | GCP      | |||적용완료|
  | Alibaba | root |CSP 고정|||
  | OpenStack | ubuntu 등|Image에 의존|||
  | Cloudit | root |sshkey 제공 안함|||
  | NCP | ||||

    - 관련이슈:https://github.com/cloud-barista/cb-spider/issues/230

---
### Cloud Driver 적용 방법 우선순위
1. CSP API 활용(ex. Azure OSProfile)
2. Launch시 적용(ex. AWS userdata) <br>
  (1) cloud-init directive 활용 <br>
  (2) shell scripts 활용
3. Launch후 적용(ex. Azure Run Command) <br>
  (1) cloud-init directive 활용 <br>
  (2) shell scripts 활용

---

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
#### 참고: Alibaba
#### 참고: OpenStack
#### 참고: Cloudit
#### 참고: NCP
