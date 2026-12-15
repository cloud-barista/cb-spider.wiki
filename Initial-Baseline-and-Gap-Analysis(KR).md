# CB-Spider Initial Multi-Cloud Baseline & Gap Analysis

> **Language**: [English](Initial-Baseline-and-Gap-Analysis) | [한국어](#)

| 항목 | 값 |
|---|---|
| Maintained by | Codex |
| Analysis Type | Baseline |
| Report Date | 2026-12-15 KST · ISO 2026-W51 |
| Analysis Period | 최초 종합 기준선. 과거 공지 중 현행 코드에 영향을 주는 항목 및 2026-12-15 12:12 KST까지 확인된 주요 변경 포함 |
| CB-Spider Branch | `master` |
| CB-Spider Commit SHA | [`51fdd5029ed5048c7642d4345c6a4e02a5119aa4`][spider] |
| Analysis Coverage | 9개 CSP, 고정 의존성, 드라이버와 공통 인터페이스, REST/AdminWeb, 공개 릴리스·공지를 검토 |
| Verification Limitations | 정적 코드·공개 자료 기준. 계정별 API 응답, SKU 할당량, 리전별 순차 배포, 실제 장애·운영 자원 및 보안 권고의 실행 경로 도달성은 확인 불가 |

*2026-12-15 KST 판본 갱신. 영문 기본판과 한국어판을 연결하고 관리 주체를 Codex로 표기했다.*

## 1. Executive Summary

- **우선 대응** — AWS와 Alibaba Cloud의 지원 종료된 Go SDK가 VM·네트워크·디스크 등 실제 경로에 남아 있다. AWS는 기존 [#1118][issue1118]에서 잔여 범위를 추적하고 Alibaba는 ECS/VPC부터 전환 범위를 확정한다. 서비스 API 중단이나 현재 고객 장애는 확인되지 않았다. Docker 빌더는 12월 보안 수정 이전인 Go 1.26.2를 사용한다. [AWS 공지][aws-eos] · [Alibaba 공지][ali-eos] · [Dockerfile][docker] · [Go 릴리스](https://go.dev/doc/devel/release#go1.26.12)
- **운영 일정** — GCP Cloud SQL 강제 유지보수는 유지보수 창을 설정한 인스턴스에 12월 11~18일(공식 일정) 적용된다. CB-Spider의 Cloud SQL 프로비저닝 및 TLS 최근 수정과 별개로 애플리케이션 DB 연결 복구를 확인할 필요가 있다. NCP NKS 1.34는 2027년 1월, NHN NKS 1.32는 2027년 2월 28일(예정)에 지원 종료를 추적한다. [Cloud SQL 공지][gcp-maint] · [NCP NKS][ncp-nks] · [NHN NKS][nhn-nks]
- **개발 후보** — GCP Compute Engine API 기반 TPU v5e, NHN Instance v2.1/Block Storage v3, AWS EBS Multi-AZ, IBM 가속기 스펙 정규화를 등록했다. Azure 네트워크 SDK 전환에서 신규 서브넷 egress 기본값을 먼저 검증한다. [개발 후보 목록](CB-Spider-Development-Candidates(KR))

## 2. Analysis Scope & Methodology

- 소스 저장소 원격 HEAD 및 Wiki `master`를 읽고, 소스는 위 커밋으로 고정했다. `go.mod`의 요구 버전과 `go.sum`을 읽고, 드라이버 import·클라이언트 생성·호출 경로를 확인했다. 최신 안정 SDK는 조사한 모듈 경로의 안정 태그와 공식 저장소를 비교했다. 서비스별 SDK 태그와 REST API 버전을 따로 기록했다.
- Compute·가속기, 네트워크·DNS, 블록/이미지/객체 스토리지, Kubernetes, DB, 리전·존, 인증/TLS, 스펙·가격/구매 옵션을 선별 점검했다. 공지에 발표일과 적용일이 모두 있으면 구분했다. 신규 기능은 공식 GA/Preview 표기가 확인될 때 해당 표기를 사용한다.
- 2026-12-14 예비 보고서는 조사 시작 시점의 원격 Wiki와 확인 가능한 작업공간에서 찾지 못했다. 예비 보고서와 문장별 대조는 확인 불가이며, 현재 자료와 코드에서 독립적으로 기준선을 작성했다. 이후 주간 대조는 이 보고서의 조사 기준일을 출발점으로 삼는다.
- 공개 Issue·PR 및 [최신 공개 릴리스 v0.14.0][spider-release]를 검토했다. 릴리스와 분석 대상 `master`는 별도 이력이다. 라이브 리소스를 사용하는 테스트는 수행하지 않았다.

## 3. CB-Spider Current Implementation Status

| 구현 | 확인한 범위 | 영향 판단 |
|---|---|---|
| 클라우드 드라이버 | 9개 공급자 드라이버. KT는 `kt`와 `ktclassic` 디렉터리로 나뉜다. NCP VPC 드라이버는 Classic 클라이언트도 생성하며, 키 삭제의 대체 경로에서 사용한다. | 플랫폼별 인증, Zone 변환, 기존 리소스 조회를 SDK 전환 시 보존한다. |
| 공통 VM/서브넷/가속기 | [`VMReqInfo`][vm-if]의 `AssignPublicIP`, [`SubnetInfo`][vpc-if], [`VMSpecInfo.Accelerator`][spec-if]. [#1885][pr1885]에서 AWS/Azure/GCP 가속기 표시를 병합했다. | GPU/TPU/NPU 표시의 존재는 해당 장치의 VM 생성 지원과 별개다. 기존 `Gpu` 필드와 원본 스펙 JSON의 호환성이 필요하다. |
| Kubernetes | [`ClusterInfo/NodeGroupInfo`][k8s-if]와 CSP별 `ClusterHandler`. [AdminWeb 클러스터 생성 정보][admin-k8s]의 버전/이미지 선택은 드라이버 응답에 의존한다. | CSP Kubernetes 버전 일정을 공통 버전 허용 정책으로 확대할 경우 CSP별 지원 차이를 검증한다. |
| Object Storage | [`S3Manager.go`][s3]의 `NewS3Client`와 `NewS3ClientForBucketCreation`에서 `minio-go/v7` 및 SigV4 사용. Azure는 별도 Azure Blob SDK도 사용한다. | AWS SDK v1 종료 범위와 별개다. Alibaba OSS 자체의 서명 V4와 S3 호환 SigV4는 호출 계약을 따로 확인한다. |
| REST/AdminWeb | [Swagger 사양][swagger], [공통 VM 스펙 핸들러][spec-rest], [AdminWeb VM Compute][admin-spec], [VPC 생성 정보][admin-vpc] 확인. | 새로운 요청 필드를 도입할 때 기존 필드 생략, 응답 스키마, RID/zone 및 화면 기본값을 회귀 검증한다. |

## 4. CSP API & SDK Version Baseline

안정 태그는 확인한 모듈의 비교값이다. 멀티모듈 저장소 전체에 공통 버전으로 적용하지 않는다.

| CSP | 현행 서비스 API / SDK | 최신 안정 비교값 또는 공급자 공개 계약 | 출처 |
|---|---|---|---|
| AWS | EC2 Query `2016-11-15`, EKS `2017-11-01`. AWS Go v1 `v1.39.4`, Go v2 core `v1.43.8`, EC2 `v1.323.0`, EKS `v1.93.0`. | Go v1 마지막 태그 `v1.55.8`는 지원 종료. Go v2 core/EC2/EKS `v1.50.0 / v1.355.0 / v1.108.0`. ELBv2 `v1.68.0`, Route 53 `v1.75.0`, RDS `v1.138.0`, Pricing `v1.53.0`. | [EC2 API][aws-api] · [EKS API 버전][aws-eks-api] · [SDK 릴리스][aws-sdk] |
| Azure | VM ARM `2025-11-01` 및 `armcompute/v8 v8.0.0`. VNet ARM `2025-05-01` 및 `armnetwork/v9 v9.0.0`. AKS Managed Clusters `2026-02-01` 및 `armcontainerservice/v9 v9.1.0`. `azidentity v1.13.1`, `azblob v1.6.4`. | 확인한 안정 태그/요청 API VM `v9.0.1 / 2026-04-01`, VNet `v10.0.0 / 2025-07-01`, AKS v9 계열 `v9.8.0 / 2026-09-01`, Identity `v1.15.0`, Blob `v1.8.4`. Storage REST `2026-04-06` 전체 배포, `2026-10-06`은 일부 테넌트 예외. | [Compute 변경 이력][az-compute] · [Network 변경 이력][az-network] · [AKS 태그][az-aks-sdk] · [Storage API][az-storage] |
| GCP | Compute/Container/DNS `v1`, TPU AnyCall `v1`, Cloud SQL Admin `v1beta4`, Billing `v1` 및 일부 `v1beta`. `google.golang.org/api v0.272.0`, Storage `v1.56.0`, Cloud Quotas `v1.6.0`. | Go API client `v0.319.0`, Storage `v1.71.1`, Cloud Quotas `v1.14.1`. Compute Engine REST `v1`과 Cloud SQL Admin 안정 `v1`은 각각 기능 및 계약 차이를 확인해야 한다. | [Go API client][gcp-sdk] · [Go Cloud 모듈][gcp-cloudgo] · [Compute API][gcp-compute-api] · [SQL Admin v1][gcp-sql-api] |
| Alibaba | ECS `2014-05-26`, VPC `2016-04-28`, ACK `2015-12-15`. V1 `v1.63.103`. V2 ECS `v4.0.1`, VPC `v6.4.0`, ACK `v4.5.8`. | V2 안정 ECS `v7.11.8`, VPC `v7.5.1`, ACK `v8.3.3`. V1 `v1.63.107` 태그는 지원 종료 상태를 바꾸지 않는다. | [SDK 지원 매트릭스][ali-matrix] · [ECS SDK][ali-ecs] · [VPC SDK][ali-vpc] · [ACK SDK][ali-ack] |
| Tencent | CVM/VPC/CBS `2017-03-12`, CLB `2018-03-17`, TKE `2018-05-25`. CVM `v1.0.1064`, VPC `v1.3.134`, CLB `v1.0.415`, common `v1.3.136`, TKE 국제 SDK `v3.0.1453+incompatible`. | CVM `v1.3.230`, VPC `v1.3.226`, CLB `v1.3.231`, common `v1.3.233`, 국제 SDK `v3.0.1544+incompatible`. 국내용 TKE 태그와 국제용 호출은 독립 검증 대상. | [Go SDK][tc-sdk] · [국제 SDK][tc-intl] · [Cloud API][tc-api] |
| IBM | VPC REST `/v1`, Go v0.82.1에서 기본 날짜 `2026-04-07`. Core `v5.25.1`, network `v0.56.1`, Databases `v0.8.1`. | VPC `v0.93.0` 기본 날짜 `2026-10-06`, core `v5.25.4`, network `v0.56.4`, Databases `v0.8.3`. API 변경은 날짜별로 적용된다. | [현행 SDK 생성 코드][ibm-old] · [최신 SDK 생성 코드][ibm-new] · [API 변경 이력][ibm-api] |
| NCP | `vserver/v2`, `vpc/v2`, `vloadbalancer`, `vnks/v2` 계열. 공식 Go SDK `ncloud-sdk-go-v2 v1.6.30`. | `v1.6.32`. 비교 범위에서 NKS 관리형 Add-on, 멀티존 LB 서브넷 목록, node pool Zone 정보, Pod Identity 자격 증명 공급자 및 동시 갱신 변경을 확인했다. | [공식 태그 간 비교][ncp-sdk] · [Server API][ncp-server] · [NKS API][ncp-nks-api] |
| NHN | 커뮤니티 `nhncloud-sdk-go v0.0.3`. Nova Instance v2, Image v2, Neutron v2.0, `volumev2` 클라이언트. NKS는 드라이버 SDK의 `NewContainerInfraV1` 경로도 사용. | 공급자 공식 공개 API는 Instance v2.1, Block Storage v3, NKS Public API v2, Object Storage S3 호환을 문서화. 공급자 공식 범용 IaaS Go SDK는 공개 배포 목록에서 확인 불가. 커뮤니티 안정 태그 비교값은 `v0.0.3`. | [NHN 공식 API][nhn-api] · [커뮤니티 Go SDK][nhn-sdk] |
| KT | D1 `ktcloudvpc-sdk-go v0.0.0-20260713072217-58ff4a0ab139`의 Compute v2 계열, Network v2.0, Image v2 계열, Volume v2, LB v1. Classic `ktcloud-sdk-go v0.2.1-0.20251103105234-6cbc5279b7fb`로 Zone에 따라 Server/LB v1·v2. | 공식 @D OpenStack 호환 REST 및 @G API 확인. 범용 공식 Go SDK 및 날짜가 있는 공개 API 변경 이력은 확인 불가. 커뮤니티 D1 기본 공개 해시는 고정 버전과 일치. Classic 안정 태그 `v0.2.0`은 사용 중인 pseudo-version보다 오래됐다. | [@D API][kt-d] · [@G API][kt-g] · [D1 커뮤니티 SDK][kt-sdk] · [Classic 커뮤니티 SDK][kt-classic-sdk] |

## 5. CSP별 기술 격차 분석

| CSP / 영역 | 공식 변경 및 시점 | 확인한 CB-Spider 경로 | 영향·대응 | 우선순위 |
|---|---|---|---|---|
| AWS · Compute/Network/Storage/인증 | Go v1 지원 종료 2025-07-31. 새 v2 EC2에는 2026-12-14 자격 증명 캐시 갱신 변경. | [`AwsDriver.go`][aws-driver]의 `newAWSSession`, `ConnectCloud`; [VM `StartVM`][aws-vm], [NLB `CreateNLB`][aws-nlb], [Disk `CreateDisk`][aws-disk], [EKS `AddNodeGroup`][aws-eks]. VMSpec의 일부는 이미 EC2 v2를 사용. | 잔여 v1을 서비스별로 전환. 인증/리전·오류 분류·페이지네이션·waiter·기본 HTTP 타임아웃 회귀. AWS API 중단 증거는 없다. [AWS EOL][aws-eos] · [EC2 변경 이력][aws-ec2-sdk] | P0 |
| AWS · Storage/Network/Kubernetes | EBS Multi-AZ 공식 공지 2026-11-30. EC2 SDK에 지원 12-01 및 예약 볼륨 매개변수 12-10. NLB QUIC CID 암호화 SDK 12-10, 서비스 공지 12-11. EKS `DescribeUpdate`에 플랫폼 버전 정보 12-14. | [`CreateDisk`][aws-disk]는 단일 AZ 요청과 디스크 유형 검증 사용. [`CreateNLB`][aws-nlb]와 [EKS 업데이트 조회][aws-eks-update]는 v1 서비스 경로를 사용. | Multi-AZ와 Adaptive Volume 제약을 별도 테스트. NLB QUIC CID는 현재 NLB 요청 스키마와 키 관리 모델을 검토하고 기존 TCP/UDP 요청을 회귀 검증. EKS 새 필드 소비는 기능 후보. [EBS 공지][aws-ebs] · [EBS 유형 제약][aws-ebs-type] · [NLB 공지][aws-quic] · [EKS 릴리스][aws-sdk] | P2 |
| Azure · Network/보안 | 2026-03-31 이후 출시 API의 신규 VNet 서브넷은 기본 private. Basic LB는 2025-09-30 종료. Blob TLS 1.0/1.1은 2026-02-03 종료. | [`CreateVPC`, `AddSubnet`][az-vpc-code] 요청에 `DefaultOutboundAccess` 지정 없음. [NLB][az-nlb]와 [Public IP][az-ip] 신규 생성은 Standard SKU 지정. | 고정 VNet API는 `2025-05-01`. 신규 API 선택 시 Public IP 유무·명시적 NAT/egress·기존 VNet 수정에 대한 회귀 테스트가 필요하다. Standard 생성 경로를 유지. [Outbound 정책][az-egress] · [Basic LB][az-basic] · [Blob TLS][az-tls] | P1 |
| Azure · Kubernetes/가속기 | AKS Azure Linux 2.0 지원 2025-11-30 종료, 이미지 제거 시작 2026-10-31. NP FPGA 2027-05-31 종료 예정. | [Cluster `createCluster`, `AddNodeGroup`][az-k8s]는 Linux 타입을 설정하며 `OSSKU`를 명시하지 않는다. | 기존 Azure Linux 2.0 풀이 있을 때 scale/reimage 위험 확인. 공급자 기본 OS를 가정하지 않고 풀 응답과 버전별 정책을 검증. NP는 실제 사용 자원 확인이 선행된다. [AKS 노드 이미지][az-node] · [VM 시리즈 일정][az-vm-eol] | P1 |
| GCP · TPU/Compute/Storage | 2026-12-10 Compute Engine API에서 TPU v5e와 멀티호스트 슬라이스 지원 발표. 같은 날 A4 Hyperdisk Throughput GA. | [TPU AnyCall][gcp-any]은 TPU REST v1 및 고정 `v3-8` 요청. [VM `StartVM`][gcp-vm]은 Compute `Instances.Insert`. [VMSpec][gcp-spec]은 Zone별 MachineTypes 및 가속기 메타데이터를 읽는다. | TPU 단일 VM과 멀티호스트 수명을 공통 VM 모델에서 어떻게 표현할지 설계. Hyperdisk는 머신별 유형·IOPS/throughput 노출과 기존 디스크 동작 검증. [Compute 릴리스][gcp-compute] · [TPU 이전 경로][gcp-tpu] | P2 |
| GCP · Database/인증 | Cloud SQL 강제 유지보수 2026-12-01 시작, 기존 유지보수 창 대상 12-11~18 진행. Go API client v0.319.0(공식 GitHub 날짜 12-14)은 기본 HTTP 리디렉션 처리를 변경. | [Cloud SQL `CreateRDBMS`, `GetRDBMS`][gcp-rdb]는 `v1beta4`. [#1993][pr1993]의 Edition/TLS 수정이 기준 HEAD에 포함. | 서비스 유지보수는 DB 연결과 트랜잭션 재시도 관점에서 점검. SDK 전환은 토큰 갱신, 허용 endpoint/redirect, 타임아웃 및 최소 권한 회귀와 함께 진행. [유지보수][gcp-maint] · [SDK][gcp-sdk] | P1 |
| Alibaba · Compute/Network/IAM | V1 Go SDK 2025-03-01 종료. 2025-12-20 UTC+8부터 RAM 권한이 없는 ECS `DescribeInstances`, `DescribeDisks`가 HTTP 403/`Forbidden.RAM`을 반환. | [`AlibabaDriver.go`][ali-driver]가 ECS/VPC V1과 V2를 함께 초기화. [`ListVM`][ali-vm]이 [V1 Describe 헬퍼][ali-common]를 사용하며 VM 상세도 디스크 조회를 수행. | v2 우선 전환. 권한 부족과 빈 목록을 구분하고 403/429/5xx, 페이지, 요청 ID, 실패 시 보상 처리, 기존 IID를 검증. [SDK 종료][ali-eos] · [권한 공지][ali-ram] | P0 |
| Alibaba · Storage/리전 | 2026-09-10 일부 리전 ECS 스냅샷 정책에 태그 연결 API 도입, 10-08 전체 리전 공지. 공식 리전 문서 12-11 갱신. OSS Signature V1 단계적 제한은 2025-03-01 및 09-01 적용. | VM/이미지/디스크 경로와 [공통 S3 클라이언트][s3] 확인. 12-11 리전 문서의 배포 차분은 확인 불가. | 태그 정책으로 스냅샷 일관성 후보 평가. OSS 자체 V1 사용 발견 시 이전. 현재 CB-Spider 호환 경로는 SigV4이며 신규 버킷·리전 서명을 회귀 검증. [ECS 릴리스][ali-ecs-notes] · [리전][ali-regions] · [OSS 공지][ali-oss] | P2 |
| Tencent · Security/Pricing | 일부 CVM Describe/InquiryPrice 인증 강화 2025-06-30. 중국 본토 외 지역(서울 포함) TencentCloud API TLS 1.0/1.1 종료 2026-12-01 00:00 UTC+8. | [`TencentDriver.go`][tc-driver]의 CVM/VPC/CLB/TKE 클라이언트 및 [`GetPriceInfo`][tc-price]의 `DescribeZoneInstanceConfigInfos`. 드라이버에서 구형 TLS 강제 설정을 찾지 못했다. | 제한된 CAM 역할, TLS ≥1.2, 배포 프록시, 서울 지역 endpoint, SDK 오류 구분을 검증. 새 태그만으로 프로덕션 장애를 판정할 수 없다. [CAM 공지][tc-cam] · [TLS 공지][tc-tls] | P1 |
| IBM · Compute/Network/Storage | 2026-12-08 모든 리전에 Flex 96/128 vCPU 예약 지원. API 공지는 향후 `InstanceProfile.zones` 추가와 날짜별 비동기 DELETE 204→202를 예고. | [`IBMCloudDriver.ConnectCloud`][ibm-driver]는 SDK 기본 API 날짜 사용. [`ListVMSpec`, `setVmSpecInfo`][ibm-spec]와 [`DeleteDisk`][ibm-disk]를 확인했다. Disk 삭제는 이미 404까지 대기. | 버전 날짜 변경과 필드 누락/추가에 대한 mock을 검증. Flex 예약은 VM 생성과 독립 기능. Gaudi/MI300X 노출은 SDK 응답과 Zone을 확인한 후 정규화. [VPC 릴리스][ibm-release] · [API 변경][ibm-api] · [가속기][ibm-accel] | P2 |
| NCP · Compute/Kubernetes | Classic 전체 고객의 Server 생성 한도 상향 제한 2026-03-01. 공급자 FAQ의 Classic 신규 생성 제한은 해당 공지의 고객 범위를 따른다. VPC는 서버 v2. NKS v1.34 지원 종료 2027-01. | [`NCPDriver.ConnectCloud`][ncp-driver]는 Classic 클라이언트도 생성하며 [`StartVM`][ncp-vm]은 VPC vserver 경로를 사용. [`CreateCluster`, `AddNodeGroup`][ncp-cluster]와 Add-on 구현이 존재. | VPC 신규 생성과 Classic 키 관리의 대체 경로를 분리 검증. v1.6.32의 멀티존 서브넷 및 Add-on 변경을 현행 구현과 비교하고 v1.34 선택·오류 표시를 점검. [Classic 공지][ncp-classic] · [공식 FAQ][ncp-faq] · [NKS][ncp-nks] · [SDK diff][ncp-sdk] | P1 |
| NHN · Compute/Storage/Kubernetes | 2026-10-27 Instance API v2.1과 Block Storage API v3 공개. 공급자는 기존 v2 병행 사용 명시. 11-24 NKS v1.36.4, 플랫폼 `1.202611.0` 지원. | [`NHNDriver.go`][nhn-driver]의 `getVMClient`, `getVolumeClient`; [VM `StartVM`][nhn-vm] 및 [Disk `DeleteDisk`][nhn-disk]. | 리전별 서비스 카탈로그를 비교해 Nova와 Cinder를 단계 전환. 페이지 limit 기본값 100인 응답, 이미지/볼륨 attach 관련 확장, snapshot 및 상태 대기를 회귀 검증. [Compute][nhn-compute] · [Block Storage][nhn-block] · [NKS 릴리스][nhn-k8s-release] | P2 |
| KT · Compute/Network/Storage/API | @D 토큰 기반 OpenStack 호환 API 및 @G Classic OpenAPI 공개. 날짜가 명시된 지원 종료나 새 안정 Go SDK 공지는 확인 불가. | [D1 `getVMClient`, `getVolumeClient`, `getNLBClient`][kt-driver]는 Zone을 카탈로그 리전 선택에 사용. [Classic `getVMClient`, `getNLBClient`][kt-classic]는 M2와 일반 Zone을 분기. | D1 카탈로그 경로, Classic Zone별 버전, 인증 만료, VM 삭제 후 디스크 상태를 각각 계약 테스트. 공지 확인 전 API 버전 변경 필요성을 확정하지 않는다. [@D API][kt-d] · [@G API][kt-g] · [디스크 운영 문서][kt-disk-wiki] | P2 |

## 6. Critical Issues & Technical Debt

| 우선순위 | 항목 | 검증 상태와 대응 |
|---|---|---|
| P0 | AWS·Alibaba 지원 종료 SDK | 서비스별 호출 인벤토리를 유지하고 단계별 전환. 지역/권한 오류를 그대로 전달하고 기존 정상 응답을 보존한다. AWS 기존 이슈 [#1118][issue1118]. |
| P1 | Cloud SQL 유지보수 및 연결 복구 | 유지보수 창 적용 대상의 약점은 서비스 일정에서 확인했다. 실제 가입 계정의 영향/중단은 확인 불가. DB 연결 회복, 타임아웃, 재시도와 TLS 회귀를 검증한다. [GCP 공지][gcp-maint] · [#1993][pr1993] |
| P1 | SDK/API 인증 호환성 | Alibaba RAM 403, Tencent TLS 종료 및 CAM 정책, Azure Blob TLS 1.2를 mock과 사내 배포 경로별로 확인한다. 단순 모듈 버전 차이보다 호출 경로와 실제 정책에 우선순위를 둔다. [RAM][ali-ram] · [Tencent TLS][tc-tls] · [Blob TLS][az-tls] |
| P1 | NCP/NHN 등록된 VPC에서 NLB 생성 | 기존 공개 [#1902][issue1902]가 Open. VPC CSP ID가 등록된 케이스와 신규 생성 NameId 케이스의 동작을 같이 검증한다. |
| P1 | IBM IAM 캐시 자격 증명 회전 | 기존 공개 [#1777][issue1777]가 Open. 자격 증명 회전, 캐시 상한 및 동시성 검증이 남아 있다. |
| P1 | GCP AnyCall 자격 증명 처리 검토 | 정적 검토에서 민감 정보의 저장·표시 범위를 축소할 필요를 확인했다. 운영 노출 여부는 확인 불가. 접근 제어 및 민감 값 마스킹/보존 정책을 소유자와 검토한다. |

### 공개 Go 보안 권고 대조

`go.mod`에 선언된 227개 모듈 버전을 OSV에서 대조했다. 별칭 중복을 제거한 결과 네 개 모듈에 아래 권고가 매칭됐다. 소스에서 명시적으로 import하는지와 실행 경로 도달성은 별도 판단이다. 실제 배포 바이너리의 Go 빌드 버전은 확인 불가다.

| 의존성 | 근거와 후속 검증 |
|---|---|
| `github.com/aws/aws-sdk-go v1.39.4` | AWS S3 Crypto 권고 집합이 모듈 버전에 해당한다. 해당 패키지를 프로젝트 소스가 직접 import하는 곳은 찾지 못했으며 일반 S3 요청은 `minio-go/v7` 사용이 확인됐다. CAM-0001에서 잔여 호출 도달성 검증. [GO-2022-0635](https://pkg.go.dev/vuln/GO-2022-0635) · [GO-2022-0646](https://pkg.go.dev/vuln/GO-2022-0646) |
| `golang.org/x/crypto v0.58.0` | OpenPGP 권고가 매칭됐다. 해당 패키지 직접 import는 찾지 못했다. 바이너리에서 전이 도달성 확인. [GO-2026-5932](https://pkg.go.dev/vuln/GO-2026-5932) |
| `github.com/labstack/echo/v4 v4.16.1` | REST 모듈 의존성 확인. 관련 미들웨어 직접 사용은 찾지 못했고 배포별 적용은 확인 불가. 수정판 v4.16.3 이상에서 REST와 프록시 경계 회귀 검증. [GO-2026-6872](https://pkg.go.dev/vuln/GO-2026-6872) · [GO-2026-6875](https://pkg.go.dev/vuln/GO-2026-6875) |
| `golang.org/x/net v0.61.0` 및 Go 툴체인 | x/net 권고 네 건이 버전상 매칭된다. 새 HTTP 권고 둘의 수정판은 x/net v0.64.0 및 Go 1.26.12/1.27.5. [Dockerfile][docker]의 빌더는 `golang:1.26.2`에 고정되어 있어 이 경로의 기본 빌드를 재검증한다. CI는 `go-version-file`을 사용한다. [GO-2026-6860](https://pkg.go.dev/vuln/GO-2026-6860) · [GO-2026-6866](https://pkg.go.dev/vuln/GO-2026-6866) · [GO-2026-7051](https://pkg.go.dev/vuln/GO-2026-7051) · [GO-2026-7052](https://pkg.go.dev/vuln/GO-2026-7052) · [Go 릴리스](https://go.dev/doc/devel/release) |

## 7. API & SDK Deprecation Tracker

현재 상태와 근거는 [누적 API & SDK Deprecation Tracker](API-and-SDK-Deprecation-Tracker(KR))에 기록했다. AWS·Alibaba 종료 SDK는 호출 제거까지, 가까운 NCP/NHN Kubernetes 지원 종료는 후속 주간 보고서에서 반복 확인한다. GCP T4/P4는 2027-08-01까지 추적하고 AKS와 EKS 구형 이미지의 현재 사용 여부는 운영팀 확인 범위로 둔다.

## 8. CB-Spider Development Candidates

| 신규 등록 ID | 후보 | 우선순위 |
|---|---|---|
| CAM-0001, CAM-0002 | AWS 잔여 Go SDK v1 전환, Alibaba ECS/VPC 중심 Go SDK V2 전환 | P0 |
| CAM-0003, CAM-0004 | Azure 신규 VNet egress 계약, GCP TPU v5e Compute 경로 | P1 / P2 |
| CAM-0005, CAM-0006 | NHN Nova v2.1/Cinder v3, NCP NKS SDK 멀티존/Add-on 호환 | P2 / P2 |
| CAM-0007, CAM-0008 | IBM 가속기 스펙/Zone 및 날짜 고정, Tencent TLS/CAM 회귀 | P2 / P1 |
| CAM-0009, CAM-0010 | KT D1/Classic 계약 고정, AWS EBS Multi-AZ/Adaptive | P2 / P2 |
| CAM-0011 | Go 툴체인과 HTTP 의존성의 보안 수정판 검증 | P1 |

제안 범위, 수용 기준, 테스트 및 이슈 연계는 [개발 후보 목록](CB-Spider-Development-Candidates(KR))과 [Issue Tracking Status](Multi-Cloud-Issue-Tracking-Status(KR))에 기록했다.

## 9. Priority-based Development Roadmap

- **P0** — AWS [#1118][issue1118]의 서비스별 v1 목록과 전환 PR로 이미 해결된 부분을 대조. Alibaba VM/디스크의 `Describe*` 및 RAM 403 처리를 첫 단계로 전환 검토. 진행 기준은 활성 legacy 호출 삭제 및 허용·거부·빈 목록·페이지 경계 테스트 통과.
- **P1** — Cloud SQL 유지보수 영향이 있는 연결의 복구 확인. Azure 신규 VNet/API 전환 시 egress·AKS OS SKU 조합 검증. NCP·NHN의 NKS 지원 종료 관련 운영 버전 확인. Tencent CAM/TLS, IBM IAM 캐시, NCP/NHN 등록 VPC NLB 회귀 검증. 보안 권고의 도달성 및 패치 우선순위 확인.
- **P2** — TPU v5e, NHN Instance v2.1/Cinder v3, IBM 가속기/Zone, AWS EBS Multi-AZ, KT 계약 테스트를 mock/계약 fixture로 구체화. 보완 작업은 후보 ID를 유지한다.
- **P3** — Alibaba 태그 스냅샷 정책, AWS QUIC CID, Azure NP 및 GCP GPU 교체 가이드의 수요와 운영 적용 여부를 추적한다.

## 10. CSP별 조사 상태 및 확인 한계

| CSP | 이번에 확인한 범위 | 확인 불가 또는 미완료 |
|---|---|---|
| AWS | SDK EOL, SDK 릴리스, EC2/EBS/NLB/EKS, 현행 S3 경로, 가격 SDK import | 실제 리전별 SKU·계정 제한 및 S3/RDS 세부 옵션 전체 비교 미완료 |
| Azure | VM/VNet/AKS 태그와 REST 날짜, egress, TLS, Basic SKU, VM 은퇴 일정 | 계정별 기존 Basic 자원/기존 풀, AKS 다른 major 경로 전체 및 신규 API egress 실응답 확인 불가 |
| GCP | Compute/가속기/GKE, Cloud SQL, Go API·Storage, TPU AnyCall | 고객 DB 영향 및 멀티호스트 TPU/Hyperdisk 리전 CSV 전체 검증 미완료 |
| Alibaba | ECS/VPC/ACK SDK 및 RAM, ECS 스냅샷·리전, OSS 서명 제한 | 12-11 리전 문서의 이전판 차이 확인 불가. SLB/RDS/가격·보조 SDK 전수 차분 미완료 |
| Tencent | CVM/VPC/CLB/TKE API·태그, CAM/TLS, 가격 조회 경로 | 모듈별 안정 태그는 확인. 전 서비스 API 변경 로그, 국제 TKE 기능 차이 및 COS 실호출 미완료 |
| IBM | VPC API/SDK 기본 날짜, Flex 예약, 가속기/Zone, DELETE 예고, IAM Issue | 202 전환 일정 및 계정 전용 SKU 확인 불가. DNS/COS/DB/IKS 세부 차분 미완료 |
| NCP | Classic 공지, VPC Server, NKS API 및 SDK 비교 | 1.33 지원표의 날짜/기술지원 열 표기가 상충해 재확인 필요. 모든 리전과 신구 Classic 권한의 실제 응답 확인 불가 |
| NHN | 공식 Instance/Image, 네트워크·LB, Block Storage, NKS API와 커뮤니티 Go 클라이언트 | 범용 공식 Go SDK와 계정별 v2.1/v3 서비스 카탈로그 확인 불가 |
| KT | @D/@G 공식 API 및 분리된 커뮤니티 Go 클라이언트 | 공식 범용 Go SDK·종료 일정·날짜별 변경 이력 확인 불가. 신규 변경 존재 여부 미확인 |

이 표의 **조사 미완료**는 추가 확인 범위가 남아 있다는 뜻이다. **확인 불가**는 공개 자료나 승인된 정적 조사 범위로 판단할 수 없다는 뜻이다. 개별 항목의 **변경 없음**은 버전·공지·코드 비교에서 동일 결과를 확인한 경우에만 기록한다.

## 11. Official References

- CB-Spider 고정 소스, 의존성, 릴리스와 공개 이슈. [커밋][spider] · [go.mod][gomod] · [go.sum][gosum] · [v0.14.0][spider-release] · [Issue Tracking Status](Multi-Cloud-Issue-Tracking-Status(KR))
- CSP별 API, 릴리스, SDK, 보안/지원 종료 공지. [Official CSP References](Official-CSP-References(KR))

[spider]: https://github.com/cloud-barista/cb-spider/tree/51fdd5029ed5048c7642d4345c6a4e02a5119aa4
[gomod]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/go.mod
[gosum]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/go.sum
[docker]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/Dockerfile#L7
[spider-release]: https://github.com/cloud-barista/cb-spider/releases/tag/v0.14.0
[issue1118]: https://github.com/cloud-barista/cb-spider/issues/1118
[issue1902]: https://github.com/cloud-barista/cb-spider/issues/1902
[issue1777]: https://github.com/cloud-barista/cb-spider/issues/1777
[pr1885]: https://github.com/cloud-barista/cb-spider/pull/1885
[pr1993]: https://github.com/cloud-barista/cb-spider/pull/1993
[aws-eos]: https://aws.amazon.com/blogs/developer/announcing-end-of-support-for-aws-sdk-for-go-v1-on-july-31-2025/
[aws-api]: https://docs.aws.amazon.com/ec2/latest/devguide/Query-Requests.html
[aws-eks-api]: https://docs.aws.amazon.com/sdk-for-ruby/v2/api/
[aws-sdk]: https://github.com/aws/aws-sdk-go-v2/releases/tag/release-2026-12-14
[aws-ec2-sdk]: https://github.com/aws/aws-sdk-go-v2/blob/service/ec2/v1.355.0/service/ec2/CHANGELOG.md
[aws-ebs]: https://aws.amazon.com/about-aws/whats-new/2026/11/ebs-multi-az-volumes/
[aws-ebs-type]: https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volume-types.html
[aws-quic]: https://aws.amazon.com/about-aws/whats-new/2026/12/nlb-supports-quic-cid-encryption/
[aws-al2]: https://docs.aws.amazon.com/eks/latest/userguide/eks-ami-deprecation-faqs.html
[az-compute]: https://github.com/Azure/azure-sdk-for-go/blob/sdk/resourcemanager/compute/armcompute/v9.0.1/sdk/resourcemanager/compute/armcompute/CHANGELOG.md
[az-network]: https://github.com/Azure/azure-sdk-for-go/blob/sdk/resourcemanager/network/armnetwork/v10.0.0/sdk/resourcemanager/network/armnetwork/CHANGELOG.md
[az-aks-sdk]: https://github.com/Azure/azure-sdk-for-go/tree/sdk/resourcemanager/containerservice/armcontainerservice/v9.8.0/sdk/resourcemanager/containerservice/armcontainerservice
[az-storage]: https://learn.microsoft.com/en-us/rest/api/storageservices/versioning-for-the-azure-storage-services
[az-egress]: https://learn.microsoft.com/en-us/azure/virtual-network/ip-services/default-outbound-access
[az-basic]: https://learn.microsoft.com/en-us/azure/load-balancer/skus
[az-tls]: https://learn.microsoft.com/en-us/azure/storage/common/transport-layer-security-configure-migrate-to-tls2
[az-node]: https://learn.microsoft.com/en-us/azure/aks/node-images
[az-vm-eol]: https://learn.microsoft.com/en-us/azure/virtual-machines/sizes/lifecycle/retirements-and-capacity-restrictions
[gcp-sdk]: https://github.com/googleapis/google-api-go-client/releases/tag/v0.319.0
[gcp-cloudgo]: https://github.com/googleapis/google-cloud-go/releases
[gcp-compute-api]: https://docs.cloud.google.com/compute/docs/reference/rest/v1
[gcp-sql-api]: https://docs.cloud.google.com/sql/docs/mysql/admin-api/rest
[gcp-compute]: https://docs.cloud.google.com/compute/docs/release-notes
[gcp-tpu]: https://docs.cloud.google.com/tpu/docs/tpus-in-compute-engine
[gcp-maint]: https://docs.cloud.google.com/sql/docs/mandatory-maintenance
[gcp-t4]: https://docs.cloud.google.com/compute/docs/eol/t4-eos
[gcp-p4]: https://docs.cloud.google.com/compute/docs/eol/p4-eos
[gcp-gke]: https://docs.cloud.google.com/kubernetes-engine/docs/release-notes-new-features
[gcp-cloudsql-notes]: https://docs.cloud.google.com/sql/docs/release-notes
[ali-eos]: https://www.alibabacloud.com/en/notice/announcing_endofsupport_for_the_alibaba_cloud_v1_golang_sdk_effective_march_1_2025_3d3
[ali-matrix]: https://www.alibabacloud.com/help/en/sdk/product-overview/alibaba-cloud-sdk-version-matrix
[ali-ecs]: https://github.com/alibabacloud-go/ecs-20140526/tree/v7.11.8
[ali-vpc]: https://github.com/alibabacloud-go/vpc-20160428/tree/v7.5.1
[ali-ack]: https://github.com/alibabacloud-go/cs-20151215/tree/v8.3.3
[ali-ram]: https://www.alibabacloud.com/help/en/ecs/announcement-of-changes-to-the-authentication-mechanism-for-alibaba-cloud-ecs-query-type-apis
[ali-ecs-notes]: https://www.alibabacloud.com/help/en/ecs/release-notes
[ali-regions]: https://www.alibabacloud.com/help/en/ecs/user-guide/regions-and-zones
[ali-oss]: https://www.alibabacloud.com/en/notice/notice_on_the_discontinuation_of_the_oss_v1_signature_algorithm_40f
[tc-sdk]: https://github.com/TencentCloud/tencentcloud-sdk-go/tags
[tc-intl]: https://github.com/TencentCloud/tencentcloud-sdk-go-intl-en
[tc-api]: https://proxy-hk.tencentcloud.com/document/product/1080/38765
[tc-cam]: https://proxy-hk.tencentcloud.com/document/product/213/69952
[tc-tls]: https://www-sg.tencentcloud.com/announce/detail/101507
[ibm-old]: https://github.com/IBM/vpc-go-sdk/blob/v0.82.1/vpcv1/vpc_v1.go
[ibm-new]: https://github.com/IBM/vpc-go-sdk/blob/v0.93.0/vpcv1/vpc_v1.go
[ibm-api]: https://cloud.ibm.com/docs/vpc?topic=vpc-api-change-log
[ibm-release]: https://cloud.ibm.com/docs/vpc?topic=vpc-release-notes
[ibm-accel]: https://cloud.ibm.com/docs/vpc?topic=vpc-accelerated-profile-family
[ncp-sdk]: https://github.com/NaverCloudPlatform/ncloud-sdk-go-v2/compare/v1.6.30...v1.6.32
[ncp-server]: https://api.ncloud-docs.com/docs/en/compute-vserver-server-createserverinstances
[ncp-nks-api]: https://api.ncloud-docs.com/docs/en/nks-createcluster
[ncp-classic]: https://www.ncloud.com/support/notice/all/2129
[ncp-faq]: https://www.ncloud.com/support/faq/prod/3538?categoryCode2=SVR
[ncp-nks]: https://guide.ncloud-docs.com/docs/k8s-k8srelease
[nhn-api]: https://docs.nhncloud.com/en/nhncloud/en/public-api/service-api/
[nhn-sdk]: https://github.com/cloud-barista/nhncloud-sdk-go/tree/v0.0.3
[nhn-compute]: https://docs.nhncloud.com/en/Compute/Compute/en/release-notes/
[nhn-block]: https://docs.nhncloud.com/en/Storage/Block%20Storage/en/release-notes/
[nhn-k8s-release]: https://docs.nhncloud.com/en/Container/NKS/en/release-notes/
[nhn-nks]: https://docs.nhncloud.com/en/Container/NKS/en/version-guide/
[kt-d]: https://cloud.kt.com/docs/open-api-guide/d/guide/how-to-use/
[kt-g]: https://cloud.kt.com/docs/open-api-guide/g/computing/
[kt-sdk]: https://github.com/cloud-barista/ktcloudvpc-sdk-go/tree/58ff4a0ab139
[kt-classic-sdk]: https://github.com/cloud-barista/ktcloud-sdk-go/tree/6cbc5279b7fb
[kt-disk-wiki]: https://github.com/cloud-barista/cb-spider/wiki/Disk-Management-Guide
[vm-if]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/interfaces/resources/VMHandler.go#L44
[vpc-if]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/interfaces/resources/VPCHandler.go#L32
[spec-if]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/interfaces/resources/VMSpecHandler.go#L14
[k8s-if]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/interfaces/resources/ClusterHandler.go#L71
[admin-k8s]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/api-runtime/rest-runtime/admin-web/AdminWeb-Cluster-CreateInfo.go#L49
[s3]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/api-runtime/common-runtime/S3Manager.go#L288
[swagger]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/api/swagger.yaml
[spec-rest]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/api-runtime/common-runtime/VMSpecHandler.go
[admin-spec]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/api-runtime/rest-runtime/admin-web/AdminWeb-VMCompute.go#L98
[admin-vpc]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/api-runtime/rest-runtime/admin-web/AdminWeb-VPC-CreateInfo.go#L33
[aws-driver]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/aws/AwsDriver.go#L95
[aws-vm]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/aws/resources/VMHandler.go#L97
[aws-disk]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/aws/resources/DiskHandler.go#L46
[aws-nlb]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/aws/resources/NLBHandler.go#L386
[aws-eks]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/aws/resources/ClusterHandler.go#L1124
[aws-eks-update]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/aws/resources/ClusterHandler.go#L1568
[az-vpc-code]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/azure/resources/VPCHandler.go#L73
[az-nlb]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/azure/resources/NLBHandler.go#L203
[az-ip]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/azure/resources/PublicIPHandler.go#L57
[az-k8s]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/azure/resources/ClusterHandler.go#L1490
[gcp-any]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/gcp/resources/AnyCallHandler.go#L119
[gcp-vm]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/gcp/resources/VMHandler.go#L44
[gcp-spec]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/gcp/resources/VMSpecHandler.go#L30
[gcp-rdb]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/gcp/resources/RDBMSHandler.go#L309
[ali-driver]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/alibaba/AlibabaDriver.go#L108
[ali-vm]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/alibaba/resources/VMHandler.go#L865
[ali-common]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/alibaba/resources/CommonHandler.go#L451
[tc-driver]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/tencent/TencentDriver.go#L104
[tc-price]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/tencent/resources/PriceInfoHandler.go#L47
[ibm-driver]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/ibm/IBMCloudDriver.go#L107
[ibm-spec]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/ibm/resources/VMSpecHandler.go#L27
[ibm-disk]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/ibm/resources/DiskHandler.go#L200
[ncp-driver]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/ncp/NCPDriver.go#L202
[ncp-vm]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/ncp/resources/VMHandler.go#L59
[ncp-cluster]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/ncp/resources/ClusterHandler.go#L125
[nhn-driver]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/nhn/NHNDriver.go#L178
[nhn-vm]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/nhn/resources/VMHandler.go#L92
[nhn-disk]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/nhn/resources/DiskHandler.go#L275
[kt-driver]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/kt/KTDriver.go#L206
[kt-classic]: https://github.com/cloud-barista/cb-spider/blob/51fdd5029ed5048c7642d4345c6a4e02a5119aa4/cloud-control-manager/cloud-driver/drivers/ktclassic/KTClassicDriver.go#L75
