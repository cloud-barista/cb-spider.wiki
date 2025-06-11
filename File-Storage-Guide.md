<br>

### 1. CB-Spider File Storage 개요
- CB-Spider는 연동 대상 클라우드(CSP)가 제공하는 File Storage(File System, EFS, NAS 등)를
  - 동일한 인터페이스를 사용하여 제어할 수 있는 File Storage 제어 기능을 제공한다.

- CB-Spider가 제공하는 File Storage 제공 형상은 다음 그림과 같다.
  - 사용자는 동일한 VPC 내부 자원(VM 등)에서 File System을 생성 및 제어 요청할 수 있다.
  - CB-Spider File Storage는 파일을 저장 관리하는 `File System`과 File System에 접근 할 수 있는 `Mount Target`으로 구성된다.
  - CB-Spider를 통한 File System 활용 방법은 다음과 같다. 
  - **(1) Create File System**: File System을 생성한다.
    - File System을 생성 요청하면, File System과 Mount Target이 함께 생성된다.
    - Mount Target은 생성된 파일 시스템을 Mount할 수 있는 연결 포인트를 제공하며, 
    - NFS v3 또는 v4 프로토콜을 지원한다.(※ SMB 프로토콜은 미제공)
  - **(2) Mount File System**: 생성된 File System에 Mount 및 활용 한다. 
    - 생성된 File System의 Mount Target 정보 및 Mount 실행 정보 등은 CB-Spider API를 통해서 제공되며, 
    - 제공되는 Mount Target 정보를 이용하여 생성된 File System에 Mount하여 파일을 저장 및 관리할 수 있다. 
    - 이때 제공되는 Mount Target 정보 포맷 및 관련 정보는 대상 CSP별로 다를 수 있다. 

  <br>

  <img width="650" alt="image" src="https://github.com/user-attachments/assets/8fe55edc-fc91-4a11-8269-d002a6ea4405">

  <br>


### 2. CB-Spider File Storage: Basic 배포 및 Advanced 배포
- File Storage는 CSP별로 서로 다른 복잡한 생성 옵션(access control, performance 설정 등) 설정을 제공한다. 
- Spider에서는 추상화된 공통 옵션을 통해 간단히 File System을 생성하는 `Basic 배포` 방법과
- CSP별로 특화된 설정이 가능한 `Advanced 배포` 방법을 제공한다. 
- Basic 배포는 추상화 되지 않은 나머지 복잡한 옵션은 default 값으로 설정된다. 
- Spider는 CSP별 특화된 Advanced 배포를 제공하기 위해서, `Discovery API`를 제공한다. 
- 사용자는 Discovery API를 사용하여 다음 그림에서 보는 바와 같이,
  - 특정 CSP에 특화된 File System 옵션 설정 및 배포가 가능하다.
  - (1) 대상 CSP의 기능 제공 여부를 확인한다.
  - (2) 대상 CSP의 설정 가능한 옵션 정보를 얻는다.
  - (3) 대상 CSP에 특화된 옵션 설정으로 File System 생성을 요청한다.

  <br>

  <img width="500" alt="image" src="https://github.com/user-attachments/assets/9a83a84a-0e0e-4d81-bec8-dcd01dc11a46">

  <br>


### 3. CB-Spider File Storage: Region Type 및 Zone Type 설정
- Spider File Storage는 `Zone Type` 또는 `Region Type` 설정이 가능하다.
- Zone Type: `Basic 배포`
  - 설정 Zone에 File System이 생성되며, 
  - 해당 Zone에 생성된 Subnet에 포함된 자원(VM 등)에서만 접근이 가능하다.
- Region Type: `Advanced 배포`
  - Shared Type: Mount Target을 동일 VPC 내 모든 Subnet에 포함된 자원(VM 등)에서 접근 가능하다.
  - Zone-based Shared Type: Zone당 한 개의 Mount Target을 제공하며, 동일 VPC 내 동일 Zone에 대한 모든 Subnet에 포함된 자원(VM 등)에서 공유 접근 가능하다.
    - Mount Target을 생성할 Subnet 추가/삭제 관련 Discovery API 필요
