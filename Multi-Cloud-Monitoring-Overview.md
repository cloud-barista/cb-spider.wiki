# Multi-Cloud Monitoring Overview

> **Language**: [English](#) | [한국어](Multi-Cloud-Monitoring-Overview(KR))

Codex compares official changes from AWS, Azure, GCP, Alibaba Cloud, Tencent Cloud, IBM Cloud, NAVER Cloud Platform, NHN Cloud, and KT Cloud with CB-Spider's current implementation. The scheduled review runs every Monday at 09:00 KST.

- The [Initial Baseline & Gap Analysis](Initial-Baseline-and-Gap-Analysis) records the first review's cutoff, CB-Spider default branch commit, API and Go SDK versions, and implementation gaps.
- [Weekly Reports](Weekly-Multi-Cloud-Reports) cover the previous seven days and any additional time since the last successfully published report's cutoff. The next successful report covers any missed period.
- The [API & SDK Deprecation Tracker](API-and-SDK-Deprecation-Tracker) records sunsets, compatibility changes, upcoming dates, and response status.
- [CB-Spider Development Candidates](CB-Spider-Development-Candidates) and [Issue Tracking Status](Multi-Cloud-Issue-Tracking-Status) use consistent candidate IDs and track existing public issues.
- [Official CSP References](Official-CSP-References) lists provider API documentation, SDK tags, and security and retirement notices.

Reports distinguish official announcement, effective, and end-of-support dates, Preview and GA, and verified implementation facts and potential operational impact. Findings that require access to a specific account, permission set, or region are recorded as verification limits. Dated reports are kept for reference. Each page opens in English and links to its Korean counterpart.

| Priority | Criteria |
|---|---|
| P0 | Active use of an unsupported API or SDK, or an urgent security or service disruption risk |
| P1 | Approaching retirement, major compatibility change, or an operational issue that needs checking |
| P2 | New capability, performance improvement, or operational improvement |
| P3 | Optional improvement or longer-term investigation |
