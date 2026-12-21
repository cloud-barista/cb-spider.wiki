# CB-Spider Weekly Multi-Cloud Change Analysis Report

> **Language**: [English](#) | [한국어](Weekly-Multi-Cloud-Report-2026-12-21(KR))

| Field | Value |
|---|---|
| Maintained by | Codex |
| Analysis Type | Weekly Incremental |
| Report Date | 2026-12-21 KST · ISO 2026-W52 |
| Analysis Period | 2026-12-14 08:56–2026-12-21 08:56 KST. The incremental comparison starts at the 2026-12-15 12:12 KST baseline. |
| CB-Spider Branch | `master` |
| CB-Spider Commit SHA | [`aba506482c20f90fd0efbd9e938f9e85ea6651f5`][head] |
| Analysis Coverage | Nine CSPs. Official announcements, service documentation, available SDK tags, and changes to the pinned CB-Spider source, REST, and drivers. |
| Verification Limitations | Static code review. Account quotas, live API behavior, regional rollout and patched images, and application downtime are unverified. Dates in provider release notes follow their own publication convention. |

## 1. Executive Summary

- **Azure AKS** published advisory AKS-2026-0010 on 2026-12-17. The bulletin reported no fixed Linux node image at publication. Check deployed Linux pools and regional availability of fixed images. This is a node OS response. CB-Spider's SDK and the autoscaling fix in #2024 do not remediate the node kernel. [Azure advisory][az-advisory] · [#2024][pr2024]
- **AWS** made EC2 G7 available in Seoul, Tokyo, Tel Aviv, and Canada Central on 2026-12-18. **GCP** announced C4D Hyperdisk multi-writer and adding CMEK to existing disks and snapshots as GA. Three new candidates track the GCP storage capabilities and AWS security group rule quotas. [AWS G7][aws-g7] · [Compute Engine][gcp-compute] · [Development candidates](CB-Spider-Development-Candidates)
- **CB-Spider** closed the registered VPC NLB issue #1902 through #2023 and added a REST API for node group labels and taints in #2004. `go.mod`, `go.sum`, and `Dockerfile` match the baseline. AWS and Alibaba Go SDK v1 migrations and the Go image security update remain open. [#1902][issue1902] · [#2023][pr2023] · [#2004][pr2004] · [Source comparison][diff]

## 2. Critical Issues

| Priority | Item | Verified status and response |
|---|---|---|
| P0 | AWS and Alibaba unsupported Go SDKs | The pinned AWS `v1.39.4` and Alibaba `v1.63.103` remain in active driver paths. Keep CAM-0001 and CAM-0002 open for staged migration. The review found no new service API shutdown. [AWS EOL][aws-eol] · [Alibaba EOL][ali-eol] · [go.mod][gomod] |
| P1 | AKS Linux node security advisory | Microsoft published CVE-2026-145930 coverage on 12-17 and said fixed AKS images would follow patched kernels. Check image versions on deployed pools, follow Microsoft's mitigation guidance as appropriate, and verify regional image availability before scheduling a rolling upgrade. No production exposure or remediation was verified. [Microsoft bulletin][az-advisory] |
| P1 | Go HTTP/REST baseline debt | Docker still builds with Go `1.26.2`, and Echo and x/net pins remain `v4.16.1` and `v0.61.0`. The 227-module OSV query returned the same matches as the baseline. Track patched builds and verify deployed binary versions under CAM-0011. [Dockerfile][docker] · [Go release history][go-release] · [Go advisory][go-vuln] |
| P1 | Kubernetes support deadlines | NCP NKS 1.34 has a January 2027 support deadline. NHN NKS 1.33 changes support phase after January 31 UTC, and 1.32.3 is scheduled to reach EOS on February 28 UTC. Check installed versions and upgrade windows. [NCP support table][ncp-nks] · [NHN version policy][nhn-nks] |

## 3. Weekly CSP Change Summary

SDK values below are the CB-Spider pin and the latest stable tag verified at the cutoff for the selected module. Provider dates are announcement dates unless an effective date is specified.

| CSP | Area | Change and date | API or Go SDK | CB-Spider impact and action | Priority |
|---|---|---|---|---|---|
| AWS | Compute, Network, DNS, Database | G7 in four additional regions 12-18. Per-security-group rule quota and Route 53 support for Chile in the 12-16 SDK. RDS restore KMS option in the 12-15 SDK. | EC2 API `2016-11-15`. EC2 v2 `v1.323.0 → v1.356.1`, EKS v2 `v1.93.0 → v1.108.2`, RDS v2 current upstream `v1.139.1`. Active RDS, Route 53, and SG paths still use Go SDK v1. | Validate G7 SKU, AZ, GPU fields, and pricing in Seoul. Per-group quotas are optional and need an explicit request field. Verify Chile DNS before expanding region coverage. RDS restore support needs separate scoping. [G7][aws-g7] · [12-16 SDK][aws-dec16] · [12-15 SDK][aws-dec15] · [12-17 SDK][aws-dec17] | P2 |
| Azure | Kubernetes, Security | AKS advisory published 12-17. The OS Guard Preview image retirement schedule was also rechecked. | AKS `armcontainerservice/v9 v9.1.0`, verified v9 stable tag `v9.8.0`. Pinned ARM Managed Clusters API `2026-02-01`. | Node image inventory and patch rollout are operational tasks. Test autoscaling idempotence and initial configuration independently after #2024. [AKS advisory][az-advisory] · [Node images][az-images] · [#2024][pr2024] | P1 |
| GCP | Compute, Network, Storage, Database | C4D bare metal up to 10 NICs GA 12-15. C4D Hyperdisk multi-writer GA 12-16. Existing disk/snapshot CMEK GA and Cloud SQL PostgreSQL 19 Preview 12-17. Flex-start GPU availability/estimated wait Preview 12-18. | Compute API `v1`, SQL Admin `v1beta4` in use. Go API `v0.272.0 → v0.319.0` with the upstream tag unchanged from baseline, Storage `v1.56.0 → v1.72.0`. | Evaluate `DiskInfo` and the zonal attachment path for multi-writer. Design an explicit, opt-in lifecycle for CMEK. Keep PostgreSQL 19 Preview gated on capability verification. [Compute notes][gcp-compute] · [SQL notes][gcp-sql] · [Go Storage tag][gcp-storage] | P2 |
| Alibaba | Compute, IAM, SDK | ECS v7.11.9 tagged 12-15 UTC, VPC v7.6.0 tagged 12-16 UTC. ECS quota documentation updated 12-17. Workbench console upgrade took effect 12-20. | ECS `2014-05-26` and VPC `2016-04-28`. Go v1 in use `v1.63.103`. ECS/VPC V2 pins `v4.0.1 / v6.4.0`. | Documentation date gives no verified quota delta. No Workbench API use was identified in the reviewed creation and pricing paths. #2006 and #2019 address CB-Spider bandwidth and VPC deletion messages independently of these tags. [ECS tag][ali-ecs] · [VPC tag][ali-vpc] · [Quota reference][ali-quota] · [Workbench notice][ali-workbench] · [#2006][pr2006] · [#2019][pr2019] | P0 legacy SDK / P2 new changes |
| Tencent | SDK, Kubernetes, Network | Tags between 12-16 and 12-20 UTC include CLB `v1.3.234`, VPC `v1.3.235`, common `v1.3.236`, and international SDK `v3.0.1548+incompatible`. | Current pins CLB `v1.0.415`, VPC `v1.3.134`, common `v1.3.136`, international SDK `v3.0.1453+incompatible`. API imports remain CLB `2018-03-17`, VPC `2017-03-12`, TKE `2018-05-25`. | No material API contract delta was verified for these tags. #2018 adds TKE-owned CLB cleanup waits. Keep TLS/CAM fixture coverage under CAM-0008. [Tencent Go SDK][tc-sdk] · [International SDK][tc-intl] · [#2018][pr2018] | P2 |
| IBM | SDK, Kubernetes, DNS | Core SDK v5.25.5 added path parameter validation on 12-16. Networking v0.57.0 added a custom DNS resolver cache action the same day. IBM IKS listed a 1.34 worker fix pack on 12-14. | Core `v5.25.1 → v5.25.5`, networking `v0.56.1 → v0.57.0`. VPC remains pinned `v0.82.1` with API date `2026-04-07`, upstream stable tag `v0.93.0`. | Check ID validation when updating the core SDK. No requirement to expose resolver cache clearing was found. #2001/#2020/#2021 refine waits and floating IP ownership without advancing the VPC API date. [Core release][ibm-core] · [Networking release][ibm-net] · [IKS changelog][ibm-iks] · [#2001][pr2001] · [#2021][pr2021] | P2 |
| NCP | Kubernetes, VPC, Operations | Public-sector release dated 12-17 expanded automatic VPC launch suspension. A related change appeared in the commercial November release notes. NKS 1.34 retirement was rechecked. | Official Go SDK pin `v1.6.30`, latest confirmed `v1.6.32` unchanged. VPC Server `v2`, NKS `vnks/v2`. | Treat public and commercial rollout dates separately. #2023 fixes registered VPC NLB lookup, and #2024 changes NKS creation autoscaling. Multi-zone/add-on validation remains open. [Public-sector release][ncp-gov] · [Commercial release][ncp-commercial] · [NKS policy][ncp-nks] · [#2023][pr2023] · [#2024][pr2024] | P1 |
| NHN | Compute, VPC, Kubernetes | No new change found in the reviewed first-party compute, network and NKS release notes. Nova v2.1/Cinder v3 coexistence with v2 and NKS deadlines were rechecked. | `nhncloud-sdk-go v0.0.3` community pin and tag unchanged. Instance and block storage paths use v2. | #2012 handles VM creation entering `ERROR`, #2000 improves deletion waits, and #2023 fixes registered VPC NLB lookup. Government-only HTTP/2 notice could not be verified from a first-party NHN source. [Compute][nhn-compute] · [Network][nhn-network] · [NKS policy][nhn-nks] · [#2012][pr2012] · [#2023][pr2023] | P1 timelines / P2 compatibility |
| KT | API, VPC | The @D OpenStack-compatible and @G public guides were reviewed. A dated service/API change in the window could not be established. | Community D1 and Classic dependencies match baseline. D1 Compute v2 and Classic Server v1/v2 remain the verified contract. | #2003 improves VPC delete error handling in CB-Spider. Keep D1 and Classic endpoint/callback fixtures independent. [@D guide][kt-d] · [@G guide][kt-g] · [#2003][pr2003] | P2 |

## 4. Detailed Provider Changes

- **AWS** — The new security-group quota API can override the account rule quota for an individual group. CB-Spider's current API needs a field and upgraded service client to opt in. The RDS KMS parameter applies to eligible restores and does not establish a change in CB-Spider's normal creation path. Treat the AWS Go v2 protocol-helper deprecations as migration guidance and verify imports when introducing v2 clients. [EC2 and Route 53 release][aws-dec16] · [RDS and protocol release][aws-dec15]
- **Azure** — Microsoft lists separate end dates for Azure Linux 2.0 and the Azure Linux with OS Guard Preview. For OS Guard, new pools and security patches ended 2026-12-10, and removal of existing images is scheduled for 2027-03-10. Apply the appropriate advisory and retirement policy to the actual pool image. [Node images][az-images] · [AKS advisory][az-advisory]
- **GCP** — C4D networking GA is the promotion of the earlier Preview. The multi-writer announcement applies to Hyperdisk Balanced, Extreme, and Balanced High Availability. For CMEK, the provider documents adding a key to current Google-managed-key disks and standard/archive snapshots without downtime. It also documents the inability to return the resource to Google-managed keys after opting in. GKE 2026-R54 updated channel versions on 12-16. The prior Cloud SQL maintenance window was scheduled through 12-18. Actual customer impact has not been verified. [Compute notes][gcp-compute] · [Disk sharing][gcp-sharing] · [Cloud KMS guide][gcp-cmek] · [GKE notes][gcp-gke] · [Cloud SQL maintenance][gcp-maint]
- **Alibaba, Tencent and IBM** — Version-only changes are recorded above. Alibaba quota documentation did not provide a verifiable before/after value. Tencent module tags alone do not establish changed service behavior. IBM DNS resolver-cache support is a separate opt-in API operation and its core update changes request validation. [Quota reference][ali-quota] · [Tencent SDK][tc-sdk] · [IBM core][ibm-core] · [IBM networking][ibm-net]
- **NCP, NHN and KT** — NCP's verified December release is for the public sector. No matching first-party NHN HTTP/2 notice or dated KT service/API change was verified. Keep rollout and account-specific behavior open for follow-up. [NCP public-sector release][ncp-gov] · [NHN network release notes][nhn-network] · [KT @D guide][kt-d]

## 5. CB-Spider Impact Analysis

| Path | Verified code or merge | Consequence and regression check |
|---|---|---|
| AWS VM spec and Security Group | `describeInstanceTypes` uses EC2 v2 and `ExtractAcceleratorInfo` maps returned GPU metadata. `CreateSecurity` still builds a v1 `CreateSecurityGroupInput`. [VM spec][aws-vmspec] · [SG handler][aws-sg] | G7 may already appear via provider discovery. Verify region, zone, GPU count/memory, and launch compatibility. A per-group quota override requires a model and driver/API change. |
| GCP disk and SQL | `CreateDisk` uses zonal `Disks.Insert`, `AttachDisk` enforces same zone, and `DiskInfo` has one `OwnerVM`. `mapDatabaseVersion` converts PostgreSQL versions to `POSTGRES_*` strings and sends them through SQL Admin `v1beta4`. [Disk handler][gcp-disk] · [DiskInfo][disk-model] · [SQL handler][gcp-db] | Multi-writer and regional disk topology need explicit modeling. CMEK for existing disks/snapshots needs an explicit request and status path. A syntactically valid `POSTGRES_19` value does not establish Preview eligibility or discovery/UI support. |
| Managed Kubernetes | #2004 adds `GET` and `PUT /cluster/:Name/nodegroup/:NodeGroupName/labels` and a driver extension. #2024 changes Azure and NCP autoscaling. [REST routing][k8s-rest] · [Driver model][k8s-label] · [#2024][pr2024] | Exercise labels, taints, provider-specific application scope, unsupported operations, repeated autoscaling values, and initial settings. Check rollback and status propagation when a provider action fails. |
| NCP and NHN NLB | Both `CreateNLB` implementations now resolve a registered VPC by `SystemId` with a name fallback when the ID is absent. [NCP handler][ncp-lb] · [NHN handler][nhn-lb] · [#2023][pr2023] | #1902 is resolved on `master`. Exercise registered IDs, newly created resources, name fallback, and not-found errors before release. |
| Waiters, public IP and S3 | #1999–#2003 improve cloud delete/wait behavior, #2018 handles TKE-only CLB cleanup, #2020/#2021 improve IBM VNI and public IP ownership, and #2015 corrects REST S3 status mapping. [#2000][pr2000] · [#2002][pr2002] · [#2018][pr2018] · [#2020][pr2020] · [S3 REST][s3-rest] · [#2015][pr2015] | Validate 404 terminal states, failed/stuck operations, idempotent cleanup and ownership, and S3 403/404 without live resource operations. Latest public release remains `v0.14.0`. These merges were verified on the source branch. [CB-Spider release][release] |

## 6. API & SDK Deprecation Updates

- **DEP-0018** — Track AKS Azure Linux with OS Guard Preview image removal on 2027-03-10. This retirement schedule was independently verified this week. [AKS node images][az-images]
- **DEP-0019** — Track the AWS Go v2 protocol-helper deprecations announced in the 2026-12-15 SDK release. That release gives no removal date. No direct import of the listed v2 packages was found in the reviewed AWS driver and REST Go sources. [AWS SDK release][aws-dec15]
- **Carry forward** — DEP-0001/0003 remain P0 because active unsupported AWS and Alibaba SDK v1 paths remain. DEP-0013/0014/0015 retain the verified NCP/NHN support dates. [Deprecation tracker](API-and-SDK-Deprecation-Tracker)

## 7. New Development Candidates

| ID | Proposed issue | Scope and acceptance | Regression tests | Priority |
|---|---|---|---|---|
| CAM-0012 | [GCP] Support C4D Hyperdisk multi-writer | Represent opt-in access mode, multiple attachments, and eligible topology. Preserve existing single-attachment requests and responses. | Mock same-zone and regional eligibility, multiple owners, unsupported disk types, access mode, attach/detach states, and rejection of unsupported layouts. [Disk sharing][gcp-sharing] · [Disk model][disk-model] | P2 |
| CAM-0013 | [GCP] Add CMEK to existing disks and snapshots | Evaluate zonal/regional disk and standard/archive snapshot APIs, permissions and key-location validation. Expose an explicit operation and its status. | Mock permission/region errors, unsupported resources, retries, and completion. Confirm omitted fields leave existing creation behavior intact. [Cloud KMS guide][gcp-cmek] · [GCP disk handler][gcp-disk] | P2 |
| CAM-0014 | [AWS] Support security group rule quota overrides | After EC2 v1 migration, model optional per-group inbound/outbound limits and supported create/update/reset behavior. | Mock omitted limits, valid overrides, quota rejection, least-privilege errors, and existing creation and rule updates. [AWS SDK release][aws-dec16] · [AWS SG handler][aws-sg] | P2 |

Targeted public issue/PR searches did not identify a match for these three scopes.

## 8. Existing Development Candidate Status

| Candidate | Status at cutoff |
|---|---|
| CAM-0001 / CAM-0002 / CAM-0011 | Active legacy SDK calls and build/module pins were reconfirmed. AWS #1118 remains open. No status transition was verified. [#1118][issue1118] · [go.mod][gomod] · [Dockerfile][docker] |
| CAM-0003 / CAM-0004 / CAM-0005 | Azure VNet egress, GCP TPU v5e provisioning, and NHN API version migration remain open at the source baseline. Runtime fixes this week do not establish those capabilities. [Baseline](Initial-Baseline-and-Gap-Analysis) · [Source comparison][diff] |
| CAM-0006 | The related registered-VPC bug #1902 is closed on `master` through #2023. The candidate remains New for the separate NKS multi-zone/add-on SDK work. [#1902][issue1902] · [#2023][pr2023] |
| CAM-0007–CAM-0010 | IBM accelerator metadata/API-date validation, Tencent international TLS/CAM, KT contract fixtures, and AWS EBS Multi-AZ/Adaptive work remain open. The reviewed PRs improve nearby code paths and do not establish completion. [Development tracker](CB-Spider-Development-Candidates) · [Source comparison][diff] |

## 9. Priority-Based Development Checklist

- **P0** — Inventory active AWS and Alibaba v1 calls per service and specify migration acceptance criteria for permission errors, pagination, and waiters. Track AWS through #1118.
- **P1** — Check AKS pool OS/image inventory against the security bulletin and the regional image tracker. Verify patched CB-Spider build dependencies. Confirm NCP/NHN NKS upgrade windows. Add regression coverage around registered VPC NLB, autoscaling, and S3 HTTP outcomes before the next release.
- **P2** — Scope CAM-0012–CAM-0014 with mocks. Validate G7 offering, GPU metadata, and pricing for Seoul via non-mutating fixtures. Review Go SDK tag changes by service. Keep GCP PostgreSQL 19 and Flex-start GPU availability Preview checks explicit.
- **P3** — Continue watching Alibaba quota documentation changes and KT dated releases. Extend source coverage where region, account, or publication evidence was unavailable.

## 10. Coverage by CSP

| CSP | Status for the reviewed scope | Remaining verification |
|---|---|---|
| AWS | Official region launch and SDK feature changes verified | Account/AZ G7 availability and actual pricing |
| Azure | AKS advisory and retirement dates verified. Checked AKS/Network/Compute module paths did not show a changed stable tag against the baseline. | Linux image rollout and production exposure |
| GCP | Dated Compute, GKE and Cloud SQL changes and selected tags verified | Regional Hyperdisk/API behavior, Preview eligibility, and DB maintenance impact |
| Alibaba | V2 tags, ECS quota documentation date and Workbench effective date verified | Quota diff and rollout behavior |
| Tencent | Module tag changes verified | Service API deltas and Seoul CAM/TLS behavior |
| IBM | Core/Networking releases and IKS fix pack verified | Live VPC rollout, DNS resolver use, and IAM cache behavior |
| NCP | Public-sector update and Kubernetes schedule verified. Checked Go SDK stable tag unchanged. | Commercial December rollout and account-level behavior |
| NHN | No new change in checked first-party release notes. Community tag unchanged. | Government-only HTTP/2 notice and account-specific catalogs |
| KT | Dated changes unverified. Checked community dependencies match the baseline. | Public rollout/release evidence and D1/Classic account contracts |

## 11. Official References

- [Pinned CB-Spider source][head] · [Baseline comparison][diff] · [Go dependencies][gomod] · [Public release][release]
- [Baseline report](Initial-Baseline-and-Gap-Analysis) · [Official CSP References](Official-CSP-References) · [Issue Tracking Status](Multi-Cloud-Issue-Tracking-Status) · [API & SDK Deprecation Tracker](API-and-SDK-Deprecation-Tracker)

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
