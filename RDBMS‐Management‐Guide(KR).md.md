# RDBMS Management Guide

> **Language**: [English](RDBMS-Management-Guide.md) | [한국어](#)

### 1. CB-Spider RDBMS 개요
- CB-Spider는 여러 CSP의 관리형 RDBMS를 동일한 인터페이스로 제어할 수 있는 기능을 제공합니다.
- 본 가이드는 현재 MySQL 엔진 예시를 중심으로 다음 기능을 다룹니다.
  - RDBMS 인스턴스 생성/조회/삭제
  - RDBMS 메타정보 조회(지원 버전/스토리지/옵션)
  - RDBMS 인스턴스 내부 데이터베이스 생성/목록/삭제
  - 기존 CSP RDBMS 인스턴스 등록/해제 및 CSP 직접 삭제
- 표준 SQL 기반의 내부 데이터베이스 관리가 CSP별로 다르게 제공되거나 일관되게 처리되기 어려워, CB-Spider에서는 추상화된 내부 데이터베이스 관리 API를 제공합니다.

#### 1.1 용어 정의
- RDBMS 인스턴스: CSP에 생성되는 관리형 RDBMS 서버 단위 리소스입니다. (예: 하나의 MySQL Managed DB 서버)
- RDBMS 메타정보: RDBMS 인스턴스 생성 전에 참고하는 CSP별 지원 정보입니다. (예: 지원 엔진 버전, 스펙, 스토리지 타입, Subnet/보안그룹 요구사항)
- 데이터베이스(Database): RDBMS 인스턴스 내부에서 생성/삭제되는 논리적 DB 단위입니다.

<br>

### 2. RDBMS 인스턴스 생성 구성 요소
- MySQL RDBMS 인스턴스 생성 시 핵심 입력 항목은 다음과 같습니다.
  - 기본 식별: Name, ConnectionName
  - 엔진: DBEngine=mysql, DBEngineVersion
  - 사양/스토리지: DBInstanceSpec, StorageSize, StorageType(선택)
  - 네트워크: VPCName, SubnetNames(일부 CSP 필수), SecurityGroupNames(일부 CSP 필수)
  - 인증: MasterUserName, MasterUserPassword
  - 접근/운영 옵션: PublicAccess, HighAvailability, DeletionProtection, BackupRetentionDays

- 상태 값(RDBMSStatus)
  - Creating, Available, Deleting, Stopped, Error

<br>

### 3. MySQL 제공 및 검증 현황 (test/rdbms-mysql-test 기준)
- 멀티 CSP 병렬 테스트 스크립트에서 MySQL 생성/조회/삭제를 검증합니다.
- 기본 테스트 인스턴스명: cb-spider-mysql-test
- 세부 테스트 절차 및 환경 설정은 다음 문서를 참고하세요: [rdbms-mysql-test README](https://github.com/cloud-barista/cb-spider/blob/master/test/rdbms-mysql-test/README.md)

| CSP | MySQL Version | Spec 예시 | Storage 예시 | 네트워크 비고 |
|:---:|:--------------|:----------|:-------------|:--------------|
| AWS | 8.0 | db.t3.medium | 100GB | 서로 다른 AZ의 Subnet 2개 필요 |
| Azure | 8.0.21 | Standard_B1ms | 20GB | Subnet 미사용 |
| GCP | 8.0 | db-custom-2-8192 | 20GB | Subnet 미사용 |
| Alibaba | 8.0 | mysql.n4.large.1 | 20GB | Subnet 필요 |
| Tencent | 8.0 | 8000(MB) | 50GB | Subnet 필요 |
| IBM | 8.4 | multitenant | 30GB | Subnet 미사용 |
| OpenStack | 5.7.29 | m1.small | 20GB | Subnet 미사용 |
| NCP | 8.0.36 | SVR.VDBAS... | CSP 관리 | Subnet 필요 |
| NHN | MYSQL_V8408 | m2.c2m4 | 20GB | Subnet 필요 |

<br>

### 4. CB-Spider RDBMS 인스턴스 관리 API (MySQL 예시)
- 아래 API는 /spider 경로를 기준으로 사용합니다.
- 참고: Swagger 가이드 ([Swagger-Guide](https://github.com/cloud-barista/cb-spider/wiki/Swagger-Guide))

#### 4.1 기본 RDBMS 인스턴스 관리

```
POST   /spider/rdbms                         - Create RDBMS
GET    /spider/rdbms?ConnectionName={conn}   - List RDBMS
GET    /spider/rdbms/{Name}?ConnectionName={conn} - Get RDBMS
DELETE /spider/rdbms/{Name}                  - Delete RDBMS (Body에 ConnectionName 필요)
```

#### 4.2 RDBMS 인스턴스 내부 데이터베이스 관리

```
GET    /spider/rdbms/{Name}/databases            - List Databases
POST   /spider/rdbms/{Name}/databases            - Create Database
DELETE /spider/rdbms/{Name}/databases/{DBName}   - Delete Database
```

#### 4.3 메타/등록/확장 관리

```
GET    /spider/rdbmsmetainfo                  - RDBMS MetaInfo (ConnectionName, DBEngine)
POST   /spider/regrdbms                       - Register existing CSP RDBMS
DELETE /spider/regrdbms/{Name}                - Unregister RDBMS
DELETE /spider/csprdbms/{Id}                  - Delete CSP RDBMS directly
GET    /spider/getrdbmsowner                  - Get owner VPC by CSP RDBMS ID
GET    /spider/allrdbms                       - List all RDBMS (CB-Spider/CSP/mapped)
GET    /spider/allrdbmsinfo                   - List all RDBMS info
GET    /spider/countrdbms                     - Count all RDBMS
GET    /spider/countrdbms/{ConnectionName}    - Count RDBMS by connection
```

- 요청 규격 참고(현재 swagger.yaml 기준)
  - `DELETE /spider/rdbms/{Name}`: Body에 `ConnectionName` 필수, Query `force`(optional) 지원
  - `GET/POST /spider/rdbms/{Name}/databases`, `DELETE /spider/rdbms/{Name}/databases/{DBName}`: Body `RDBMSDatabaseRequest`(최소 `ConnectionName`) 사용

<br>

### 5. 요청/응답 주요 필드 규격

#### 5.1 인스턴스 생성 요청 (RDBMSCreateRequest.ReqInfo) 주요 필드

| 필드 | 설명 | 예시 |
|------|------|------|
| Name | RDBMS 인스턴스 이름 | cb-spider-mysql-test |
| VPCName | 대상 VPC 이름 | vpc-01 |
| DBEngine | DB 엔진 | mysql |
| DBEngineVersion | 엔진 버전 | 8.0 |
| DBInstanceSpec | 인스턴스 스펙 | db.t3.medium |
| StorageSize | 스토리지 크기(GB) | 100 |
| StorageType | 스토리지 타입(선택) | gp2 |
| SubnetNames | 서브넷 목록(일부 CSP 필수) | [subnet-01, subnet-02] |
| SecurityGroupNames | 보안그룹 목록(일부 CSP 필수) | [sg-01] |
| MasterUserName | 관리자 계정 | myadmin |
| MasterUserPassword | 관리자 비밀번호 | Password123! |
| PublicAccess | Public 접근 여부 | true |
| HighAvailability | HA 사용 여부 | false |
| DeletionProtection | 삭제 보호 여부 | false |
| BackupRetentionDays | 백업 보관일(선택) | 7 |
| Iops | IOPS(일부 타입에서 사용) | 3000 |

#### 5.2 인스턴스 조회 응답 (RDBMSInfo) 주요 필드

| 필드 | 설명 |
|------|------|
| IId(NameId, SystemId) | 사용자 이름 및 CSP 시스템 ID |
| Status | Creating/Available/Deleting/Stopped/Error |
| Endpoint, Port | 데이터베이스 접속 엔드포인트/포트 |
| DBEngine, DBEngineVersion | 엔진/버전 |
| DBInstanceSpec | 인스턴스 스펙 |
| StorageSize, StorageType | 스토리지 용량/타입 |
| PublicAccess | Public 접근 설정 |
| VpcIID, SubnetIIDs, SecurityGroupIIDs | 네트워크 식별 정보 |
| KeyValueList | CSP 확장 정보 |

<br>

### 6. RDBMS 인스턴스 운영 절차 (MySQL 예시)
1. RDBMS 메타정보 조회
- /spider/rdbmsmetainfo로 CSP별 지원 버전, StorageTypeOptions, RequiresSubnet, RequiresSecurityGroup 확인

2. 생성 요청 구성
- ReqInfo에 필수 값(Name, DBEngine, DBEngineVersion, DBInstanceSpec, MasterUserName, MasterUserPassword, StorageSize, VPCName) 설정
- CSP가 요구하면 SubnetNames/SecurityGroupNames 추가

3. 생성 및 상태 폴링
- POST /spider/rdbms 호출 후 GET /spider/rdbms/{Name}?ConnectionName=... 반복 조회
- CB-Spider가 추상화한 상태값 `Available` 이 될 때까지 대기

4. 운영 조회/목록
- 단건: GET /spider/rdbms/{Name}?ConnectionName=...
- 목록: GET /spider/rdbms?ConnectionName=...

5. 내부 데이터베이스 관리
- 데이터베이스 목록/생성/삭제 API 활용
- CSP/드라이버의 내부 구현 경로에 따라 MasterUserPassword를 요청 본문에 추가로 요구할 수 있음

6. 인스턴스 삭제
- DELETE /spider/rdbms/{Name} 호출 시 Body에 ConnectionName 전달
- 삭제 완료까지 폴링 조회 권장

<br>

### 7. CSP별 내부 데이터베이스 관리 방식
- CB-Spider는 드라이버가 CSP 네이티브 데이터베이스 CRUD를 제공하는 경우 공통 `rdbmsDatabaseManager` 인터페이스를 사용합니다.
- 드라이버가 해당 인터페이스를 구현하지 않으면, 공통 런타임은 master user password를 사용한 직접 SQL 방식으로 폴백합니다.

| CSP | 데이터베이스 관리 방식 | 비고 |
|-----|----------------------|------|
| AWS | 직접 SQL 폴백 | CSP 네이티브 DB CRUD 인터페이스 미구현. `masterUserPassword` 필요 |
| IBM | 직접 SQL 폴백 | CSP 네이티브 DB CRUD 인터페이스 미구현. `masterUserPassword` 필요 |
| Azure | CSP 네이티브 API | Azure MySQL Flexible Server ARM Databases API 사용 |
| GCP | CSP 네이티브 API | Cloud SQL Databases API 사용 |
| Alibaba | CSP 네이티브 API | Alibaba Cloud RDS 데이터베이스 API 사용 |
| Tencent | CSP 네이티브 API | Tencent Cloud CDB 데이터베이스 API 사용 |
| OpenStack | CSP 네이티브 API | Trove 데이터베이스 API 사용 |
| NCP | CSP 네이티브 API | NCP 클라우드 네이티브 MySQL/PostgreSQL 데이터베이스 API 사용 |
| NHN | CSP 네이티브 API | NHN Cloud RDS schema API 사용 |

<br>

### 8. API 호출 예시 (MySQL, RDBMS 인스턴스 기준)

#### 8.1 MetaInfo 조회

```bash
curl -u admin:your-secure-password -sX GET \
  "http://localhost:1024/spider/rdbmsmetainfo?ConnectionName=aws-config01&DBEngine=mysql" | jq
```

#### 8.2 MySQL 생성 (AWS 예시)

```bash
curl -u admin:your-secure-password -sX POST http://localhost:1024/spider/rdbms \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "ReqInfo": {
      "Name": "cb-spider-mysql-test",
      "VPCName": "vpc-01",
      "DBEngine": "mysql",
      "DBEngineVersion": "8.0",
      "DBInstanceSpec": "db.t3.medium",
      "StorageSize": "100",
      "SubnetNames": ["subnet-01", "subnet-02"],
      "SecurityGroupNames": ["sg-01"],
      "MasterUserName": "myadmin",
      "MasterUserPassword": "Password123!",
      "PublicAccess": true
    }
  }' | jq
```

#### 8.3 RDBMS 인스턴스 단건 조회

```bash
curl -u admin:your-secure-password -sX GET \
  "http://localhost:1024/spider/rdbms/cb-spider-mysql-test?ConnectionName=aws-config01" | jq
```

#### 8.4 내부 DB 생성/목록/삭제

```bash
# Create Database
curl -u admin:your-secure-password -sX POST \
  http://localhost:1024/spider/rdbms/cb-spider-mysql-test/databases \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "DatabaseName": "mydb",
    "MasterUserPassword": "Password123!"
  }' | jq

# List Databases
curl -u admin:your-secure-password -sX GET \
  http://localhost:1024/spider/rdbms/cb-spider-mysql-test/databases \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "MasterUserPassword": "Password123!"
  }' | jq

# Delete Database
curl -u admin:your-secure-password -sX DELETE \
  http://localhost:1024/spider/rdbms/cb-spider-mysql-test/databases/mydb \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "MasterUserPassword": "Password123!"
  }' | jq
```

#### 8.5 RDBMS 인스턴스 삭제

```bash
curl -u admin:your-secure-password -sX DELETE \
  http://localhost:1024/spider/rdbms/cb-spider-mysql-test \
  -H 'Content-Type: application/json' \
  -d '{"ConnectionName": "aws-config01"}' | jq
```

<br>

### 9. 테스트 스크립트 기반 운영 검증
- 테스트 경로: test/rdbms-mysql-test
- 주요 스크립트
  - run-all-csp-rdbms-tests.sh: 전체 CSP 병렬 생성/조회 검증
  - delete-all-csp-rdbms.sh: 전체 CSP 병렬 삭제 검증
  - common-rdbms-test.sh: 생성 -> Available 폴링 -> 정보조회
  - common-rdbms-delete.sh: 삭제 -> 제거 완료 폴링

실행 예시:

```bash
cd /Users/powerkim/cb-spider.src/cb-spider/test/rdbms-mysql-test
export SPIDER_URL=http://localhost:1024
export SPIDER_AUTH=admin:password
./run-all-csp-rdbms-tests.sh
./delete-all-csp-rdbms.sh
```

<br>

### 10. Troubleshooting

| 증상 | 원인 | 조치 |
|------|------|------|
| 생성 실패 (400) | 필수 필드 누락 또는 CSP 제약 미충족 | rdbmsmetainfo로 RequiresSubnet/RequiresSecurityGroup, 지원 Spec/Version 확인 |
| Available 전환 지연 | CSP 내부 프로비저닝 시간 소요 | 폴링 간격/최대 대기시간 상향 |
| 삭제 실패 | ConnectionName 미전달 | DELETE 본문에 ConnectionName 포함 |
| 내부 데이터베이스 API 501 | 드라이버 미지원 | 해당 CSP/드라이버 지원 여부 확인 |
| Public 접속 불가 | CSP 방화벽/보안그룹/공인접속 설정 미완료 | 보안그룹 규칙, PublicAccess, CSP 콘솔 설정 확인 |

---
