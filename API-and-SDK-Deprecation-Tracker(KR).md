# API & SDK Deprecation Tracker

> **Language**: [English](API-and-SDK-Deprecation-Tracker) | [한국어](#)

이 목록은 2026-12-21 KST에 갱신했다. 날짜는 공급자가 공지한 날짜나 시간대를 따른다. 제품/Kubernetes 지원 정책과 SDK/API 종료는 영향 칸에서 구분한다.

| ID | CSP | API/SDK/제품 | 현재 사용 버전 또는 적용 범위 | 권장 버전/대응 | 발표일 | 종료·적용일 | CB-Spider 영향 | 대응 상태 | 공식 출처 |
|---|---|---|---|---|---|---|---|---|---|
| DEP-0001 | AWS | Go SDK v1 | `v1.39.4` 활성 호출 | Go SDK v2 서비스별 단계 전환 | 2024-01-12 | 2025-07-31 | VM, VPC, NLB, Disk, EKS 및 보조 서비스 경로 | P0 · 미해결 · CAM-0001 | [AWS 공지](https://aws.amazon.com/blogs/developer/announcing-end-of-support-for-aws-sdk-for-go-v1-on-july-31-2025/) |
| DEP-0002 | AWS | EKS AL2/AL2 GPU AMI | 기존 풀 및 사용자 선택 | AL2023 또는 Bottlerocket | 공식 전환 문서 | 2025-11-26 신규 AMI 게시 종료 | 신규 기본값은 AL2023. 기존 풀 및 explicit AMI 사용은 확인 불가 | 기존 자원 점검 | [EKS 이전 가이드](https://docs.aws.amazon.com/eks/latest/userguide/eks-ami-deprecation-faqs.html) |
| DEP-0003 | Alibaba | Go SDK V1 | `v1.63.103` 활성 호출 | ECS/VPC부터 V2 | 2024-10-17 | 2025-03-01 | VM/디스크, VPC, LB 및 보조 서비스 | P0 · 미해결 · CAM-0002 | [Alibaba SDK 종료](https://www.alibabacloud.com/en/notice/announcing_endofsupport_for_the_alibaba_cloud_v1_golang_sdk_effective_march_1_2025_3d3) |
| DEP-0004 | Alibaba | ECS RAM Describe 응답 | ECS `2014-05-26` | 403/빈 목록 구분 및 최소 권한 fixture | 2025-09-25 문서 | 2025-12-20 UTC+8 | 조회·VM 상세에 영향 가능 | P1 · CAM-0002 | [인증 변경](https://www.alibabacloud.com/help/en/ecs/announcement-of-changes-to-the-authentication-mechanism-for-alibaba-cloud-ecs-query-type-apis) |
| DEP-0005 | Alibaba | OSS Signature V1 | 공통 경로는 S3 SigV4 | S3 호환 계약 회귀 검증 | 2024-11-29 | 2025-03-01 신규 UID, 09-01 신규 버킷 제한 시작 | OSS V1 사용 확인 불가. 신규 버킷 서명/리전 fixture | 모니터링 | [OSS 공지](https://www.alibabacloud.com/en/notice/notice_on_the_discontinuation_of_the_oss_v1_signature_algorithm_40f) |
| DEP-0006 | Azure | Basic Load Balancer | 신규 생성 Standard | 기존 자원 Standard 이전 여부 확인 | 공급자 전환 문서 | 2025-09-30 | 등록된 기존 자원 조건부 영향 | 모니터링 | [Load Balancer SKU](https://learn.microsoft.com/en-us/azure/load-balancer/skus) |
| DEP-0007 | Azure | Blob TLS 1.0/1.1 | `azblob v1.6.4` | TLS 1.2+ | 공급자 전환 문서 | 2026-02-03 | 배포 환경의 TLS 종료 프록시/설정 조건부 영향 | 배포 검증 | [Blob TLS 공지](https://learn.microsoft.com/en-us/azure/storage/common/transport-layer-security-configure-migrate-to-tls2) |
| DEP-0008 | Azure | AKS Azure Linux 2.0 | 기존 노드 풀 | AzureLinux3 또는 지원 OS | 공급자 이미지 문서 | 2025-11-30 지원 종료, 2026-10-31 이미지 제거 시작 | 기존 풀이면 스케일/재프로비저닝 영향 가능 | P1 · 운영 버전 확인 | [AKS Node Images](https://learn.microsoft.com/en-us/azure/aks/node-images) |
| DEP-0009 | Azure | 신규 서브넷 기본 아웃바운드 | VNet ARM `2025-05-01` | 명시적 egress 구성 지원 | 공급자 정책 문서 | 2026-03-31보다 나중에 릴리스된 API | API 전환 시 신규 VNet VM 경로에 조건부 영향 | P1 · CAM-0003 | [기본 아웃바운드](https://learn.microsoft.com/en-us/azure/virtual-network/ip-services/default-outbound-access) |
| DEP-0010 | Tencent | TLS 1.0/1.1 | 중국 본토 외 TencentCloud API | TLS 1.2+ | 2026-09-07 | 2026-12-01 00:00 UTC+8 | 서울 포함, 중간 프록시를 사용하는 배포 확인 | P1 · CAM-0008 | [Tencent 공지](https://www-sg.tencentcloud.com/announce/detail/101507) |
| DEP-0011 | IBM | 비동기 DELETE HTTP 상태 | VPC API 기본 날짜 `2026-04-07` | 버전 변경 전 202/204·404 대기 검증 | API 변경 로그 예고 | 확인 불가, 작업별 단계적 | Disk는 이미 404까지 대기. 다른 DELETE 경로 확인 | 예정 · CAM-0007 | [VPC API 변경 로그](https://cloud.ibm.com/docs/vpc?topic=vpc-api-change-log) |
| DEP-0012 | NCP | Classic 서버 한도 상향 | Classic 고객, 현행 CB-Spider VM 생성은 VPC | VPC 경로 유지 및 Classic 관리 호환 | 2026-02-24 | 2026-03-01 | 기존 VM/한도 유지. Classic API 전체 종료는 확인 불가 | 모니터링 | [공식 공지](https://www.ncloud.com/support/notice/all/2129) |
| DEP-0013 | NCP | NKS Kubernetes 1.34 | 클러스터별 확인 | NKS 지원 버전으로 업그레이드 | 지원표 | 2027년 1월, 일자 미공시 | 기존 1.34 클러스터 및 UI 버전 목록 | P1 · 임박 | [NKS 지원표](https://guide.ncloud-docs.com/docs/k8s-k8srelease) |
| DEP-0014 | NHN | NKS Kubernetes 1.32.3 | 클러스터별 확인 | NKS 지원 버전으로 업그레이드 | 지원표 | 2027-02-28 UTC 예정 | 기존 1.32 클러스터 | P1 · 임박 | [NKS 버전 정책](https://docs.nhncloud.com/en/Container/NKS/en/version-guide/) |
| DEP-0015 | NHN | NKS Kubernetes 1.33 | 클러스터별 확인 | 1.34 이상 중 지원 조합으로 업그레이드 | 지원표 | 2027-01-31 UTC 이후 업그레이드 지원 단계, 2027-11-30 UTC EOS | 지원 단계 변경 및 1.33 재생성/업그레이드 정책 확인 | P1 · 임박 | [NKS 버전 정책](https://docs.nhncloud.com/en/Container/NKS/en/version-guide/) |
| DEP-0016 | GCP | NVIDIA T4/P4 | 운영 사용 여부 확인 불가 | 적합한 G2/L4 또는 G4 대체 SKU | 공급자 EOS 문서 | 2027-08-01 | VM/GKE 리소스 생성과 기존 리소스 운영 영향 예정 | 추적 | [T4](https://docs.cloud.google.com/compute/docs/eol/t4-eos) · [P4](https://docs.cloud.google.com/compute/docs/eol/p4-eos) |
| DEP-0017 | Azure | NP-series FPGA VM | 운영 사용 여부 확인 불가 | 지원 대체 시리즈로 이전 | 2026-04-02 | 2027-05-31 | 해당 SKU가 운영 중일 때 영향 | 추적 | [Azure VM 은퇴 일정](https://learn.microsoft.com/en-us/azure/virtual-machines/sizes/lifecycle/retirements-and-capacity-restrictions) |
| DEP-0018 | Azure | Azure Linux with OS Guard Preview | 기존 AKS 노드 풀 | 지원 노드 이미지로 전환 | 공식 노드 이미지 문서 | 신규 풀·보안 패치 종료 2026-12-10, 기존 이미지 제거 2027-03-10 | 해당 풀의 스케일·reimage·redeploy 영향 | P1 · 사용 이미지 확인 | [AKS 노드 이미지](https://learn.microsoft.com/en-us/azure/aks/node-images) |
| DEP-0019 | AWS | Go SDK v2 프로토콜 helper 패키지 | 검토한 드라이버·REST에서 직접 import 미확인 | v2 전환 시 deprecated 패키지 의존 확인 | 2026-12-15 SDK 릴리스 | 제거일 미공지 | 향후 v2 전환 범위에서 확인 | 모니터링 · CAM-0001 | [AWS SDK 릴리스](https://github.com/aws/aws-sdk-go-v2/releases/tag/release-2026-12-15) |

NHN Nova v2/Cinder v2는 새 API와 병행 지원이 확인되어 개발 후보 CAM-0005에서 관리한다. KT Classic/@D API의 공통 종료 일정은 공식 자료에서 확인 불가다. [최초 기준선](Initial-Baseline-and-Gap-Analysis(KR))
