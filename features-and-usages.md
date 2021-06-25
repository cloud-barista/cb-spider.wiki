# WIP
***
### [CB-Spider 활용 개요]
***

![image](https://user-images.githubusercontent.com/46367962/118132774-07b05980-b43b-11eb-9377-3b119c8ea777.png)

***

```
그림에서 보는 바와 같이, CB-Spider를 이용하여 멀티클라우드를 활용하는 주요 순서는 다음과 같다.
연결 설정 등록 방법이 다음과 같다. 

    1. 멀티클라우드 연결 설정 관리(Cloud and Credential Info)
    2. 멀티클라우드 컴퓨팅 인프라 자원 제어(Computing Infra Resources)
    3. 멀티클라우드 VM 라이프사이클 제어(VM Lifecycle)
    4. CSP API 호출 이력 정보 수집 및 제공(Byproduct): 본 문서에서는 설명 생략
       ※ CSP:Cloud Service Provider
```

***

### 1. 멀티클라우드 연결 설정 관리(Cloud and Credential Info)
- 대상 클라우드(=CSP)에 연동을 위해 필요한 클라우드 정보 및 접속 정보 등을 등록하여 반복 활용한다. 
- 이 등록 정보를 클라우드 연결 설정(Cloud Connection Configuration) 정보라 한다.
- 클라우드 연결 설정 정보는 CB-Spider 인터페이스를 활용하여 등록/조회/삭제가 가능하다.
- 등록된 이름을 이용한 재등록은 등록된 기존 정보를 업데이트 한다.
- 연결 설정 정보의 등록은 다음 순서로 진행할 수 있다.
  ```
  (1) Cloud Driver 정보 등록
  (2) Cloud Credential 정보 등록
  (3) Cloud Region/Zone 정보 등록
  (4) Cloud Connection Configuration 정보 등록 
  ```
  - Cloud Driver, Credential, Region/Zone 정보의 등록은 순서에 무관하며, 
  - Cloud Connection Configuration 정보 등록은 앞의 3가지 정보를 등록한 후에 등록이 가능하다.

#### (1) Cloud Driver 정보 등록
- CB-Spider는 동적 Plug-in이 가능한 Cloud Driver 기반으로 CSP 연동 대상을 확장 가능한 구조이다. 
- 연동하고자 하는 대상 Cloud를 위해서 개발된 Cloud Driver 정보를 등록한다.
- Cloud Driver 정보는 CB-Spider 인터페이스를 활용하여 등록/조회/삭제가 가능하다.
- 등록된 이름을 이용한 재등록은 등록된 기존 정보를 업데이트 한다.
- 주요 등록 정보는 다음과 같다.
  - Cloud Driver 이름: 예시) "aws-driver01"
  - 대상 클라우드 종류: 예시) "AWS" ([제공 CSP 참고](https://github.com/cloud-barista/cb-spider/wiki/Supported-CloudOS))
  - Cloud Driver 라이브러리 이름: "aws-driver-v1.0.so"
- 인터페이스 활용 예시

#### (2) Cloud Credential 정보 등록
- 연동하고자 하는 대상 Cloud(CSP)의 Cloud Credential 정보를 등록한다.
- Cloud Credential 정보는 CB-Spider 인터페이스를 활용하여 등록/조회/삭제가 가능하다.
- Cloud Credential 정보 조회시 credential 정보 자체는 암호화되어 관리 및 제공된다.
- 등록된 이름을 이용한 재등록은 등록된 기존 정보를 업데이트 한다.
- 주요 등록 정보는 다음과 같다.
  - 클라우드 크리덴셜 이름: 예시) "aws-credential01"
  - 대상 클라우드 종류: 예시) "AWS" ([제공 CSP 참고](https://github.com/cloud-barista/cb-spider/wiki/Supported-CloudOS))
  - 대상 클라우드 크리덴셜 정보: 예시) 
    ```
    [{"Key":"ClientId", "Value":"AKIAZH5OR4XXXXXXXXXX"}, {"Key":"ClientSecret", "Value":"QOumDIA46Hitrv3X6hPerHNXXXXXXXXXXXX"}]
    ```
- 인터페이스 활용 예시

#### (3) Cloud Region/Zone 정보 등록
- 연동하고자 하는 대상 Cloud(CSP)가 제공하는 Region 및 Zone 정보를 등록한다.
- Cloud Region 및 Zone 정보는 CB-Spider 인터페이스를 활용하여 등록/조회/삭제가 가능하다.
- 등록된 이름을 이용한 재등록은 등록된 기존 정보를 업데이트 한다.
- 주요 등록 정보는 다음과 같다.
  - 클라우드 리전 이름: 예시) "aws-ohio"
  - 대상 클라우드 종류: 예시) "AWS" ([제공 CSP 참고](https://github.com/cloud-barista/cb-spider/wiki/Supported-CloudOS))
  - 대상 클라우드 Region/Zone 정보: 예시) 
    ```
    [{"Key":"Region", "Value":"us-east-2"}, {"Key":"Zone", "Value":"us-east-2a"}]
    ```
- 인터페이스 활용 예시

#### (4) Cloud Connection Configuration 정보 등록
- 연동하고자 하는 대상 Cloud(CSP)의 연결 설정 정보를 등록한다.
- Cloud Connection Configuration 정보는 CB-Spider 인터페이스를 활용하여 등록/조회/삭제가 가능하다.
- 등록된 이름을 이용한 재등록은 등록된 기존 정보를 업데이트 한다.
- 주요 등록 정보는 다음과 같다.
  - 클라우드 연결 설정 이름: 예시) "aws-ohio-config"
  - 대상 클라우드 종류: 예시) "AWS" ([제공 CSP 참고](https://github.com/cloud-barista/cb-spider/wiki/Supported-CloudOS))
  - 대상 클라우드를 위해 등록한 드라이버 이름: 예시) aws-driver01
  - 대상 클라우드를 위해 등록한 크리덴셜 이름: 예시) aws-credential01
  - 대상 클라우드를 위해 등록한 리전 이름:     예시) aws-ohio
