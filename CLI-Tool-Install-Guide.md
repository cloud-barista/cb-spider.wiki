## CB-Spider CLI spctl Install Guide
---------

```
* 본 가이드는 CB-Spider CLI 도구 spctl의 설치 방법을 제공한다.
* 본 가이드는 Ubuntu 20.04.2 LTS 또는 Ubuntu 22.04.2 LTS 중심으로 시험 되었다.
```

- ##### ※ CB-Spider CLI spctl Documentations
  - ##### [CB-Spider CLI Install Guide](CLI-Tool-Install-Guide) ············· (현재 문서)
  - ##### [CB-Spider CLI Specifications](spctl-specs) 
  - ##### [CB-Spider CLI User Guide](spctl-user-guide)

***

#### 1. 서버 가동
- CB-Spider Quick Guide 참고하여 서버 가동
  - 소스 기반 실행: https://github.com/cloud-barista/cb-spider/wiki/Quick-Start-Guide

#### 2. CLI 빌드
  ```
  cd $CBSPIDER_ROOT/cli; make;
  ```

#### 3. CLI 실행
  ```
  cd $CBSPIDER_ROOT/cli; ./spctl;
  ```

#### 4. CLI 활용
- spctl 설치 위치로 이동
  ```
  cd $CBSPIDER_ROOT/cli;
  ```

- help 출력(-h, --help 또는 무옵션 가능)
  ```
  ./spctl
  ``` 
- 서브명령어 help 출력
  ```
  ./spctl vpc -h
  ``` 
- 서버점검
  ```
  ./spctl check-readyz health
  ```
  ```
  {
    "message": "CB-Spider is ready"
  }
  ```
- 연동 가능한 CSP 목록 출력
  ```
  ./spctl cloudos list
  ```
  ```
  {
    "cloudos": [
      "AWS",
      "AZURE",
      "GCP",
      "ALIBABA",
      "TENCENT",
      "IBM",
      "OPENSTACK",
      "NCP",
      "NCPVPC",
      "NHNCLOUD",
      "KTCLOUD",
      "KTCLOUDVPC",
      "MOCK"
    ]
  }
  ```
- 등록한 클라우드 연결 설정 목록 출력
  ```
  ./spctl connection list
  ```
  ```
  {
    "connectionconfig": [
      {
        "ConfigName": "aws-ap-northeast-2_ap-northeast-2a-credential-gyd",
        "CredentialName": "aws-credential-gyd",
        "DriverName": "aws-driver-v1.0",
        "ProviderName": "AWS",
        "RegionName": "aws_ap-northeast-2_ap-northeast-2a"
      },
      {
        "ConfigName": "gcp-asia-south2_asia-south2-a-credential-dbt",
        "CredentialName": "gcp-credential-dbt",
        "DriverName": "gcp-driver-v1.0",
        "ProviderName": "GCP",
        "RegionName": "gcp_asia-south2_asia-south2-a"
      },
      ...
  ```