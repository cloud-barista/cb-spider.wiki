## WIP
## CB-Spider CLI 도구 spctl 활용 예시
---------

```
* 본 가이드는 CB-Spider CLI 도구 spctl를 이용한 멀티클라우드 제어 장법을 제공한다.
* 본 가이드는 Ubuntu 18.04.5 LTS 또는 Ubuntu 20.04.2 LTS 중심으로 시험 되었다.
```

#### [목 차]

0. [사전 준비](#0-사전-준비)
1. [멀티클라우드 연결 설정 관리](#1-멀티클라우드-연결-설정-관리)
2. [멀티클라우드 인프라 자원 제어](#2-멀티클라우드-인프라-자원-제어)
3. [멀티클라우드 가상머신 라이프사이클 제어](#3-멀티클라우드-가상머신-라이프사이클-제어)

***

### 0. 사전 준비
- ##### 연동 대상 CSP 계정 생성 및 Credential 준비
  - 연동 대상 CSP의 Credential 발급 가이드 참고하여 Credential 정보 준비
    - 가이드: https://github.com/cloud-barista/cb-spider/wiki/How-to-get-CSP-Credentials

- ##### CB-Spider 사용자 기능 및 활용 방법 확인 
  - 사용자 기능 및 활용 가이드 참고
    - 가이드: https://github.com/cloud-barista/cb-spider/wiki/features-and-usages

- ##### Terminal-1: CB-Spider 서버 실행 환경
  - CB-Spider 설치 및 실행 가이드 참고하여 CB-Spider 서버 실행
    - 가이드: https://github.com/cloud-barista/cb-spider/wiki/Quick-Start-Guide

- ##### Terminal-2: CB-Spider CLI 도구 실행 환경 
  - CLI 설치 가이드 참고하여 CLI 설치 및 확인 시험
    - 가이드: https://github.com/cloud-barista/cb-spider/wiki/CLI-Tool-Install-Guide

***

```
이하 Terminal-2에서 실행
```

### 1. 멀티클라우드 연결 설정 관리
#### (1) Cloud Driver 정보 등록 및 관리
- CLI 활용 예시
  - *Register Cloud Driver Info*
    ```
    ./spctl driver create -i json -d \
    '{
      "DriverName":"aws-driver01",
      "ProviderName":"AWS",
      "DriverLibFileName":"aws-driver-v1.0.so"
    }'
    ```
    ※ 등록된 이름 `aws-driver01`을 이용한 재등록은 기존 정보를 업데이트 한다.
  - *List Cloud Driver Info*
    ```
    ./spctl driver list
    ```
    output
      ```
      driver:
      - DriverName: alibaba-driver01
        ProviderName: ALIBABA
        DriverLibFileName: alibaba-driver-v1.0.so
      - DriverName: aws-driver01
        ProviderName: AWS
        DriverLibFileName: aws-driver-v1.0.so
      - DriverName: azure-driver01
        ProviderName: AZURE
        DriverLibFileName: azure-driver-v1.0.so
      - DriverName: cloudit-driver01
        ProviderName: CLOUDIT
        DriverLibFileName: cloudit-driver-v1.0.so
      - DriverName: gcp-driver01
        ProviderName: GCP
        DriverLibFileName: gcp-driver-v1.0.so
      - DriverName: openstack-driver01
        ProviderName: OPENSTACK
        DriverLibFileName: openstack-driver-v1.0.so
      - DriverName: mock-driver01
        ProviderName: MOCK
        DriverLibFileName: mock-driver-v1.0.so
      ```

  - *Get Cloud Driver Info*
    ```
    ./spctl driver get -n azure-driver01
    ```
    output
      ```
      DriverName: azure-driver01
      ProviderName: AZURE
      DriverLibFileName: azure-driver-v1.0.so
      ```

  - *Delete Cloud Driver Info*
    ```
    ./spctl driver delete -n azure-driver01
    ```
    output
      ```
      Result: true
      ```    


#### [이하] WIP

#### (2) Cloud Credential 정보 등록 및 관리
- CLI 활용 예시
  - *Register Cloud Credential Info*

#### (3) Cloud Region/Zone 정보 등록 및 관리
#### (4) Cloud Connection Configuration 정보 등록 및 관리


### 2. 멀티클라우드 인프라 자원 제어
#### (1) VM Image 정보 제공
#### (2) VM Spec 정보 제공
#### (3) VPC/Subnet 생성 및 제어
#### (4) SecurityGroup 생성 및 제어
#### (5) VM KeyPair 생성 및 제어

### 3. 멀티클라우드 가상머신 라이프사이클 제어
#### (1) VM 생성 및 라이프사이클 제어
#### (2) VM 상태 목록 및 정보 조회
#### (3) VM 목록 및 정보 조회
