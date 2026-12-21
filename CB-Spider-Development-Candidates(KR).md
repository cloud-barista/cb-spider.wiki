# CB-Spider Development Candidates

> **Language**: [English](CB-Spider-Development-Candidates) | [한국어](#)

이 목록은 2026-12-21 KST에 갱신했다. 후보 ID는 후속 보고서에서도 유지한다. 기존 관련 작업과 연결된 경우 같은 변경을 신규 이슈로 제안하지 않는다.

| ID | CSP | 기술 영역 | 개발 후보 | 최초 발견일 | 최근 확인일 | 우선순위 | 상태 | 관련 Issue/PR | 근거 |
|---|---|---|---|---|---|---|---|---|---|
| CAM-0001 | AWS | SDK | 잔여 Go SDK v1 서비스별 마이그레이션 | 2026-12-15 | 2026-12-21 | P0 | Issue Registered | [#1118](https://github.com/cloud-barista/cb-spider/issues/1118), [#1885](https://github.com/cloud-barista/cb-spider/pull/1885) | [AWS EOL](https://aws.amazon.com/blogs/developer/announcing-end-of-support-for-aws-sdk-for-go-v1-on-july-31-2025/) |
| CAM-0002 | Alibaba | SDK/IAM | V2 전환 및 기존 ECS Describe 권한 오류 계약 | 2026-12-15 | 2026-12-21 | P0 | New | [#1113](https://github.com/cloud-barista/cb-spider/pull/1113) 관련 선행 작업 | [SDK 지원 매트릭스](https://www.alibabacloud.com/help/en/sdk/product-overview/alibaba-cloud-sdk-version-matrix) · [ECS 권한 공지](https://www.alibabacloud.com/help/en/ecs/announcement-of-changes-to-the-authentication-mechanism-for-alibaba-cloud-ecs-query-type-apis) |
| CAM-0003 | Azure | Network | ARM 업그레이드의 private subnet과 명시적 egress | 2026-12-15 | 2026-12-15 | P1 | New | 확인 불가 | [Outbound Access](https://learn.microsoft.com/en-us/azure/virtual-network/ip-services/default-outbound-access) |
| CAM-0004 | GCP | TPU | Compute Engine TPU v5e 수명주기 | 2026-12-15 | 2026-12-15 | P2 | New | [#1885](https://github.com/cloud-barista/cb-spider/pull/1885) 스펙 표시 관련 | [TPU in Compute Engine](https://docs.cloud.google.com/tpu/docs/tpus-in-compute-engine) |
| CAM-0005 | NHN | Compute/Storage | Nova v2.1·Cinder v3 병행 계약 | 2026-12-15 | 2026-12-15 | P2 | New | [#1945](https://github.com/cloud-barista/cb-spider/pull/1945) 닫힌 관련 PR | [Compute](https://docs.nhncloud.com/en/Compute/Compute/en/release-notes/) · [Cinder v3](https://docs.nhncloud.com/en/Storage/Block%20Storage/en/release-notes/) |
| CAM-0006 | NCP | Kubernetes | NKS 멀티존 LB·Add-on SDK 호환 | 2026-12-15 | 2026-12-21 | P2 | New | [#1902](https://github.com/cloud-barista/cb-spider/issues/1902) 등록 VPC 결함 종료 · [#2023](https://github.com/cloud-barista/cb-spider/pull/2023) | [공식 SDK 비교](https://github.com/NaverCloudPlatform/ncloud-sdk-go-v2/compare/v1.6.30...v1.6.32) |
| CAM-0007 | IBM | Compute/API | 가속기 스펙과 Zone 표현 및 API 날짜 회귀 | 2026-12-15 | 2026-12-15 | P2 | New | 확인 불가 | [VPC 변경 로그](https://cloud.ibm.com/docs/vpc?topic=vpc-api-change-log) · [Gaudi 등 가속기](https://cloud.ibm.com/docs/vpc?topic=vpc-accelerated-profile-family) |
| CAM-0008 | Tencent | TLS/IAM | 서울/국제 리전 TLS 및 CVM CAM 권한 계약 | 2026-12-15 | 2026-12-15 | P1 | New | [#1381](https://github.com/cloud-barista/cb-spider/issues/1381) 선행 오류 처리 | [TLS 공지](https://www-sg.tencentcloud.com/announce/detail/101507) · [CAM 공지](https://proxy-hk.tencentcloud.com/document/product/213/69952) |
| CAM-0009 | KT | 인증/Network/Storage | D1/Classic 카탈로그와 Zone 계약 테스트 | 2026-12-15 | 2026-12-15 | P2 | New | [#1834](https://github.com/cloud-barista/cb-spider/pull/1834) 기존 IP 수정 | [@D API](https://cloud.kt.com/docs/open-api-guide/d/guide/how-to-use/) · [@G API](https://cloud.kt.com/docs/open-api-guide/g/computing/) |
| CAM-0010 | AWS | Block Storage | EBS Multi-AZ 및 Adaptive Volume 유형 지원 | 2026-12-15 | 2026-12-15 | P2 | New | 확인 불가 | [EBS Multi-AZ 공지](https://aws.amazon.com/about-aws/whats-new/2026/11/ebs-multi-az-volumes/) · [볼륨 유형](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volume-types.html) |
| CAM-0011 | 공통 | Security | Go 빌드 툴체인과 HTTP 의존성의 보안 수정 적용 확인 | 2026-12-15 | 2026-12-21 | P1 | New | 확인 불가 | [Go 릴리스](https://go.dev/doc/devel/release#go1.26.12) · [Go 권고](https://pkg.go.dev/vuln/GO-2026-7051) |
| CAM-0012 | GCP | Storage | C4D Hyperdisk multi-writer 지원 | 2026-12-21 | 2026-12-21 | P2 | New | 확인 불가 | [공유 디스크](https://docs.cloud.google.com/compute/docs/disks/sharing-disks-between-vms) |
| CAM-0013 | GCP | Storage/Security | 기존 디스크·스냅샷 CMEK 추가 | 2026-12-21 | 2026-12-21 | P2 | New | 확인 불가 | [Cloud KMS 가이드](https://docs.cloud.google.com/compute/docs/disks/customer-managed-encryption) |
| CAM-0014 | AWS | Network | 보안 그룹별 규칙 한도 설정 | 2026-12-21 | 2026-12-21 | P2 | New | 확인 불가 | [EC2 SDK 릴리스](https://github.com/aws/aws-sdk-go-v2/releases/tag/release-2026-12-16) |

## 작업 제안 및 수용 기준

| ID와 이슈 제목 제안 | 배경과 개발 범위 | 수용 기준 및 회귀 테스트 |
|---|---|---|
| CAM-0001 · [AWS] Remove active AWS SDK Go v1 calls | 기존 #1118에 하위 서비스 범위를 연결. EC2/VPC/Disk → ELBv2 → EKS/IAM 및 나머지 순으로 교체 계획 수립. | 기존 IID·오류 코드·페이지·취소·삭제 수명주기 보존. SDK v2 호출 운영 경로와 mock 동작 검증. |
| CAM-0002 · [Alibaba] Migrate active ECS and VPC operations to Go SDK V2 | 유지보수 종료된 V1 경로와 이미 V2인 호출을 구분. ECS Describe와 디스크 조회, 그 다음 VPC/LB를 단계화. | 403과 빈 목록 구분, 429 backoff, 응답 변환, scope/region, 재시도/실패 정리 및 기존 IID 검증. |
| CAM-0003 · [Azure] Keep subnet egress explicit across Network API versions | 신규 VNet/서브넷과 기존 서브넷 업데이트에서 ARM 기본값 차이를 검증. 필요시 공통 모델과 AdminWeb을 확장. | Public IP on/off, NAT/라우팅, 신규/등록된 서브넷, 기존 요청 JSON, egress 정책과 SKU 회귀 검증. |
| CAM-0004 · [GCP] Evaluate Compute Engine TPU v5e provisioning | 기존 AnyCall과 Compute VM 방식의 식별자·Zone·상태·슬라이스 의미를 정의. 단일 호스트부터 검토. | mock에서 생성/조회/삭제, 재시도, 미지원 Zone 오류, 기존 GPU VM과 TPU AnyCall 동작 검증. |
| CAM-0005 · [NHN] Add Nova v2.1 and Cinder v3 compatibility | 리전 서비스 카탈로그, v2.1/v3 응답 및 v2 경로 fixture 비교. 전환 절차는 Nova와 Cinder를 분리. | 페이지 누락 방지, create/get/list/delete, disk attach/snapshot, 리전/권한 오류, 기존 v2 동작 검증. |
| CAM-0006 · [NCP] Validate NKS multi-zone and managed add-on SDK changes | SDK 새 필드와 현행 Add-on 구현 중복 확인. Cluster/Subnet ID·Zone 매핑 보존. | 멀티존/단일존, Add-on 생성·갱신, 노드풀 Zone, 이전 응답에 신규 필드가 없는 경우 및 #1902 회귀 검증. |
| CAM-0007 · [IBM] Expose verified accelerator profile metadata | 가속기 수량/메모리/Zone이 실제 응답에 있을 때만 공통 `Accelerator` 모델로 전달. API 날짜 차이 검증. | 미제공 필드 대응, SKU별 Zone, 페이지, IAM 회전 및 202/204 삭제 응답 후 대기 검증. |
| CAM-0008 · [Tencent] Cover TLS 1.2+ and CAM policy on regional APIs | 서울 등 국제 endpoint에 대한 모듈별 인증과 배포 HTTP transport를 검증. | 인증 성공과 CAM 거부 구분, TLS 1.2/1.3 mock, 타임아웃, CVM 가격/스펙/페이지 회귀. |
| CAM-0009 · [KT] Add contract tests for D1 and Classic endpoint selection | D1 토큰·카탈로그 Zone, Classic M2/일반 Zone의 서버/LB 경로를 독립 fixture로 정의. | 인증 만료, 리전 매핑, CIDR, 루트 디스크 자동 정리와 별도 볼륨 수명주기 검증. |
| CAM-0010 · [AWS] Model EBS Multi-AZ and Adaptive Volume constraints | Multi-AZ gp3/io2와 Adaptive gp3a/io2a를 구분. 필요 요청 속성과 지원 AZ/유형을 정리. | 잘못된 Multi-AZ+Adaptive 조합을 거절. 단일 AZ 디스크·기존 요금 조회·attachment 동작 보존. |
| CAM-0011 · [Common] Verify patched Go runtime and HTTP dependencies | CI, Docker 및 실제 릴리스 빌드의 툴체인/모듈 버전 파악. Go 1.26 계열은 1.26.12 이상, Echo v4는 4.16.3 이상, x/net은 0.64.0 이상을 검증 후보로 사용. | 바이너리 빌드 정보와 의존성 도달성 확인, REST 인증/프록시/타임아웃 테스트, 컨테이너 헬스체크. |
| CAM-0012 · [GCP] Support C4D Hyperdisk multi-writer | 선택적 access mode와 다중 attachment 스키마를 검토한다. | 미지원 조합 거절, 기존 단일 연결, 복수 연결 조회·해제 mock 통과. |
| CAM-0013 · [GCP] Add CMEK to existing disks and snapshots | 대상별 API, 키 위치, IAM 및 상태를 검증하고 명시적 작업으로 설계한다. | 권한·리전 오류, 재시도·완료, 기존 요청 필드 생략을 검증한다. |
| CAM-0014 · [AWS] Support security group rule quota overrides | EC2 v1 전환 이후 선택적 보안 그룹별 한도 요청을 설계한다. | 한도 생략·설정·초기화, 권한·할당량 오류, 기존 규칙 동작을 검증한다. |

[최초 기준선](Initial-Baseline-and-Gap-Analysis(KR)) · [Issue Tracking Status](Multi-Cloud-Issue-Tracking-Status(KR))
