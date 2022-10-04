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
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193804598-4b893642-158a-4092-bd18-8d0ee81e7314.png">
<br>
<b>[CB-Spider/AdminWeb: Cloud 연결 관리 화면]</b>
</p>

### 2. VPC/Subnet 생성

- VPC/Subnet 생성 흐름은 다음과 같다.
  - ① `1.vpc/subnet` 메뉴 선택
  - ② 기본 설정 값으로 VPC/Subnet 생성 요청
  - ③ 요청 결과 생성된 VPS/Subnet 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193804691-5f1ccc7a-094e-41dc-8328-c5c529a53035.png">
<br>
<b>[CB-Spider/AdminWeb: VPC/Subnet 관리 화면]</b>
</p>

### 3. Security Group 생성

- Security Group(보안 그룹) 생성 흐름은 다음과 같다.
  - ① `1.1.security group` 메뉴 선택
  - ② 기본 설정 값으로 Security Group 생성 요청
  - ③ 요청 결과 생성된 Security Group 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193804834-8f71abb0-de72-49dc-950a-6fd59ba3f52c.png">
<br>
<b>[CB-Spider/AdminWeb: Security Group 관리 화면]</b>
</p>

### 4. VM KeyPair 생성

- VM KeyPair 생성 흐름은 다음과 같다.
  - ① `1.keypair` 메뉴 선택
  - ② 기본 설정 값으로 VM KeyPair 생성 요청
  - ③ 요청 결과 생성된 VM KeyPair 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193804942-fd922ad2-8322-4de3-a8c5-48716778dc1f.png">
<br>
<b>[CB-Spider/AdminWeb: VM KeyPair 관리 화면]</b>
</p>

### 5. VM 2개 생성

- 첫번째 VM vm-01 생성 흐름은 다음과 같다.
  - ① `2.VM` 메뉴 선택
  - ② 기본 설정 값으로 VM 생성 요청
  - ③ 요청 결과 생성된 VM 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193805031-ee714c8d-05dc-4c4c-befa-93eb9024f0be.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면-1]</b>
</p>

- 두번째 VM vm-02 생성 흐름은 다음과 같다.
  - ① `2.VM` 메뉴 선택
  - ② VM 이름을 `vm-02`로 설정 
  - ③ 그 외 기본 설정 값으로 VM 생성 요청
  - ④ 요청 결과 생성된 VM `vm-02` 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193805134-e46ea19c-4cbb-4326-ae73-3eb2bd3d1048.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면-2]</b>
</p>

<br>

## [기능 활용]

### 1. default(기본) Disk 생성 기능

- default Disk 생성 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② 기본 설정 값으로 Disk 생성 요청
  - ③ 요청 결과 생성된 Disk 정보 제공 (Azure 예시)

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193805267-8721c6c8-31c1-4857-8654-552dba90886a.png">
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
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193805441-e5112f5d-160e-4768-9ebd-2547c9c19de7.png">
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
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193805526-808e5970-dcd5-4bcc-a8dc-21665fc6b178.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>


### 4. Disk Attach 기능(Disk 관리 기반 요청)

- Disk Attach 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② `VM Name`선택 (vm-02)
  - ③ Disk Attach 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193805651-bbc22072-08db-4921-843b-1bc6c6b66ea9.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과(1): Attach된 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193805774-1784d59e-38f4-4fd5-8b5d-70fda8cd1209.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과(2): Attach된 VM 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193805896-cbf058f4-e3f0-4ff7-bcc7-e7437f97b0b8.png">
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
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193806159-97f555df-c412-474a-8531-d3bcf3f27160.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>

  - 요청 결과: Attach된 VM 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193806325-dc7bd9ee-013a-4ae8-a099-4f64dfb1810a.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>


### 6. Disk Size Up 기능

- Disk Size Up 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② `Disk Size` 입력 (증가만 가능)
  - ③ Disk `Size Up` 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193806449-1f2fd435-a7a6-4875-b95b-2ac2c4ba705f.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과: Size Up된 VM의 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193806535-82784ffb-72b9-4179-a601-563db27edee1.png">
<br>
<b>[CB-Spider/AdminWeb: VM 관리 화면]</b>
</p>


### 7. Disk Detach 기능

- Disk Detach 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② spider-disk-01의 'Detach' 요청
  - ③ spider-disk-02의 'Detach' 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193806717-0b6a3a04-fb51-42a7-8a9c-75fff04ca06c.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 요청 결과: Detach된 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193806887-ff64fc9e-b07d-480d-b9a0-4e18957a32a1.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>


### 8. Disk 삭제 기능

- Disk 삭제 흐름은 다음과 같다.
  - ① `2.Disk` 메뉴 선택
  - ② Disk 전체 선택
  - ③ 전체 Disk 삭제 요청

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193807037-f916348a-0dfa-4042-bc33-fba8b0d96fbf.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

  - 삭제 요청 결과 빈 Disk 정보 제공

<p align="center">
<img width=1150 src="https://user-images.githubusercontent.com/46367962/193807132-70479ccb-074d-446d-8ddd-e09b3a1f7313.png">
<br>
<b>[CB-Spider/AdminWeb: Disk 관리 화면]</b>
</p>

<br>

## [마무리 단계]

### 자원 삭제

- Disk 기능 활용을 위해서 생성했던 자원들을 다음 순으로 삭제한다.
- VM 삭제 => VM KeyPair 삭제 => Security Group 삭제 => VPC/Subnet 삭제
- 각 자원의 삭제 세부 절차 생략

