### [AdminWeb Tool 개발 주안점 및 특징]
#### CSP별 입력 정보 샘플 제공
- Before: Spider 처음 활용시 API별 입력 정보 설정이 어려움
- After: 자원별/CSP별 샘플 정보 자동 제공으로 사용자/개발자 고민 해결

#### CB-Spider 활용 및 CB-Spider 개발 시 자원의 상태 확인 및 관리 등에 활용
- Before: curl 등을 활용한 로그 출력 속에서 눈을 통한 scroll & correctness 확인
- After: GUI 기반 편리한 핀셋 정보 제공 및 자원 관리 가능

#### 망가진 자원 맵핑 관리 기능 제공
- Before: Spider와 각 CSP간의 맵핑 정보 오류 시, Spider 메타정보 초기화 및 CSP 웹콘솔을 활용한 복잡한 삭제 및 관리 필요
- After: 별도의 CSP 콘솔이나 전용 도구 활용 없이 맵핑 정보 관리 가능
- 자원 맵핑 관리 가이드 참고: [`Dangling Resource Management Guide`](https://github.com/cloud-barista/cb-spider/wiki/Dangling-Resource-Management-Guide)

#### 참고
- 시험된 브라우저: Chrome, MS Edge 
---------------

# [CB-Spider AdminWeb 도구 활용 가이드]
## 웹 접속 주소 및 웹 화면 개요

![abminweb_1](https://github.com/user-attachments/assets/9565d98a-84c6-4ccc-8182-0562e1566733)

---------------

## Dashboard

![dashboard](https://github.com/user-attachments/assets/34a8a210-5e03-4edd-903d-a346863f611a)
- 모든 연결 설정 정보(connection)에 대해 리소스, VM, Cluster 등에 대한 정보 확인 / 추가 / 삭제 가능

## 클라우드 연결 설정 정보 관리
![adminweb_credential_intro](https://github.com/user-attachments/assets/24d589fe-f784-44b5-b074-f901b2aca17a)

- #### 단계1: 클라우드 연결 설정에 필요한 연동 클라우드 드라이버 정보, Credential 정보 및 Region/Zone 정보를 등록하고,
- #### 단계2: 단계1에서 등록한 정보들의 조합을 이용하여 간편한 클라우드 연결 설정 정보의 등록 및 관리
- #### `1.Driver` 메뉴: 연동 대상 클라우드 드라이버 정보 관리
  - `Driver Name` : 등록하는 드라이버 정보를 대표하는 이름
  - `Provider Name` : 연동 대상 클라우드 이름
    - 참고: [제공 CloudOS](https://github.com/cloud-barista/cb-spider/blob/master/cloud-driver-libs/cloudos.yaml)
  - `Driver Library` : 대상 CloudOS를 위한 클라우드 연동 드라이버 이름
    - 클라우드 연동 드라이버: 클라우드 공통 인터페이스를 구현한 공유 라이브러리
    - 클라우드 연동 드라이버 공유 라이브러리 위치: $CBSPIDER_ROOT/cloud-driver-libs/*
    - 참고: [클라우드 공통 인터페이스](https://github.com/cloud-barista/cb-spider/tree/master/cloud-control-manager/cloud-driver/interfaces)
  

<br>

-
  - AdminWeb 기반 드라이버 정보 등록 예시
    - **(1) Driver 등록: Mock 선택 => '+' 클릭**
      - Driver Library Name, Driver Name 초기값 자동 설정
 
<br>



![adbminweb_driver](https://github.com/user-attachments/assets/dab5aca5-c2fe-4c57-a9ef-c0be6e82d7c7)

##
<p align="center">
<image src="https://github.com/user-attachments/assets/6349cff4-8e77-4795-ab9e-153851338d55" width=40%>
<br>
<b>[CB-Spider/AdminWeb: Cloud 드라이버 등록 화면]</b>
</p>


<br>

-
  -
    - **(2) Driver 목록 확인**

<p align="center">
<img width=800 src="https://github.com/user-attachments/assets/a43e837a-20f6-4b0c-a91e-7c65ae92557d">
<br>
<b>[CB-Spider/AdminWeb: Cloud 드라이버 목록 화면]</b>
</p>


- #### `1.Credential` 메뉴: 연동 대상 클라우드 Credential 정보 관리
  - `Provider Name` : 연동 대상 클라우드 이름
    - 참고: [제공 CloudOS](https://github.com/cloud-barista/cb-spider/blob/master/cloud-driver-libs/cloudos.yaml)
  - `Credential Info` : 연동 대상 클라우드별 적합한 Credential 정보
    - 연동 대상 클라우드 선택시 적합한 Credential 정보 규격 초기값 제공(CSP별 사용자 Credential 정보로 입력 필요)
  - `Credential Name` : 등록하는 Credential 정보를 대표하는 이름

- #### `1.Region` 메뉴: 연동 대상 클라우드의 Region/Zone 정보 관리
  - `Provider Name` : 연동 대상 클라우드 이름
    - 참고: [제공 CloudOS](https://github.com/cloud-barista/cb-spider/blob/master/cloud-driver-libs/cloudos.yaml)
  - `Region Info` : 연동 대상 클라우드별 적합한 Region 정보
    - 연동 대상 클라우드 선택시 적합한 Region/Zone 정보 규격 제공
  - `Region Name` : 등록하는 Region/Zone 정보를 대표하는 이름

- #### `2.CONNECTION` 메뉴: 연동 대상 클라우드의 드라이버 정보, Credential 정보 및 Region/Zone 정보를 대표하는 연결 설정 정보 관리
  - 연동 대상 클라우드에 대해 사전에 등록한 드라이버 이름, Credential 이름 및 Region 이름들의 조합으로 클라우드 연결 설정 정보를 등록 및 관리
  - `Provider Name` : 연동 대상 클라우드 이름
  - `Driver Name` : 등록한 드라이버 정보 이름
  - `Credential Name` : 등록한 Credential 정보 이름
  - `Region Name` : 등록한 Region 정보 이름
  - `Connection Config Name` : 등록하는 연결설정 정보를 대표하는 이름

---------------

## 대상 클라우드 VM 이미지 및 VM 스펙 정보 제공
- #### 단계1: 등록한 클라우드 연결 설정 정보를 선택하여 대상 클라우드 선택
- #### 단계2: 선택한 대상 클라우드 VM 이미지 또는 VM 스펙 정보 확인
- #### 확인 정보는 대상 클라우드에 VM 생성 요청시 입력 정보로 활용

![image](https://user-images.githubusercontent.com/46367962/106743390-ab7eb200-6661-11eb-9395-d26abe61d7ff.png)

---------------

![image](https://user-images.githubusercontent.com/46367962/106743538-e08b0480-6661-11eb-81f3-33f91c4f0e33.png)

---------------

## 대상 클라우드 자원 및 VM 관리
- #### 단계1: 등록한 클라우드 연결 설정 정보를 선택하여 대상 클라우드 선택
- #### 단계2: 선택한 대상 클라우드 자원 생성 및 관리 (클라우드 자원: VPC/Subnet, Security Group, VM KeyPair)
- #### 단계3: 확인된 VM 이미지, VM 스펙 정보 및 생성한 클라우드 자원을 이용한 VM 생성 및 관리
- #### 자원 생성 흐름 및 의존 관계
  - #### `연결설정 선택` => `VPC/Subnet 생성`
  - #### `연결설정 선택` => `VPC/Subnet 선택` => `Security Group 생성`
  - #### `연결설정 선택` => `VM KeyPair 생성`
  - #### `연결설정 선택` => `VM Image, VM Spec, VPC/Subnet, Security Group 및 VM KeyPair 선택` => `VM 생성`

![image](https://user-images.githubusercontent.com/46367962/106743577-f0a2e400-6661-11eb-9e7a-96d1e5a06dc5.png)

---------------

![image](https://user-images.githubusercontent.com/46367962/106743610-fbf60f80-6661-11eb-8f52-5a7b323dc82f.png)

---------------

![image](https://user-images.githubusercontent.com/46367962/106743661-087a6800-6662-11eb-8899-346299f30195.png)

---------------

## ※ 그외 자원 관리 가이드
- #### Disk(Volume): [AdminWeb Disk Management Guide](AdminWeb-Disk-Management-Guide)
- #### MyImage(Snapshot): [AdminWeb MyImage Management Guide](AdminWeb-MyImage-Management-Guide)
