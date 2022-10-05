```
  * AdminWeb은 쉽고 빠른 방법으로 CB-Spider의 기능을 경험해볼 수 있다. 
  * 본 가이드는 AdminWeb을 이용하여 MyImage 기능을 활용하는 방법을 기술 한다. 
  * 읽기 참고: 그림 글씨가 작을 경우, 마우스 우클릭 -> '새탭에서 이미지 열기(Open image in new tab)'
```

- 본 가이드에서는 Cloud 연결 설정 등록 방법은 생략한다. 
- Cloud 연결 설정 방법은 다음 가이드를 참고한다. 
  - [AdminWeb을 이용한 방법](CB-Spider-AdminWeb-도구-소개-및-활용-가이드(Korean)#클라우드-연결-설정-정보-관리)
  - [curl을 이용한 등록 방법](features-and-usages#1-%EB%A9%80%ED%8B%B0%ED%81%B4%EB%9D%BC%EC%9A%B0%EB%93%9C-%EC%97%B0%EA%B2%B0-%EC%84%A4%EC%A0%95-%EA%B4%80%EB%A6%ACmulti-cloud-connection-configuration-management)
  - [spctl을 이용한 등록 방법](CLI-Examples#1-멀티클라우드-연결-설정-관리)

- CB-Spider MyImage 관리 개요는 다음을 참고한다.
  - [MyImage Management Overview](MyImage-and-Driver-API)


- 본 가이드는 다음과 같이 3가지 단계로 구성된다.
  - **[준비 단계]** MyImage기능 활용을 위해서 필요한 자원들을 준비하는 단계
  - **[기능 활용]** MyImage기능을 활용하는 단계
  - **[마무리 단계]** MyImage 기능 활용을 위해서 생성한 자원들을 삭제하는 단계


<br>

## [준비 단계]

### 1. Cloud 연결 선택

- Cloud 연결 선택 흐름은 다음과 같다.
  - ① `2.CONNECTION` 메뉴 선택
  - ② 등록한 Cloud 연결 중 원하는 Cloud 연결 선택 (CSP, Credential, Region 등이 선택되는 효과)
  - ③ 현재 선택된 CSP, Region/Zone 정보가 표시됨

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193960803-e77a4951-ddbc-42d5-a786-13eab26ef8ed.png">
<br>
<b>[CB-Spider/AdminWeb: Cloud 연결 관리 화면]</b>
</p>


### 2. VPC/Subnet 생성

- VPC/Subnet 생성 흐름은 다음과 같다.
  - ① `1.vpc/subnet` 메뉴 선택
  - ② 기본 설정 값으로 VPC/Subnet 생성 요청
  - ③ 요청 결과 생성된 VPS/Subnet 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193960947-7de84ade-c70e-488c-a1db-a30e02b8fa30.png">
<br>
<b>[CB-Spider/AdminWeb: VPC/Subnet 관리 화면]</b>
</p>

### 3. Security Group 생성

- Security Group(보안 그룹) 생성 흐름은 다음과 같다.
  - ① `1.1.security group` 메뉴 선택
  - ② 기본 설정 값으로 Security Group 생성 요청
  - ③ 요청 결과 생성된 Security Group 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193961075-c30749d8-f307-4fc4-ac64-ce0d020913eb.png">
<br>
<b>[CB-Spider/AdminWeb: Security Group 관리 화면]</b>
</p>

### 4. VM KeyPair 생성

- VM KeyPair 생성 흐름은 다음과 같다.
  - ① `1.keypair` 메뉴 선택
  - ② 기본 설정 값으로 VM KeyPair 생성 요청
  - ③ 요청 결과 생성된 VM KeyPair 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193961162-1614681f-d3b3-42ca-b73f-15b8fb3472d1.png">
<br>
<b>[CB-Spider/AdminWeb: VM KeyPair 관리 화면]</b>
</p>

### 5. VM 생성

- VM 생성 흐름은 다음과 같다.
  - ① `2.VM` 메뉴 선택
  - ② 기본 설정 값으로 VM 생성 요청
  - ③ 요청 결과 생성된 VM 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193961218-ce6b2c0e-ed3c-481a-a213-5fcf7f64d4a6.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면-1]</b>
</p>

<br>

### 6. Disk 2개 생성 및 `vm-01` VM에 Attach

- Disk 2개 생성 및 VM Attach 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② Disk 이름 설정 (spider-disk-01, spider-disk-02)
  - ③ Disk Type 선택 (gp2, gp3)
  - ④ Disk Size 설정 (10, 20)
  - ⑤ 설정 값으로 Disk 생성 순차 요청
  - ⑥ 생성된 2개의 Disk를 `vm-01` VM에 Attach 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193981619-62748784-9b32-4576-9a2e-3d8d1526f0e6.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과(1): Attach된 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193981736-43ea2b36-07c0-4563-9292-42b443b7cad0.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과(2): Attach된 VM 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193981768-dd2811fa-db8c-4140-a993-12fb1a8c27fc.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>

<br>

## [기능 활용]

### 1. MyImage 생성 기능

- MyImage 생성 흐름은 다음과 같다.
  - ① `2.VM` 메뉴 선택
  - ② MyImage 생성 요청 (필요시 MyImage 이름 수정)
    - `vm-01`: 2개 Disk Attach 상태

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193986674-e1ca7eae-df41-426c-a175-7bcfe2c286cc.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>

- 요청 결과: MyImage 정보 제공
  - ① `3.MyImage` 메뉴 선택
  - ② `spider-myimage-1` 정보 제공
<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193986909-2c1c7655-f152-457d-a8b5-7f68a3f02b29.png">
<br>
<b>[CB-Spider/AdminWeb: MyImage 관리 화면]</b>
</p>


### 2. MyImage 기반 VM 생성 기능

- MyImage 기반 VM 생성 흐름은 다음과 같다.
  - ① `2.VM` 메뉴 선택
  - ② `VM Name`입력 (vm-02)
  - ③ `ImageType`을 `MyImage` 타입으로 선택
  - ④ `MyImage` 대상 선택 (spider-myimage-1: 2 Disk Attached)
  - ⑤ 설정 값으로 VM 생성 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193987876-617c2ff3-6e86-4206-9c9b-c5fa2e824a6a.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>

  - 요청 결과(1): 2 Disk Attach된 VM 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193988517-09657a97-a4b2-420b-8a21-7a3a8f3a3899.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>

  - 요청 결과(2): 자동 생성되어 `vm-02`에 Attach된 2개의 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193988562-519c55a2-7f34-424f-9172-266a8342ec55.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

<br>

### 3. MyImage 기반 VM 삭제 기능

- Disk Attach 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② `VM Name`선택 (vm-02)
  - ③ Disk Attach 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193961918-296be9dd-88bc-425a-8ce1-f3de73e4d399.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과(1): Attach된 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193961970-a20c47c4-d0ba-429d-8410-c9e4cd6ab5ea.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과(2): Attach된 VM 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193962016-64267c87-67d2-4061-948b-fd12729cee81.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>


### 5. Disk Attach 기능(VM 관리 기반 요청)

- Disk Attach 흐름은 다음과 같다.
  - ① `2.VM` 메뉴 선택
  - ② `VM Name` 입력 (vm-03)
  - ③ `Disk Name` 선택 (spider-disk-03)
  - ④ VM 생성 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193969787-ebb1afca-6fb5-40b6-8be2-5fe265ab59be.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>

  - 요청 결과: Attach된 VM 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193962180-30f8c215-f1c4-4aaf-b67b-5de0585421a8.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>


### 6. Disk Size Up 기능

- Disk Size Up 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② `Disk Size` 입력 (증가만 가능)
  - ③ Disk `Size Up` 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193962344-c2cb30bd-a3a3-49e0-9b88-c31b61e99c12.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과: Size Up된 VM의 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193969885-bee43820-a628-4762-8cda-5650663f5b75.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>


### 7. Disk Detach 기능

- Disk Detach 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② spider-disk-02의 'Detach' 요청
  - ③ spider-disk-03의 'Detach' 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193962510-c077ad53-a852-4454-937b-f7b36e66459a.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과: Detach된 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193962588-f2c8b4d3-babf-4b83-acf7-6d2c1b639e72.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>


### 8. Disk 삭제 기능

- Disk 삭제 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② Disk 전체 선택 (필요시 개별 선택)
  - ③ 전체 Disk 삭제 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193962740-788f2db6-dd9e-400e-a3c4-030a30c2b246.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>)

  - 삭제 요청 결과 빈 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193962848-9bc3070d-c9a5-4ac6-8b6c-31ee495ea8c7.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

<br>

## [마무리 단계]

### 자원 삭제

- Disk 기능 활용을 위해서 생성했던 자원들을 다음 순으로 삭제한다.
- VM 삭제 => VM KeyPair 삭제 => Security Group 삭제 => VPC/Subnet 삭제
- 각 자원의 삭제 세부 절차 생략