- Discovery API 제공:
  - Region Type 및 Zone Type 등 지원 종류 제공 API
  - Zone-based Shared File Storage의 경우: Mount Point 생성할 Subnet 추가/삭제 제공 API

  <br>

  <img width="1250" alt="image" src="https://github.com/user-attachments/assets/07bcaa35-f022-4762-8aab-b48358aeaf7c">

  <br>


### 4. CB-Spider File Storage: Access Control 설정
- Spider File Storage는 별도의 `Access Control` 설정을 제공하지 않는다.
- Spider는 다음 그림과 같이,
  - (1) 영역과 같이 File System과 동일 VPC 내의 자원(VM 등)은 모두 접근 가능하며,
  - (2),(3) 영역과 같이 VPC 외부에서는 접근이 불가능하다.
  - ※ File System의 외부 접근이 필요한 경우: 사용자는 각 CSP가 제공하는 방법으로 VPC Peering, VPN 등의 별도 설정 필요

  <br>

  <img width="400" alt="image" src="https://github.com/user-attachments/assets/22c21782-aa76-46ba-a0e6-3854dff911d2">

  <br>


### 5. CB-Spider File Storage: Capacity 설정
- Spider File System은 용량 설정 필요 없이 자동으로 관리 되는 `Elastic Size Type`과 용량 설정이 필요한 `Fixed Size Type`으로 구분된다.
- Elastic Size Type의 경우 Size를 설정해도 설정 효과가 없다.
- Fixed Size Type의 경우 CSP별, File System 별로 설정 가능한 Size의 범위가 다르다.
- 사용자가 용량을 별도 설정 없이 File System 생성 요청하면, default 값으로 생성된다.
- Meta API 제공 정보
  - File Storage의 Capacity Type 정보 
  - 용량 설정 필요한 경우 설정 가능한 Size 범위 등

  <br>

  <img width="400" alt="image" src="https://github.com/user-attachments/assets/0ca44a89-8d43-4a1a-a11e-617601bfa633">

  <br>


### 6. CB-Spider File Storage: Performance 설정
- File System 성능 설정은 대상 CSP에 따라 bandwidth, throughput 등의 설정을 제공하거나, 성능 설정을 제공하지 않을 수 있다. 
- Spider File System은 다음과 같이 기본 배포 및 고급 배포를 통해서 성능 설정을 지원한다.
- 기본 배포(Abstraction 설정)
  - 사용자는 별도의 성능 옵션을 설정하지 않으며,
  - 각 CSP의 default 성능 설정으로 File System을 생성 및 제공한다. 
- 고급 배포(Advanced 설정, CSP별 설정)
  - 사용자는 성능 설정이 가능한 CSP에 대해서, 
  - Meta API를 활용하여 CSP에서 제공하는 성능 옵션으로 설정 가능하다. 
- Meta API
  - 대상 CSP의 성능 설정 제공 여부 및 CSP가 제공하는 성능 옵션 정보 등을 제공한다.

  <br>

  <img width="450" alt="image" src="https://github.com/user-attachments/assets/e5792f27-3663-41bf-9032-bba6718f800d">

  <br>


### 7. CB-Spider File Storage: Encryption 설정
- File System의 암호화(Encryption)는 아래 그림과 같이 
  - (1) 네트워크 암호화(Encryption in transit)와 
  - (2) 데이터 암호화(Encryption at rest)로 구분할 수 있으며,
- Spider File System 암호화 설정은 (1), (2) 구분 없이 암호화 여부 설정을 제공한다. 

  <br>

  <img width="500" alt="image" src="https://github.com/user-attachments/assets/e1e35fa5-3486-43d1-937d-aaa7af2eefff">

  <br>


### 8. CB-Spider File Storage: Backup 설정/실행
- File System은 백업은 아래 그림과 같이 
  - (1) File System 생성시 자동 백업(Auto Backup) 설정과
  - (2) File System 운영시 수동 백업(On-demand Backup) 실행이 가능하다. 
- 자동 백업 설정의 경우 default 백업 주기는 매일 새벽 5시이며, 최초 설정시 변경이 가능하다.
- ※ 참고: 현재 Azure는 NFS 지원 File System의 경우 백업을 제공하지 않음

  <br>

  <img width="550" alt="image" src="https://github.com/user-attachments/assets/e3c839f5-ca7b-4647-bd60-3cf108cd9baf">

  <br>


