# Multi-Cloud Monitoring Overview

> **Language**: [English](Multi-Cloud-Monitoring-Overview) | [한국어](#)

이 Wiki는 AWS, Azure, GCP, Alibaba Cloud, Tencent Cloud, IBM Cloud, NAVER Cloud Platform, NHN Cloud, KT Cloud의 공식 변경을 CB-Spider 구현과 비교한다. 매주 월요일 09:00 KST 예약으로 운영하며 Codex가 작성한다.

- [Initial Baseline & Gap Analysis](Initial-Baseline-and-Gap-Analysis(KR))에는 최초 조사일, CB-Spider 기본 브랜치 SHA, 현행 API/Go SDK, 기술 격차를 기록한다.
- [Weekly Reports](Weekly-Multi-Cloud-Reports(KR))는 직전 7일과 마지막 성공 보고서의 조사 기준일 이후를 함께 다룬다. 누락 기간은 다음 성공 보고서에 포함한다.
- [API & SDK Deprecation Tracker](API-and-SDK-Deprecation-Tracker(KR))는 지원 종료, 호환성 변경, 임박한 일정과 대응 상태를 유지한다.
- [CB-Spider Development Candidates](CB-Spider-Development-Candidates(KR))와 [Issue Tracking Status](Multi-Cloud-Issue-Tracking-Status(KR))는 같은 후보 ID 및 기존 공개 이슈 상태를 추적한다.
- [Official CSP References](Official-CSP-References(KR))는 API 문서, SDK 태그, 보안 및 종료 공지의 출처 목록이다.

공식 발표·적용·종료 날짜, Preview·GA, 정적 코드로 확인한 사실과 운영 영향을 구분한다. 주요 리소스와 운영 인터페이스를 점검하며, 리전별 권한이나 실제 계정에서만 확인되는 값은 확인 한계에 기록한다. 날짜별 주간 페이지와 기존 보고서를 이력으로 보존한다. 모든 문서는 영문을 기본으로 열고 상단에서 한국어로 전환할 수 있다.

| 우선순위 | 판단 기준 |
|---|---|
| P0 | 지원 종료된 활성 API/SDK, 즉시 대응이 필요한 보안·서비스 중단 위험 |
| P1 | 임박한 종료, 주요 호환성 또는 현재 운영 점검이 필요한 항목 |
| P2 | 신규 기능 및 성능·운영 개선 |
| P3 | 선택적 기능 또는 장기 검토 |
