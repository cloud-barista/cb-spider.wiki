# Issue Tracking Status

> **Language**: [English](Multi-Cloud-Issue-Tracking-Status) | [한국어](#)

이 목록은 2026-12-21 KST에 갱신했다. 공개 Issue 및 PR을 읽어 [개발 후보](CB-Spider-Development-Candidates(KR))에 연결했다.

| CSP / 후보 | 기존 항목 | 확인 상태 | 후속 범위 |
|---|---|---|---|
| AWS · CAM-0001 | [#1118 AWS Go v1 지원 종료](https://github.com/cloud-barista/cb-spider/issues/1118) · [#1885 가속기 스펙](https://github.com/cloud-barista/cb-spider/pull/1885) | Open · Merged | 잔여 VM/디스크/NLB/EKS 및 보조 SDK 범위를 기존 #1118에서 검토 |
| Alibaba · CAM-0002 | [#1113 Alibaba API/SDK 및 클러스터 네트워크](https://github.com/cloud-barista/cb-spider/pull/1113) | Merged | 선행 작업. 잔여 V1 전환과 RAM 응답 계약 별도 검토 |
| GCP · RDBMS | [#1993 Cloud SQL Edition/TLS](https://github.com/cloud-barista/cb-spider/pull/1993) · [#1992 RDBMS 삭제 대기](https://github.com/cloud-barista/cb-spider/pull/1992) | Merged · Merged | 강제 유지보수 연결 회복은 별도 운영 과제 |
| IBM · IAM | [#1777 IAM 캐시](https://github.com/cloud-barista/cb-spider/issues/1777) | Open | 회전 및 캐시 성장 검증 |
| NCP/NHN · NLB | [#1902 등록 VPC의 NLB](https://github.com/cloud-barista/cb-spider/issues/1902) · [#2023 CSP ID 조회 수정](https://github.com/cloud-barista/cb-spider/pull/2023) · [#1936 NHN 응답 VpcIID](https://github.com/cloud-barista/cb-spider/pull/1936) | Closed · Merged · Merged | 2026-12-20 KST에 #1902 종료. master에서 등록 VPC의 CSP ID 조회를 확인했다. 릴리스 시 신규/등록 VPC 회귀 검증. |
| NHN · CAM-0005 | [#1945 volumev3/Neutron](https://github.com/cloud-barista/cb-spider/pull/1945) · [#1903 이미지 파싱](https://github.com/cloud-barista/cb-spider/issues/1903) | Closed · Closed | #1945가 병합되지 않았고 기준 커밋은 volumev2를 사용한다. 이미지 파싱 회귀 유지 |
| Tencent · CAM-0008 | [#1381 네트워크 오류 반환](https://github.com/cloud-barista/cb-spider/issues/1381) | Closed | 이전 오류 처리 회귀 활용. TLS/CAM과 별개 |
| KT · CAM-0009 | [#1834 Classic AssignPublicIP](https://github.com/cloud-barista/cb-spider/pull/1834) | Merged | 기존 Public IP 행위를 API 계약 테스트에 포함 |

[공개 Issues](https://github.com/cloud-barista/cb-spider/issues) · [Pull Requests](https://github.com/cloud-barista/cb-spider/pulls) · [Releases](https://github.com/cloud-barista/cb-spider/releases)
