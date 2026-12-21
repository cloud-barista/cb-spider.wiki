# CB-Spider 주간 멀티클라우드 변경 및 영향 분석

> **Language**: [English](Weekly-Multi-Cloud-Report-2026-12-21) | [한국어](#)

| 항목 | 값 |
|---|---|
| Maintained by | Codex |
| Analysis Type | Weekly Incremental |
| Report Date | 2026-12-21 KST · ISO 2026-W52 |
| Analysis Period | 2026-12-14 08:56–2026-12-21 08:56 KST. 기준선 이후 비교는 2026-12-15 12:12 KST부터 적용. |
| CB-Spider Branch | `master` |
| CB-Spider Commit SHA | [`aba506482c20f90fd0efbd9e938f9e85ea6651f5`][head] |
| Analysis Coverage | 9개 CSP 공식 공지·서비스 문서·SDK 태그, 고정된 CB-Spider 소스·REST·드라이버 변경. |
| Verification Limitations | 정적 코드 검토 기준. 계정별 할당량, 실제 API 응답, 리전 배포 및 패치 이미지, 애플리케이션 중단은 미확인. 공급자 릴리스 날짜는 각 공지 표기를 따름. |

## 1. 요약

- **Azure AKS**가 2026-12-17 보안 공지 AKS-2026-0010을 게시했다. 공지 시점에는 수정된 Linux 노드 이미지가 없었다. 운영 중인 Linux 풀과 리전별 수정 이미지의 배포 여부를 확인한다. 노드 OS 운영 대응 사항이며, CB-Spider SDK나 #2024의 오토스케일링 수정으로 해결되지 않는다. [Azure 공지][az-advisory] · [#2024][pr2024]
- **AWS**는 2026-12-18 EC2 G7을 서울·도쿄·텔아비브·캐나다 중부로 확대했다. **GCP**는 C4D Hyperdisk multi-writer와 기존 디스크·스냅샷에 CMEK 추가 기능을 GA로 발표했다. GCP 스토리지 두 건과 AWS 보안 그룹 규칙 할당량을 신규 개발 후보로 등록했다. [AWS G7][aws-g7] · [Compute Engine][gcp-compute] · [개발 후보](CB-Spider-Development-Candidates(KR))
- **CB-Spider**는 #2023으로 등록 VPC의 NLB 이슈 #1902를 닫았고, #2004로 노드 그룹 label·taint REST API를 추가했다. `go.mod`, `go.sum`, `Dockerfile`은 기준선과 동일하다. AWS·Alibaba Go SDK v1 전환과 Go 빌드 이미지 보안 수정은 계속 추적한다. [#1902][issue1902] · [#2023][pr2023] · [#2004][pr2004] · [소스 비교][diff]

## 2. 긴급·주요 항목

| 우선순위 | 항목 | 확인 상태와 대응 |
|---|---|---|
| P0 | AWS·Alibaba 지원 종료 Go SDK | AWS `v1.39.4`, Alibaba `v1.63.103`의 활성 드라이버 호출을 재확인했다. CAM-0001과 CAM-0002에서 단계적 전환을 추적한다. 신규 서비스 API 중단은 확인하지 못했다. [AWS 종료][aws-eol] · [Alibaba 종료][ali-eol] · [go.mod][gomod] |
| P1 | AKS Linux 노드 보안 공지 | Microsoft는 12-17 CVE-2026-145930에 대한 대응을 안내했고, 커널 수정 후 AKS 수정 이미지를 제공할 예정이라고 밝혔다. 운영 풀 이미지 버전과 리전별 배포 여부를 확인하고, 해당 시 공식 완화책을 검토한 뒤 순차 업그레이드한다. 실제 운영 노출·조치 여부는 확인하지 못했다. [Microsoft 공지][az-advisory] |
| P1 | Go HTTP/REST 기준선 위험 | Docker 빌더는 Go `1.26.2`, Echo와 x/net은 `v4.16.1`, `v0.61.0`이다. 모듈 227개 OSV 대조 결과는 기준선과 같았다. CAM-0011에서 수정 빌드 및 배포 바이너리 버전을 확인한다. [Dockerfile][docker] · [Go 릴리스][go-release] · [Go 권고][go-vuln] |
| P1 | Kubernetes 지원 일정 | NCP NKS 1.34는 2027년 1월 지원 종료 예정이다. NHN NKS 1.33은 1월 31일 UTC 이후 지원 단계가 바뀌고, 1.32.3은 2월 28일 UTC 종료 예정이다. 운영 버전과 업그레이드 창을 확인한다. [NCP 지원표][ncp-nks] · [NHN 정책][nhn-nks] |

## 3. CSP별 주간 변경 요약

SDK 값은 선택한 모듈의 CB-Spider 고정 버전과 조사 종료 시점까지 확인한 최신 안정 태그다. 별도로 적용일을 표시하지 않은 날짜는 발표일이다.

| CSP | 영역 | 변경 및 날짜 | API·Go SDK | CB-Spider 영향 및 대응 | 우선순위 |
|---|---|---|---|---|---|
| AWS | Compute, Network, DNS, Database | 12-18 G7 리전 4곳 확대. 12-16 SDK에서 보안 그룹별 규칙 한도 및 Route 53 칠레 지원. 12-15 SDK에서 RDS 복원 KMS 옵션 추가. | EC2 API `2016-11-15`. EC2 v2 `v1.323.0 → v1.356.1`, EKS v2 `v1.93.0 → v1.108.2`, RDS v2 최신 `v1.139.1`. 현재 RDS·Route 53·SG 호출은 Go SDK v1. | 서울 G7 SKU·AZ·GPU 필드와 가격 조회를 검증한다. 그룹별 한도에는 선택적 요청 필드가 필요하다. 칠레 DNS는 리전 확대 전 확인하고, RDS 복원은 지원 범위를 별도 검토한다. [G7][aws-g7] · [12-16 SDK][aws-dec16] · [12-15 SDK][aws-dec15] · [12-17 SDK][aws-dec17] | P2 |
| Azure | Kubernetes, Security | 12-17 AKS 보안 공지. OS Guard Preview 이미지 종료 일정 재확인. | AKS `armcontainerservice/v9 v9.1.0`, 확인한 v9 안정 태그 `v9.8.0`. 고정 ARM Managed Clusters API `2026-02-01`. | 노드 이미지 파악과 패치 배포는 운영 항목이다. #2024 이후 동일 오토스케일링 값 재설정 및 생성 시 적용을 별도로 검증한다. [AKS 공지][az-advisory] · [노드 이미지][az-images] · [#2024][pr2024] | P1 |
| GCP | Compute, Network, Storage, Database | 12-15 C4D bare metal NIC 최대 10개 GA. 12-16 C4D Hyperdisk multi-writer GA. 12-17 기존 디스크·스냅샷 CMEK GA 및 Cloud SQL PostgreSQL 19 Preview. 12-18 Flex-start GPU 용량·예상 대기 시간 Preview. | Compute API `v1`, SQL Admin `v1beta4` 사용. Go API `v0.272.0 → v0.319.0`이며 최신 태그는 기준선과 동일. Storage `v1.56.0 → v1.72.0`. | multi-writer 구현 시 `DiskInfo`와 zonal attach 경로를 검토한다. CMEK 추가는 명시적 선택 작업으로 설계한다. PostgreSQL 19는 Preview 지원 조건을 확인한다. [Compute 변경][gcp-compute] · [SQL 변경][gcp-sql] · [Go Storage 태그][gcp-storage] | P2 |
| Alibaba | Compute, IAM, SDK | ECS v7.11.9 12-15 UTC, VPC v7.6.0 12-16 UTC 태그. ECS 할당량 문서 12-17 갱신. Workbench 콘솔 업그레이드 12-20 적용. | ECS `2014-05-26`, VPC `2016-04-28`. Go v1 `v1.63.103`. ECS/VPC V2 고정 `v4.0.1 / v6.4.0`. | 문서 갱신 전후 할당량 차이는 확인하지 못했다. 검토한 생성·가격 경로에서 Workbench 호출은 찾지 못했다. #2006과 #2019는 SDK 태그와 별개로 대역폭·VPC 삭제 메시지를 수정했다. [ECS 태그][ali-ecs] · [VPC 태그][ali-vpc] · [할당량][ali-quota] · [Workbench 공지][ali-workbench] · [#2006][pr2006] · [#2019][pr2019] | 기존 SDK P0 / 신규 변경 P2 |
| Tencent | SDK, Kubernetes, Network | 12-16~20 UTC 태그에 CLB `v1.3.234`, VPC `v1.3.235`, common `v1.3.236`, 국제 SDK `v3.0.1548+incompatible` 포함. | 고정 CLB `v1.0.415`, VPC `v1.3.134`, common `v1.3.136`, 국제 SDK `v3.0.1453+incompatible`. API는 CLB `2018-03-17`, VPC `2017-03-12`, TKE `2018-05-25`. | 태그에 대응하는 주요 API 계약 변경은 확인하지 못했다. #2018은 TKE 소유 CLB의 제거 대기를 추가한다. TLS/CAM fixture는 CAM-0008에서 계속 추적한다. [Tencent Go SDK][tc-sdk] · [국제 SDK][tc-intl] · [#2018][pr2018] | P2 |
| IBM | SDK, Kubernetes, DNS | 12-16 core SDK v5.25.5 경로 매개변수 검증 추가, networking v0.57.0 사용자 지정 DNS resolver 캐시 작업 추가. 12-14 IKS 1.34 워커 fix pack 공지. | Core `v5.25.1 → v5.25.5`, networking `v0.56.1 → v0.57.0`. VPC는 `v0.82.1` 및 API 날짜 `2026-04-07` 고정, 최신 확인 태그 `v0.93.0`. | core 업데이트에서 ID 검증을 확인한다. DNS 캐시 작업을 공통 API에 노출할 필요는 확인되지 않았다. #2001/#2020/#2021은 VPC API 버전 변경 없이 삭제 대기와 Floating IP 소유자 처리를 수정했다. [Core][ibm-core] · [Networking][ibm-net] · [IKS 변경 이력][ibm-iks] · [#2001][pr2001] · [#2021][pr2021] | P2 |
| NCP | Kubernetes, VPC, 운영 | 12-17 공공 VPC 자동 LAUNCH 일시 정지 대상 확대. 상용 환경은 11월 릴리스 노트에서 관련 변경 확인. NKS 1.34 지원 종료 일정을 재확인. | 공식 Go SDK `v1.6.30` 고정, 확인 최신 `v1.6.32` 동일. VPC Server `v2`, NKS `vnks/v2`. | 공공·상용 배포 시점을 구분한다. #2023은 등록 VPC NLB 조회를 수정했고 #2024는 NKS 생성 시 오토스케일링 적용을 수정했다. 멀티존/Add-on 검증은 남았다. [공공 릴리스][ncp-gov] · [상용 릴리스][ncp-commercial] · [NKS 정책][ncp-nks] · [#2023][pr2023] · [#2024][pr2024] | P1 |
| NHN | Compute, VPC, Kubernetes | 확인한 공식 Compute·Network·NKS 노트에서 신규 변경을 찾지 못했다. Nova v2.1/Cinder v3와 v2 병행, NKS 일정을 재확인. | 커뮤니티 `nhncloud-sdk-go v0.0.3` 고정과 최신 태그 동일. Instance·Block Storage는 v2 경로 사용. | #2012는 VM 생성 `ERROR` 처리, #2000은 삭제 대기, #2023은 등록 VPC NLB를 수정했다. 공공 전용 HTTP/2 공지는 NHN 공식 원문으로 확인하지 못했다. [Compute][nhn-compute] · [Network][nhn-network] · [NKS 정책][nhn-nks] · [#2012][pr2012] · [#2023][pr2023] | 일정 P1 / 호환성 P2 |
| KT | API, VPC | @D OpenStack 호환 및 @G 공식 가이드 확인. 조사 기간에 적용된 날짜 명시 서비스/API 변경 확인 불가. | D1·Classic 커뮤니티 의존성은 기준선과 동일. D1 Compute v2, Classic Server v1/v2 경로 확인. | #2003은 CB-Spider VPC 삭제 오류 처리를 개선했다. D1·Classic 엔드포인트 및 상태 fixture를 독립적으로 유지한다. [@D 가이드][kt-d] · [@G 가이드][kt-g] · [#2003][pr2003] | P2 |

## 4. CSP별 상세 변경

- **AWS** — 그룹별 할당량 API는 보안 그룹 하나의 규칙 한도를 바꿀 수 있다. CB-Spider에서 선택하려면 요청 필드와 서비스 클라이언트 전환이 필요하다. RDS KMS 옵션은 지원되는 복원 요청에 적용된다. 정상 생성 경로는 별도다. AWS Go v2 프로토콜 helper deprecation은 v2 클라이언트 도입 시 import를 점검한다. [EC2·Route 53 릴리스][aws-dec16] · [RDS·프로토콜 릴리스][aws-dec15]
- **Azure** — Azure Linux 2.0과 Azure Linux with OS Guard Preview는 별도 종료 일정이다. OS Guard는 2026-12-10 신규 풀과 보안 패치 지원이 종료됐고, 기존 이미지 제거는 2027-03-10 예정이다. 실제 운영 풀의 이미지를 기준으로 해당 지원·보안 정책을 확인한다. [노드 이미지][az-images] · [AKS 공지][az-advisory]
- **GCP** — C4D 네트워크 기능은 기존 Preview가 GA로 승격됐다. multi-writer는 Hyperdisk Balanced, Extreme, Balanced High Availability를 대상으로 한다. 기존 디스크 및 표준·아카이브 스냅샷에 다운타임 없이 CMEK를 추가하는 기능이 공개됐다. CMEK 적용 후 Google 관리 키로 돌아가는 것은 지원되지 않는다. GKE 2026-R54는 12-16 채널별 버전을 갱신했다. 이전 Cloud SQL 유지보수 일정은 12-18까지였으며 실제 고객 영향은 미확인이다. [Compute 릴리스][gcp-compute] · [디스크 공유][gcp-sharing] · [Cloud KMS 가이드][gcp-cmek] · [GKE 릴리스][gcp-gke] · [Cloud SQL 유지보수][gcp-maint]
- **Alibaba·Tencent·IBM** — Alibaba 할당량의 이전값 대비 변경은 미확인이다. Tencent 태그로 실제 서비스 동작 변경을 확정할 수 없다. IBM DNS resolver 캐시 작업은 선택적 별도 API이고, core 업데이트는 요청 검증에 영향을 준다. [Alibaba 할당량][ali-quota] · [Tencent SDK][tc-sdk] · [IBM Core][ibm-core] · [IBM Networking][ibm-net]
- **NCP·NHN·KT** — NCP 12월 변경은 공공 릴리스에서 확인했다. NHN 공공 HTTP/2 공지의 공식 원문과 KT 날짜 명시 서비스·API 변경은 확인하지 못했다. 환경별 배포·계정 동작은 후속 조사 대상으로 유지한다. [NCP 공공 릴리스][ncp-gov] · [NHN Network 릴리스][nhn-network] · [KT @D 가이드][kt-d]

## 5. CB-Spider 영향 분석

| 경로 | 확인된 코드 또는 병합 | 영향과 회귀 검증 |
|---|---|---|
| AWS VM 스펙·보안 그룹 | `describeInstanceTypes`는 EC2 v2, `ExtractAcceleratorInfo`는 응답 GPU 값을 매핑한다. `CreateSecurity`는 v1 `CreateSecurityGroupInput`을 사용한다. [VM 스펙][aws-vmspec] · [SG 핸들러][aws-sg] | G7은 기존 조회에서 노출될 수 있다. 리전·존·GPU 수와 메모리·생성 호환성을 검증한다. 보안 그룹별 한도에는 모델·드라이버/API 변경이 필요하다. |
| GCP Disk·SQL | `CreateDisk`는 zonal `Disks.Insert`, `AttachDisk`는 동일 Zone을 요구하며 `DiskInfo`는 단일 `OwnerVM`을 가진다. `mapDatabaseVersion`은 PostgreSQL 버전을 `POSTGRES_*`로 매핑한 뒤 SQL Admin `v1beta4`에 전달한다. [Disk 핸들러][gcp-disk] · [DiskInfo][disk-model] · [SQL 핸들러][gcp-db] | multi-writer 및 리전 디스크의 토폴로지 표현이 필요하다. 기존 자원 CMEK는 명시적 요청과 상태 경로가 필요하다. `POSTGRES_19` 문자열 생성으로 Preview 자격이나 조회·UI 호환을 확인할 수 없다. |
| 관리형 Kubernetes | #2004가 `GET`, `PUT /cluster/:Name/nodegroup/:NodeGroupName/labels` 및 드라이버 확장을 도입했다. #2024가 Azure·NCP 오토스케일링을 수정했다. [REST 라우팅][k8s-rest] · [드라이버 모델][k8s-label] · [#2024][pr2024] | label·taint 적용 범위, 미지원 응답, 오토스케일링 반복 요청·초기화, 공급자 실패와 상태 전파를 검증한다. |
| NCP·NHN NLB | 양쪽 `CreateNLB`에서 등록 VPC는 `SystemId`로 조회하고, ID가 없을 때 이름을 사용한다. [NCP 핸들러][ncp-lb] · [NHN 핸들러][nhn-lb] · [#2023][pr2023] | `master` 기준 #1902 해결. 등록된 ID, 새로 생성한 VPC, 이름 fallback, 미존재 오류를 릴리스 전에 검증한다. |
| 상태 대기·Public IP·S3 | #1999~#2003에서 삭제 및 대기 처리를 개선했다. #2018은 TKE CLB 정리, #2020/#2021은 IBM VNI·Public IP 소유자, #2015는 REST S3 상태를 개선했다. [#2000][pr2000] · [#2002][pr2002] · [#2018][pr2018] · [#2020][pr2020] · [S3 REST][s3-rest] · [#2015][pr2015] | 404 종료, 장기 대기·실패, 반복 정리와 소유자, S3 403/404는 모의 테스트 대상으로 둔다. 공개 릴리스 최신은 `v0.14.0`이며 이 변경들은 소스 브랜치에서 확인했다. [CB-Spider 릴리스][release] |

## 6. API·SDK 지원 종료 추적

- **DEP-0018** — AKS Azure Linux with OS Guard Preview의 2027-03-10 이미지 제거를 추가 추적한다. 종료 일정은 이번 주 공식 문서에서 재확인했다. [AKS 노드 이미지][az-images]
- **DEP-0019** — AWS Go v2 프로토콜 helper deprecation을 2026-12-15 SDK 공지에 따라 추가했다. 제거 날짜는 미공지다. 검토한 AWS 드라이버·REST Go 소스에서 명시된 v2 패키지를 직접 import하는 곳은 찾지 못했다. [AWS SDK 릴리스][aws-dec15]
- **이월** — 사용 중인 AWS·Alibaba SDK v1 때문에 DEP-0001/0003은 P0을 유지한다. DEP-0013/0014/0015는 확인된 NCP·NHN 지원 일정을 유지한다. [지원 종료 추적표](API-and-SDK-Deprecation-Tracker(KR))

## 7. 신규 개발 후보

| ID | 이슈 제목 제안 | 범위와 수용 기준 | 회귀 검증 항목 | 우선순위 |
|---|---|---|---|---|
| CAM-0012 | [GCP] Support C4D Hyperdisk multi-writer | 선택적 access mode, 복수 attachment, 지원 토폴로지를 표현한다. 기존 단일 연결 요청과 응답의 호환성을 검증한다. | 같은 존·리전 조합, 복수 소유자, 미지원 디스크 타입, 모드, 연결·해제 상태, 지원 외 구성 거절을 모의 테스트한다. [디스크 공유][gcp-sharing] · [Disk 모델][disk-model] | P2 |
| CAM-0013 | [GCP] Add CMEK to existing disks and snapshots | zonal/regional disk와 표준·아카이브 snapshot API, 권한과 키 리전을 검토하고 명시적인 작업·상태를 설계한다. | 권한·리전 오류, 미지원 자원, 재시도·완료, 기존 생성 요청에서 신규 필드 생략을 검증한다. [Cloud KMS 가이드][gcp-cmek] · [GCP Disk 핸들러][gcp-disk] | P2 |
| CAM-0014 | [AWS] Support security group rule quota overrides | EC2 v1 전환 이후 보안 그룹별 ingress/egress 한도를 선택적으로 설정·수정·초기화하는 요청을 설계한다. | 한도 생략·설정·초과, 최소 권한 오류, 기존 그룹 생성·규칙 변경을 검증한다. [AWS SDK 릴리스][aws-dec16] · [AWS SG 핸들러][aws-sg] | P2 |

세 범위를 대상으로 공개 Issue·PR을 검색해 일치하는 항목을 찾지 못했다.

## 8. 기존 개발 후보 상태

| 후보 | 조사 기준일 상태 |
|---|---|
| CAM-0001 / CAM-0002 / CAM-0011 | 사용 중인 legacy SDK 호출과 빌드·모듈 고정을 재확인했다. AWS #1118은 Open이다. 상태 전환을 뒷받침하는 근거는 확인하지 못했다. [#1118][issue1118] · [go.mod][gomod] · [Dockerfile][docker] |
| CAM-0003 / CAM-0004 / CAM-0005 | Azure VNet egress, GCP TPU v5e 생성, NHN API 버전 전환은 계속 추적한다. 이번 주 런타임 수정에서 해당 기능의 완료를 확인하지 못했다. [최초 기준선](Initial-Baseline-and-Gap-Analysis(KR)) · [소스 비교][diff] |
| CAM-0006 | 관련 등록 VPC 결함 #1902는 #2023으로 `master`에서 해결됐다. 별도 NKS 멀티존·Add-on SDK 검증은 New로 유지한다. [#1902][issue1902] · [#2023][pr2023] |
| CAM-0007~CAM-0010 | IBM 가속기/API 날짜, Tencent 국제 TLS/CAM, KT 계약 fixture, AWS EBS Multi-AZ/Adaptive는 계속 추적한다. 검토한 PR은 인접 경로를 개선했으며 후보의 완료 근거는 확인되지 않았다. [개발 후보 추적표](CB-Spider-Development-Candidates(KR)) · [소스 비교][diff] |

## 9. 우선순위별 개발 체크리스트

- **P0** — AWS·Alibaba 활성 v1 호출을 서비스별로 정리하고 권한 오류, 페이지네이션, 대기 처리 수용 기준을 확정한다. AWS는 #1118에 연결한다.
- **P1** — AKS 운영 풀 OS·이미지를 보안 공지와 리전별 배포 현황에 맞춰 확인한다. CB-Spider 빌드 의존성 수정판과 NCP·NHN NKS 업그레이드 창을 검증한다. 다음 릴리스 전 등록 VPC NLB, 오토스케일링, S3 HTTP 상태 회귀를 확인한다.
- **P2** — CAM-0012~CAM-0014의 범위 및 mock을 구체화한다. 서울 G7 공급 유형, 가속기와 가격을 비변경 fixture로 점검한다. Go SDK 태그는 서비스별로 검토하고 GCP PostgreSQL 19와 Flex-start GPU는 Preview 조건을 확인한다.
- **P3** — Alibaba 할당량 문서와 KT 날짜 명시 릴리스를 추적한다. 리전·계정·공지 근거가 없는 항목의 확인 범위를 보완한다.

## 10. CSP별 조사 상태

| CSP | 조사한 범위의 상태 | 남은 확인 |
|---|---|---|
| AWS | 공식 리전 확대와 SDK 기능 변경 확인 | 계정·AZ별 G7 공급 및 실가격 |
| Azure | AKS 보안 공지와 종료 날짜 확인. 조사한 AKS/Network/Compute 안정 태그는 기준선과 동일 | Linux 이미지 리전별 배포 및 운영 노출 |
| GCP | 날짜가 있는 Compute·GKE·Cloud SQL 노트와 주요 태그 확인 | Hyperdisk 리전별 API 동작, Preview 자격, DB 유지보수 영향 |
| Alibaba | V2 태그와 ECS 할당량 문서 날짜, Workbench 적용일 확인 | 할당량 변경값과 실제 배포 |
| Tencent | 공식 SDK 모듈 태그 변경 확인 | 서비스 API 차분 및 서울 CAM/TLS 동작 |
| IBM | Core/Networking 릴리스와 IKS fix pack 확인 | 실제 VPC 배포, DNS resolver 사용 및 IAM 캐시 |
| NCP | 공공 릴리스 및 Kubernetes 일정 확인. 조사한 Go SDK 안정 태그 동일 | 상용 12월 배포 및 계정별 동작 |
| NHN | 확인한 공식 릴리스 노트에서 신규 변경 없음. 커뮤니티 태그 동일 | 공공 HTTP/2 공지 원문 및 계정별 카탈로그 |
| KT | 날짜가 있는 변경 확인 불가. 확인한 커뮤니티 의존성은 기준선과 동일 | 공식 배포 근거, D1/Classic 계정별 계약 |

## 11. 공식 출처

- [고정 CB-Spider 소스][head] · [기준선 비교][diff] · [Go 의존성][gomod] · [공개 릴리스][release]
- [최초 기준선](Initial-Baseline-and-Gap-Analysis(KR)) · [CSP 공식 출처](Official-CSP-References(KR)) · [이슈 추적](Multi-Cloud-Issue-Tracking-Status(KR)) · [API 및 SDK 종료 추적](API-and-SDK-Deprecation-Tracker(KR))

[head]: https://github.com/cloud-barista/cb-spider/commit/aba506482c20f90fd0efbd9e938f9e85ea6651f5
[diff]: https://github.com/cloud-barista/cb-spider/compare/51fdd5029ed5048c7642d4345c6a4e02a5119aa4...aba506482c20f90fd0efbd9e938f9e85ea6651f5
[release]: https://github.com/cloud-barista/cb-spider/releases/tag/v0.14.0
[gomod]: https://github.com/cloud-barista/cb-spider/blob/aba506482c20f90fd0efbd9e938f9e85ea6651f5/go.mod
[docker]: https://github.com/cloud-barista/cb-spider/blob/aba506482c20f90fd0efbd9e938f9e85ea6651f5/Dockerfile#L7
[go-release]: https://go.dev/doc/devel/release#go1.26.12
[go-vuln]: https://pkg.go.dev/vuln/GO-2026-7051
[aws-eol]: https://aws.amazon.com/blogs/developer/announcing-end-of-support-for-aws-sdk-for-go-v1-on-july-31-2025/
[ali-eol]: https://www.alibabacloud.com/help/en/sdk/developer-reference/install-a-dependency-1
[az-advisory]: https://learn.microsoft.com/en-us/azure/aks/security-bulletins/overview
[az-images]: https://learn.microsoft.com/en-us/azure/aks/node-images
[aws-g7]: https://aws.amazon.com/about-aws/whats-new/2026/12/amazon-g7-additional-regions/
[aws-dec15]: https://github.com/aws/aws-sdk-go-v2/releases/tag/release-2026-12-15
[aws-dec16]: https://github.com/aws/aws-sdk-go-v2/releases/tag/release-2026-12-16
[aws-dec17]: https://github.com/aws/aws-sdk-go-v2/releases/tag/release-2026-12-17
[aws-vmspec]: https://github.com/cloud-barista/cb-spider/blob/aba506482c20f90fd0efbd9e938f9e85ea6651f5/cloud-control-manager/cloud-driver/drivers/aws/resources/VMSpecHandler.go#L52
[aws-sg]: https://github.com/cloud-barista/cb-spider/blob/aba506482c20f90fd0efbd9e938f9e85ea6651f5/cloud-control-manager/cloud-driver/drivers/aws/resources/SecurityHandler.go#L38
[gcp-compute]: https://docs.cloud.google.com/compute/docs/release-notes/
[gcp-sql]: https://docs.cloud.google.com/sql/docs/release-notes
[gcp-gke]: https://docs.cloud.google.com/kubernetes-engine/docs/release-notes
[gcp-storage]: https://github.com/googleapis/google-cloud-go/tree/storage/v1.72.0/storage
[gcp-cmek]: https://docs.cloud.google.com/compute/docs/disks/customer-managed-encryption
[gcp-sharing]: https://docs.cloud.google.com/compute/docs/disks/sharing-disks-between-vms
[gcp-maint]: https://docs.cloud.google.com/sql/docs/mandatory-maintenance
[gcp-disk]: https://github.com/cloud-barista/cb-spider/blob/aba506482c20f90fd0efbd9e938f9e85ea6651f5/cloud-control-manager/cloud-driver/drivers/gcp/resources/DiskHandler.go#L33
[gcp-db]: https://github.com/cloud-barista/cb-spider/blob/aba506482c20f90fd0efbd9e938f9e85ea6651f5/cloud-control-manager/cloud-driver/drivers/gcp/resources/RDBMSHandler.go#L672
[disk-model]: https://github.com/cloud-barista/cb-spider/blob/aba506482c20f90fd0efbd9e938f9e85ea6651f5/cloud-control-manager/cloud-driver/interfaces/resources/DiskHandler.go#L28
[ali-ecs]: https://github.com/alibabacloud-go/ecs-20140526/tree/v7.11.9
[ali-vpc]: https://github.com/alibabacloud-go/vpc-20160428/tree/v7.6.0
[ali-quota]: https://www.alibabacloud.com/help/en/ecs/user-guide/limitations
[ali-workbench]: https://www.alibabacloud.com/zh/notice/detail?_p_lc=1&id=2297&page-type=8&version=1
[tc-sdk]: https://github.com/TencentCloud/tencentcloud-sdk-go/tags
[tc-intl]: https://github.com/TencentCloud/tencentcloud-sdk-go-intl-en
[ibm-core]: https://github.com/IBM/go-sdk-core/releases/tag/v5.25.5
[ibm-net]: https://github.com/IBM/networking-go-sdk/releases/tag/v0.57.0
[ibm-iks]: https://paver.cloud.ibm.com/docs/containers?topic=containers-changelog_134
[ncp-gov]: https://guide-gov.ncloud-docs.com/docs/releasenote-20261217
[ncp-commercial]: https://guide.ncloud-docs.com/release-20261124/docs/releasenote-20261124
[ncp-nks]: https://guide.ncloud-docs.com/docs/k8s-k8srelease
[nhn-nks]: https://docs.nhncloud.com/en/Container/NKS/en/version-guide/
[nhn-compute]: https://docs.nhncloud.com/en/Compute/Compute/en/release-notes/
[nhn-network]: https://docs.nhncloud.com/en/Network/Network/en/release-notes/
[kt-d]: https://cloud.kt.com/docs/open-api-guide/d/guide/how-to-use/
[kt-g]: https://cloud.kt.com/docs/open-api-guide/g/computing/
[k8s-rest]: https://github.com/cloud-barista/cb-spider/blob/aba506482c20f90fd0efbd9e938f9e85ea6651f5/api-runtime/rest-runtime/CBSpiderRuntime.go#L579
[k8s-label]: https://github.com/cloud-barista/cb-spider/blob/aba506482c20f90fd0efbd9e938f9e85ea6651f5/cloud-control-manager/cloud-driver/interfaces/resources/NodeGroupLabelHandler.go#L27
[s3-rest]: https://github.com/cloud-barista/cb-spider/blob/aba506482c20f90fd0efbd9e938f9e85ea6651f5/api-runtime/rest-runtime/S3Rest.go#L1580
[ncp-lb]: https://github.com/cloud-barista/cb-spider/blob/aba506482c20f90fd0efbd9e938f9e85ea6651f5/cloud-control-manager/cloud-driver/drivers/ncp/resources/NLBHandler.go#L113
[nhn-lb]: https://github.com/cloud-barista/cb-spider/blob/aba506482c20f90fd0efbd9e938f9e85ea6651f5/cloud-control-manager/cloud-driver/drivers/nhn/resources/NLBHandler.go#L212
[pr2000]: https://github.com/cloud-barista/cb-spider/pull/2000
[pr2001]: https://github.com/cloud-barista/cb-spider/pull/2001
[pr2002]: https://github.com/cloud-barista/cb-spider/pull/2002
[pr2003]: https://github.com/cloud-barista/cb-spider/pull/2003
[pr2004]: https://github.com/cloud-barista/cb-spider/pull/2004
[pr2006]: https://github.com/cloud-barista/cb-spider/pull/2006
[pr2012]: https://github.com/cloud-barista/cb-spider/pull/2012
[pr2015]: https://github.com/cloud-barista/cb-spider/pull/2015
[pr2018]: https://github.com/cloud-barista/cb-spider/pull/2018
[pr2019]: https://github.com/cloud-barista/cb-spider/pull/2019
[pr2020]: https://github.com/cloud-barista/cb-spider/pull/2020
[pr2021]: https://github.com/cloud-barista/cb-spider/pull/2021
[pr2023]: https://github.com/cloud-barista/cb-spider/pull/2023
[pr2024]: https://github.com/cloud-barista/cb-spider/pull/2024
[issue1118]: https://github.com/cloud-barista/cb-spider/issues/1118
[issue1902]: https://github.com/cloud-barista/cb-spider/issues/1902
