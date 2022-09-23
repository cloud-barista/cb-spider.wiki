```
  * AdminWeb은 쉽고 빠른 방법으로 CB-Spider의 기능을 경험해볼 수 있다. 
  * 본 가이드는 AdminWeb을 이용하여 Disk 기능을 활용하는 방법을 기술 한다. 
  * 읽기 참고: 그림 글씨가 작을 경우, 마우스 우클릭 -> '새탭에서 이미지 열기(Open image in new tab)'
```

- 본 가이드에서는 Cloud 연결 설정 등록 방법은 생략한다. 
- Cloud 연결 설정 방법은 다음 가이드를 참고한다. 
  - [AdminWeb을 이용한 방법](CB-Spider-AdminWeb-도구-소개-및-활용-가이드(Korean)#클라우드-연결-설정-정보-관리)
  - [curl을 이용한 등록 방법](features-and-usages#1-%EB%A9%80%ED%8B%B0%ED%81%B4%EB%9D%BC%EC%9A%B0%EB%93%9C-%EC%97%B0%EA%B2%B0-%EC%84%A4%EC%A0%95-%EA%B4%80%EB%A6%ACmulti-cloud-connection-configuration-management)
  - [spctl을 이용한 등록 방법](CLI-Examples#1-멀티클라우드-연결-설정-관리)

- CB-Spider Disk 관리 개요는 다음을 참고한다.
  - [Disk Management Overview](Disk-and-Driver-API)


- 본 가이드는 다음과 같이 3가지 단계로 구성된다.
  - **[준비 단계]** Disk 기능 활용을 위해서 필요한 자원들을 준비하는 단계
  - **[기능 활용]** Disk 기능을 활용하는 단계
  - **[마무리 단계]** Disk 기능 활용을 위해서 생성한 자원들을 삭제하는 단계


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

- Security Group(보안 그룹) 생성 흐름은 다음과 같다.
  - ① `1.1.security group` 메뉴 선택
  - ② 기본 설정 값으로 Security Group 생성 요청
  - ③ 요청 결과 생성된 Security Group 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191257310-445ae45c-e132-4eeb-af5a-5334b0eec252.png">
<br>
<b>[CB-Spider/AdminWeb: Security Group 관리 화면]</b>
</p>

### 4. VM KeyPair 생성

- VM KeyPair 생성 흐름은 다음과 같다.
  - ① `1.keypair` 메뉴 선택
  - ② 기본 설정 값으로 VM KeyPair 생성 요청
  - ③ 요청 결과 생성된 VM KeyPair 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191259534-cfa61d6e-15f9-4a7b-8ccc-50513f0d3cde.png">
<br>
<b>[CB-Spider/AdminWeb: VM KeyPair 관리 화면]</b>
</p>

### 5. VM 2개 생성

- 첫번째 VM vm-01 생성 흐름은 다음과 같다.
  - ① `2.VM` 메뉴 선택
  - ② 기본 설정 값으로 VM 생성 요청
  - ③ 요청 결과 생성된 VM 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191263284-f54fa0a2-a8c3-41cf-b7f2-b53f04e9e3a1.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면-1]</b>
</p>

- 두번째 VM vm-02 생성 흐름은 다음과 같다.
  - ① `2.VM` 메뉴 선택
  - ② VM 이름을 `vm-02`로 설정 
  - ③ 그 외 기본 설정 값으로 VM 생성 요청
  - ④ 요청 결과 생성된 VM `vm-02` 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191263390-67f5e121-6c77-4562-a1d2-8d114b2c9030.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면-2]</b>
</p>


<br>

## [기능 활용]

### 1. default(기본) Disk 생성 기능

- default Disk 생성 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② 기본 설정 값으로 Disk 생성 요청
  - ③ 요청 결과 생성된 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191264507-333d320f-29c0-4f7a-8662-54d86acf3947.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>


### 2. Disk 생성 기능(Case-1)

- Disk 생성 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② `Disk Type` 선택 (대상 CSP별로 다름)
  - ③ `Disk Size` 입력 (표시된 Size 범위 참고)
    - (Size 범위 표시: ./cloud-driver-libs/cloudos_meta.yaml 설정 존재시)
  - ④ 설정 값으로 Disk 생성 요청
  - ⑤ 요청 결과 생성된 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191880299-843fde1d-67a5-4eb3-a03f-de1d0c8d7267.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>


### 3. Disk 생성 기능(Case-2)

- Disk 생성 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② `Disk Name`입력 (spider-disk-02)
  - ③ `Disk Type` 선택 (대상 CSP별로 다름)
  - ④ `Disk Size` 입력 (표시된 Size 범위 참고)
    - (Size 범위 표시: ./cloud-driver-libs/cloudos_meta.yaml 설정 존재시)
  - ⑤ 설정 값으로 Disk 생성 요청
  - ⑥ 요청 결과 생성된 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191880640-2ab61101-d615-4da2-b66b-5206f0c10f08.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>


### 4. Disk Attach 기능(Disk 관리 기반 요청)

- Disk Attach 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② `VM Name`선택 (vm-02)
  - ③ Disk Attach 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191881780-ad566422-5e27-4305-982b-33250f4bb5ca.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과(1): Attach된 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191881087-c064e536-5a02-4223-8f6c-b5a775fedcc5.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과(2): Attach된 VM 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191881206-b58ee2a2-3e2c-4660-ad47-939866104eb3.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>


### 5. Disk Attach 기능(VM 관리 기반 요청)

- Disk Attach 흐름은 다음과 같다.
  - ① `2.VM` 메뉴 선택
  - ② `VM Name` 입력 (vm-03)
  - ③ `Disk Name` 선택 (spider-disk-02)
  - ④ VM 생성 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191881861-5bb03273-a1b1-4534-bdb8-2b6abfd330d9.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>

  - 요청 결과: Attach된 VM 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191881998-99adc437-4b4e-4566-9a65-c1c00a506b7e.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>


### 6. Disk Size Up 기능

- Disk Size Up 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② `Disk Size` 입력 (증가만 가능)
  - ③ Disk `Size Up` 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191893061-bb03bbb2-89e4-4f35-8897-8471438f6d76.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과: Size Up된 VM의 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191893155-60d52beb-8df3-43cb-936f-729c1cbf4b35.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>


### 7. Disk Detach 기능

- Disk Detach 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② spider-disk-01의 'Detach' 요청
  - ③ spider-disk-02의 'Detach' 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191884893-c5b6f4d1-083b-4fd1-903f-72ae15cd5085.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과: Detach된 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191884968-aab7b86e-06ee-4403-883b-cdd854407381.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>


### 8. Disk 삭제 기능

- Disk 삭제 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② Disk 전체 선택
  - ③ 전체 Disk 삭제 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191884893-c5b6f4d1-083b-4fd1-903f-72ae15cd5085.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 삭제 요청 결과 빈 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/191884968-aab7b86e-06ee-4403-883b-cdd854407381.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

<br>

## [마무리 단계]

### 자원 삭제

- Disk 기능 활용을 위해서 생성했던 자원들을 다음 순으로 삭제한다.
- VM 삭제 => VM KeyPair 삭제 => Security Group 삭제 => VPC/Subnet 삭제
- 각 자원의 삭제 세부 절차 생략

