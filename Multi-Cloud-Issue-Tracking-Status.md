# Issue Tracking Status

> **Language**: [English](#) | [한국어](Multi-Cloud-Issue-Tracking-Status(KR))

Tracker updated on 2026-12-21 KST. Existing public issues and pull requests are linked to their [development candidates](CB-Spider-Development-Candidates).

| CSP / Candidate | Existing issue or pull request | Verified status | Follow-up |
|---|---|---|---|
| AWS · CAM-0001 | [#1118 AWS Go SDK v1 end of support](https://github.com/cloud-barista/cb-spider/issues/1118) · [#1885 accelerator specifications](https://github.com/cloud-barista/cb-spider/pull/1885) | Open · Merged | Track remaining VM, disk, NLB, EKS, and auxiliary SDK work in #1118. |
| Alibaba · CAM-0002 | [#1113 Alibaba API, SDK, and cluster networking](https://github.com/cloud-barista/cb-spider/pull/1113) | Merged | Review remaining V1 migration and RAM response behavior following this earlier work. |
| GCP · RDBMS | [#1993 Cloud SQL Edition/TLS](https://github.com/cloud-barista/cb-spider/pull/1993) · [#1992 RDBMS deletion waits](https://github.com/cloud-barista/cb-spider/pull/1992) | Merged · Merged | Verify application reconnection during mandatory maintenance as a separate operational check. |
| IBM · IAM | [#1777 IAM cache](https://github.com/cloud-barista/cb-spider/issues/1777) | Open | Check rotation and cache growth. |
| NCP/NHN · NLB | [#1902 NLB for registered VPCs](https://github.com/cloud-barista/cb-spider/issues/1902) · [#2023 CSP ID lookup fix](https://github.com/cloud-barista/cb-spider/pull/2023) · [#1936 NHN response VpcIID](https://github.com/cloud-barista/cb-spider/pull/1936) | Closed · Merged · Merged | #1902 closed on 2026-12-20 KST. The registered VPC CSP ID lookup is on master. Verify new and registered VPCs before release. |
| NHN · CAM-0005 | [#1945 volumev3/Neutron](https://github.com/cloud-barista/cb-spider/pull/1945) · [#1903 image parsing](https://github.com/cloud-barista/cb-spider/issues/1903) | Closed · Closed | #1945 closed without merging and the baseline still uses volumev2. Preserve image parsing regression coverage. |
| Tencent · CAM-0008 | [#1381 network error propagation](https://github.com/cloud-barista/cb-spider/issues/1381) | Closed | Reuse earlier error handling coverage and test TLS/CAM separately. |
| KT · CAM-0009 | [#1834 Classic AssignPublicIP](https://github.com/cloud-barista/cb-spider/pull/1834) | Merged | Include existing Public IP behavior in the API contract tests. |

[Public Issues](https://github.com/cloud-barista/cb-spider/issues) · [Pull Requests](https://github.com/cloud-barista/cb-spider/pulls) · [Releases](https://github.com/cloud-barista/cb-spider/releases)
