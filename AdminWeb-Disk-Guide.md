```
  * AdminWeb은 쉽고 빠른 방법으로 CB-Spider의 기능을 경험해볼 수 있다. 
  * 본 가이드는 AdminWeb을 이용하여 Disk 기능을 활용하는 방법을 기술 한다. 
```

- 본 가이드에서는 Cloud 연결 설정 등록 방법은 생략한다. 
- Cloud 연결 설정 방법은 다음 가이드를 참고한다. 
  - [AdminWeb을 이용한 방법](CB-Spider-AdminWeb-도구-소개-및-활용-가이드(Korean)#클라우드-연결-설정-정보-관리)
  - [curl을 이용한 등록 방법](features-and-usages#1-%EB%A9%80%ED%8B%B0%ED%81%B4%EB%9D%BC%EC%9A%B0%EB%93%9C-%EC%97%B0%EA%B2%B0-%EC%84%A4%EC%A0%95-%EA%B4%80%EB%A6%ACmulti-cloud-connection-configuration-management)
  - [spctl을 이용한 등록 방법](CLI-Examples#1-멀티클라우드-연결-설정-관리)

- 본 가이드는 다음과 같이 2가지 단계로 구성된다.
  - **[준비 단계]** Disk 기능 활용을 위해서 필요한 기본적인 자원을 준비하는 단계
  - **[기능 활용]** Disk 기능을 활용하는 단계

<br>

## [준비 단계]

### 1. Cloud 연결 선택

- Cloud 연결 선택 흐름은 다음과 같다.
  - ① `2.CONNECTION` 메뉴 선택
  - ② 등록한 Cloud 연결 중 원하는 Cloud 연결 선택 (CSP, Credential, Region 등이 선택되는 효과)
  - ③ 현재 선택된 CSP, Region/Zone 정보가 표시됨

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191251497-5beaa645-5fe3-43ee-811e-6ee34c176819.png">
<br>
<b>[CB-Spider/AdminWeb: Cloud 연결 관리 화면]</b>
</p>

### 2. VPC/Subnet 생성

- VPC/Subnet 생성 흐름은 다음과 같다.
  - ① `1.vpc/subnet` 메뉴 선택
  - ② 기본 설정 값으로 VPC/Subnet 생성 요청
  - ③ 요청 결과 생성된 VPS/Subnet 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191256451-14b713d0-accd-4a45-89fb-35a883166eef.png">
<br>
<b>[CB-Spider/AdminWeb: VPC/Subnet 관리 화면]</b>
</p>

### 3. Security Group 생성

- VPC/Subnet 생성 흐름은 다음과 같다.
  - ① `1.1.security group` 메뉴 선택
  - ② 기본 설정 값으로 Security Group(보안 그룹) 생성 요청
  - ③ 요청 결과 생성된 Security Group 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191257310-445ae45c-e132-4eeb-af5a-5334b0eec252.png">
<br>
<b>[CB-Spider/AdminWeb: Security Group 관리 화면]</b>
</p>

