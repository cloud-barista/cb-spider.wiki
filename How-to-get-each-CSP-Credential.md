### [CB-Spider 활용 개요]
***

![image](https://user-images.githubusercontent.com/46367962/118132774-07b05980-b43b-11eb-9377-3b119c8ea777.png)

***

### [CSP별 Credential 획득 가이드]

```
위 그림에서 보는 바와 같이,
CB-Spider를 이용한 멀티클라우드 제어를 위해서는 가장 먼저 연동 대상 CSP의 Credential 정보를 준비해야 한다.
Credential 정보를 얻는 방법 또한 CSP별로 상이하며, 주요 CSP의 Credential 정보를 획득하는 방법이 다음과 같다. 
```

#### AWS
- AWS Guide 참고하여: https://docs.aws.amazon.com/ko_kr/sdk-for-go/v1/developer-guide/setting-up.html
  - Web Console에서 .csv 파일 다운로드

#### Azure
- Azure Guide 참고하여: https://docs.microsoft.com/en-us/azure/developer/go/azure-sdk-authorization#use-file-based-authentication
  - az cli 이용한 azure.auth 파일 생성

#### GCP
- GCP Guide 참고하여: https://cloud.google.com/iam/docs/creating-managing-service-account-keys
  - Web Console에서 서비스 계정 키 JSON 파일 다운로드

#### Alibaba
- Alibaba Web Console Login 
  - Enterprise(우측상단)) => Permission Management => Users(좌측메뉴) => 기존 User 선택 => Create AccessKey => Download CSV File
  - Enterprise(우측상단)) => Permission Management => Users(좌측메뉴) => 'Create User'(우측버튼) => user 생성 => Download CSV File

#### OpenStack
- OpenStack Web Console Login 
  - Project -> API Access -> View Credentials