- 인터페이스 활용 예시


### 2. 멀티클라우드 컴퓨팅 인프라 자원 제어(Computing Infra Resources)
- 멀티클라우드 컴퓨팅 인프라(VM:Virtual Machine) 운영을 위해서 필요한 클라우드 자원을 생성 및 제어 한다.
  - [CB-Spider가 제공하는 통합 제어가 가능한 자원 참고](https://github.com/cloud-barista/cb-spider/wiki/Supported-Compute-Infrastructure-Resources)
- 멀티클라우드 자원을 제어하기 위해서는 위에서 등록한 클라우드 연결 설정(Cloud Connection Configuration) ID를 공통으로 필요하다.
- 멀티클라우드 자원 제어는 CB-Spider 인터페이스를 활용하여 생성/조회/삭제가 가능하다.
- 이미 생성된 이름을 이용한 자원의 생성은 불가능하며, 오류를 반환한다.
- 멀티클라우드 자원 관리는 다음 순서로 진행할 수 있다.
  ```
  (1) VPC/Subnet 생성
  (2) SecurityGroup 생성
  (3) VM KeyPair 생성
  ```
  - SecurityGroup은 VPC 생성 후 생성한 VPC를 대상으로 생성이 가능하다.

------ WIP
### 3. 멀티클라우드 VM 라이프사이클 제어(VM Lifecycle)
- 멀티클라우드 컴퓨팅 인프라(VM:Virtual Machine) 운영을 위해서 필요한 클라우드 자원을 생성 및 제어 한다.
  - [CB-Spider가 제공하는 통합 제어가 가능한 자원 참고](https://github.com/cloud-barista/cb-spider/wiki/Supported-Compute-Infrastructure-Resources)
- 멀티클라우드 자원을 제어하기 위해서는 위에서 등록한 클라우드 연결 설정(Cloud Connection Configuration) ID를 공통으로 필요하다.
- 멀티클라우드 자원 제어는 CB-Spider 인터페이스를 활용하여 생성/조회/삭제가 가능하다.
- 이미 생성된 이름을 이용한 자원의 생성은 불가능하며, 오류를 반환한다.
- 멀티클라우드 자원 관리는 다음 순서로 진행할 수 있다.
  ```
  (1) VM Image 정보 조회
  (2) VM Spec 정보 조회
  ```
  - VM Image 및 VM Spec 정보는 연동 대상 클라우드(CSP)가 제공하는 정보를 활용한다.  
  - Cloud Connection Configuration 정보 등록은 앞의 3가지 정보를 등록한 후에 등록이 가능하다.

