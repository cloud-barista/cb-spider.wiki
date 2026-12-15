# CB-Spider Initial Multi-Cloud Baseline & Gap Analysis

> **Language**: [English](#) | [한국어](Initial-Baseline-and-Gap-Analysis(KR))

| Field | Value |
|---|---|
| Maintained by | Codex |
| Analysis Type | Baseline |
| Report Date | 2026-12-15 KST · ISO 2026-W51 |
| Analysis Period | Initial baseline covering earlier notices that still affect the current code and major changes verified through 12:12 KST on 2026-12-15 |
| CB-Spider Branch | `master` |
| CB-Spider Commit SHA | [`51fdd5029ed5048c7642d4345c6a4e02a5119aa4`][spider] |
| Analysis Coverage | Nine CSPs, pinned dependencies, drivers and shared interfaces, REST/AdminWeb, and public releases and notices |
| Verification Limitations | Static code review and public sources. Account-specific API responses, SKU quotas, regional rollout, production workloads and incidents, and advisory reachability could not be verified. |

*Edition update, 2026-12-15 KST. Published English and Korean editions and updated the maintainer label to Codex.*

## 1. Executive Summary

- **Immediate priorities** — Unsupported AWS and Alibaba Cloud Go SDK versions remain in active VM, network, and disk paths. AWS tracks the remaining migration in [#1118][issue1118]. Alibaba Cloud should begin with ECS and VPC. The review found no evidence of a service API shutdown or customer outage. The Docker builder still uses Go 1.26.2, which predates the December security fixes. [AWS notice][aws-eos] · [Alibaba Cloud notice][ali-eos] · [Dockerfile][docker] · [Go release history](https://go.dev/doc/devel/release#go1.26.12)
- **Operational dates** — Mandatory Google Cloud SQL maintenance runs December 11–18 for instances with applicable maintenance windows. Application database reconnection needs its own verification alongside the recent CB-Spider provisioning and TLS fixes. NCP NKS 1.34 reaches end of support in January 2027. NHN NKS 1.32 is scheduled to reach end of support on February 28, 2027. [Cloud SQL notice][gcp-maint] · [NCP NKS][ncp-nks] · [NHN NKS][nhn-nks]
- **Development candidates** — The tracker includes Compute Engine TPU v5e, NHN Instance v2.1 and Block Storage v3, AWS EBS Multi-AZ, and normalization of IBM accelerator specifications. Verify new-subnet egress defaults before upgrading the Azure network SDK. [Development candidates](CB-Spider-Development-Candidates)

## 2. Analysis Scope & Methodology

- The review read the remote source HEAD and Wiki `master`, then pinned source inspection to the commit above. It checked required versions in `go.mod`, checksum entries in `go.sum`, driver imports, client construction, and call paths. Stable SDKs were compared by module path using stable tags and official repositories. SDK and REST API versions are recorded separately.
- The review sampled compute and accelerators, networking and DNS, block/image/object storage, Kubernetes, databases, regions and zones, authentication/TLS, and specs, pricing, and purchase options. Announcement and effective dates are distinguished where both are available. GA and Preview labels follow the provider's documentation.
- The December 14 preliminary report could not be located in the remote Wiki or the available workspace at the start of the investigation. The baseline was independently established from current evidence and the pinned code. Future weekly comparisons start from this report's cutoff.
- Public issues, pull requests, and the [latest public release v0.14.0][spider-release] were reviewed. The release and the analyzed `master` commit represent separate points in the repository history. The review used static verification and did not run tests against live cloud resources.

## 3. CB-Spider Current Implementation Status

| Implementation | Verified behavior | Change considerations |
|---|---|---|
| Cloud drivers | Drivers cover nine providers. KT uses separate `kt` and `ktclassic` directories. The NCP VPC driver also creates a Classic client for a fallback in key deletion. | Preserve platform authentication, zone mapping, and existing resource lookups through SDK migrations. |
| Shared VM, subnet, and accelerator models | [`VMReqInfo`][vm-if] exposes `AssignPublicIP`. The shared models include [`SubnetInfo`][vpc-if] and [`VMSpecInfo.Accelerator`][spec-if]. [#1885][pr1885] added accelerator display for AWS, Azure, and GCP. | Verify provisioning support for each GPU/TPU/NPU independently of display coverage. Preserve the existing `Gpu` field and raw specification JSON. |
| Kubernetes | [`ClusterInfo/NodeGroupInfo`][k8s-if] and provider-specific `ClusterHandler` implementations. The [AdminWeb cluster creation page][admin-k8s] uses driver responses for version and image selections. | If centralizing Kubernetes version eligibility, validate each provider's supported combinations. |
| Object Storage | [`S3Manager.go`][s3] uses `minio-go/v7` and SigV4 in `NewS3Client` and `NewS3ClientForBucketCreation`. Azure also has a separate Blob SDK path. | Assess this path independently of AWS Go SDK v1. Verify Alibaba's native OSS V4 signing and S3-compatible SigV4 as separate contracts. |
| REST/AdminWeb | Reviewed the [Swagger specification][swagger], [shared VM spec handler][spec-rest], [AdminWeb VM Compute][admin-spec], and [VPC creation information][admin-vpc]. | Test optional request fields, response schemas, resource IDs, zones, and UI defaults when adding a field. |

## 4. CSP API & SDK Version Baseline

The stable tag comparison applies to each named module path. Multi-module SDKs can use different release versions for each service.

| CSP | API and SDK in use | Stable comparison or public provider contract | Source |
|---|---|---|---|
| AWS | EC2 Query `2016-11-15` and EKS `2017-11-01`. Go v1 `v1.39.4`, Go v2 core `v1.43.8`, EC2 `v1.323.0`, EKS `v1.93.0`. | Go v1 ended support and its final tag is `v1.55.8`. Go v2 core/EC2/EKS `v1.50.0 / v1.355.0 / v1.108.0`, ELBv2 `v1.68.0`, Route 53 `v1.75.0`, RDS `v1.138.0`, Pricing `v1.53.0`. | [EC2 API][aws-api] · [EKS API version][aws-eks-api] · [SDK release][aws-sdk] |
| Azure | VM ARM `2025-11-01` via `armcompute/v8 v8.0.0`, VNet ARM `2025-05-01` via `armnetwork/v9 v9.0.0`, and AKS Managed Clusters `2026-02-01` via `armcontainerservice/v9 v9.1.0`. Also `azidentity v1.13.1` and `azblob v1.6.4`. | Verified SDK tag and request API pairs are VM `v9.0.1 / 2026-04-01`, VNet `v10.0.0 / 2025-07-01`, and AKS v9 `v9.8.0 / 2026-09-01`. Identity `v1.15.0`, Blob `v1.8.4`. Storage REST `2026-04-06` is fully deployed. `2026-10-06` has limited tenant exceptions. | [Compute changelog][az-compute] · [Network changelog][az-network] · [AKS tag][az-aks-sdk] · [Storage API][az-storage] |
| GCP | Compute/Container/DNS `v1`, TPU AnyCall `v1`, Cloud SQL Admin `v1beta4`, and Billing `v1` with some `v1beta` use. `google.golang.org/api v0.272.0`, Storage `v1.56.0`, Cloud Quotas `v1.6.0`. | Go API client `v0.319.0`, Storage `v1.71.1`, and Cloud Quotas `v1.14.1`. Compare the features and contracts of Compute Engine REST `v1` and Cloud SQL Admin stable `v1` separately. | [Go API client][gcp-sdk] · [Cloud Go modules][gcp-cloudgo] · [Compute API][gcp-compute-api] · [SQL Admin v1][gcp-sql-api] |
| Alibaba | ECS `2014-05-26`, VPC `2016-04-28`, ACK `2015-12-15`. V1 `v1.63.103`. V2 ECS `v4.0.1`, VPC `v6.4.0`, ACK `v4.5.8`. | V2 stable ECS `v7.11.8`, VPC `v7.5.1`, ACK `v8.3.3`. V1 remains unsupported with the `v1.63.107` tag. | [SDK support matrix][ali-matrix] · [ECS SDK][ali-ecs] · [VPC SDK][ali-vpc] · [ACK SDK][ali-ack] |
| Tencent | CVM/VPC/CBS `2017-03-12`, CLB `2018-03-17`, TKE `2018-05-25`. CVM `v1.0.1064`, VPC `v1.3.134`, CLB `v1.0.415`, common `v1.3.136`, and TKE international SDK `v3.0.1453+incompatible`. | CVM `v1.3.230`, VPC `v1.3.226`, CLB `v1.3.231`, common `v1.3.233`, international SDK `v3.0.1544+incompatible`. Check domestic TKE tags and international API calls separately. | [Go SDK][tc-sdk] · [International SDK][tc-intl] · [Cloud API][tc-api] |
| IBM | VPC REST `/v1`, Go SDK `v0.82.1` with default date `2026-04-07`. Core `v5.25.1`, network `v0.56.1`, Databases `v0.8.1`. | VPC `v0.93.0` defaults to `2026-10-06`. Core `v5.25.4`, network `v0.56.4`, Databases `v0.8.3`. API version dates determine when changes apply. | [Pinned SDK source][ibm-old] · [New SDK source][ibm-new] · [API changelog][ibm-api] |
| NCP | `vserver/v2`, `vpc/v2`, `vloadbalancer`, and `vnks/v2`. Official `ncloud-sdk-go-v2 v1.6.30`. | `v1.6.32`. The tag comparison shows NKS managed add-ons, multi-zone LB subnet lists, node pool zone information, a Pod Identity credential provider, and concurrent credential refresh changes. | [Official tag comparison][ncp-sdk] · [Server API][ncp-server] · [NKS API][ncp-nks-api] |
| NHN | Community `nhncloud-sdk-go v0.0.3`. Nova Instance v2, Image v2, Neutron v2.0, and the `volumev2` client. NKS also uses the driver's `NewContainerInfraV1` path. | The provider documents Instance v2.1, Block Storage v3, NKS Public API v2, and S3-compatible Object Storage. A public first-party general-purpose IaaS Go SDK could not be verified. The community stable tag is `v0.0.3`. | [NHN API][nhn-api] · [Community Go SDK][nhn-sdk] |
| KT | D1 uses `ktcloudvpc-sdk-go v0.0.0-20260713072217-58ff4a0ab139` for Compute v2, Network v2.0, Image v2, Volume v2, and LB v1. Classic uses `ktcloud-sdk-go v0.2.1-0.20251103105234-6cbc5279b7fb` with Server/LB v1 or v2 by zone. | The @D OpenStack-compatible REST API and @G API are documented. A first-party general-purpose Go SDK and a dated public API changelog could not be verified. The D1 community SDK's public default commit matches the pin. The Classic `v0.2.0` stable tag predates the pinned pseudo-version. | [@D API][kt-d] · [@G API][kt-g] · [D1 community SDK][kt-sdk] · [Classic community SDK][kt-classic-sdk] |

## 5. Provider Changes & CB-Spider Gaps

| CSP / Area | Official change and timing | Verified CB-Spider paths | Impact and response | Priority |
|---|---|---|---|---|
| AWS · Compute/Network/Storage/Auth | Go v1 support ended 2025-07-31. EC2 Go v2 changed credential cache refresh behavior on 2026-12-14. | [`AwsDriver.go`][aws-driver] `newAWSSession` and `ConnectCloud`, [`StartVM`][aws-vm], [`CreateNLB`][aws-nlb], [`CreateDisk`][aws-disk], and EKS [`AddNodeGroup`][aws-eks]. Some VMSpec paths already use EC2 v2. | Migrate remaining v1 calls by service. Test authentication, regions, error classification, pagination, waiters, and HTTP timeouts. No AWS API shutdown was verified. [AWS EOL][aws-eos] · [EC2 changelog][aws-ec2-sdk] | P0 |
| AWS · Storage/Network/Kubernetes | EBS Multi-AZ announcement 2026-11-30, EC2 SDK support 12-01, and reserved volume parameters 12-10. NLB QUIC CID encryption reached the SDK on 12-10 and the service announcement on 12-11. EKS `DescribeUpdate` gained platform version information on 12-14. | [`CreateDisk`][aws-disk] builds single-AZ requests and validates disk types. [`CreateNLB`][aws-nlb] and [EKS update lookup][aws-eks-update] use v1 service clients. | Test Multi-AZ and Adaptive Volume constraints individually. Evaluate NLB request fields and key management for QUIC CID while testing existing TCP/UDP requests. Evaluate the new EKS fields for future use. [EBS notice][aws-ebs] · [EBS constraints][aws-ebs-type] · [NLB notice][aws-quic] · [EKS release][aws-sdk] | P2 |
| Azure · Network/Security | APIs released after 2026-03-31 default new VNet subnets to private. Basic LB retired 2025-09-30. Blob TLS 1.0/1.1 ended 2026-02-03. | [`CreateVPC` and `AddSubnet`][az-vpc-code] omit `DefaultOutboundAccess`. New [NLBs][az-nlb] and [public IPs][az-ip] specify Standard SKU. | The pinned VNet API is `2025-05-01`. Test public IP on/off, explicit NAT/egress, and updates to existing VNets before adopting a newer API. Preserve Standard SKU creation. [Outbound access][az-egress] · [Basic LB][az-basic] · [Blob TLS][az-tls] | P1 |
| Azure · Kubernetes/Accelerators | AKS Azure Linux 2.0 support ended 2025-11-30 and image removal began 2026-10-31. NP FPGA retires on 2027-05-31. | [`createCluster` and `AddNodeGroup`][az-k8s] specify Linux and leave `OSSKU` unset. | Check scaling and reimage risk for existing Azure Linux 2.0 pools. Verify pool responses and version-specific defaults. Confirm whether any NP resources are in use. [AKS node images][az-node] · [VM series dates][az-vm-eol] | P1 |
| GCP · TPU/Compute/Storage | Compute Engine API support for TPU v5e and multi-host slices was announced on 2026-12-10. A4 Hyperdisk Throughput reached GA the same day. | [TPU AnyCall][gcp-any] uses TPU REST v1 and requests fixed `v3-8`. VM [`StartVM`][gcp-vm] calls Compute `Instances.Insert`. [VMSpec][gcp-spec] reads zonal MachineTypes and accelerator metadata. | Design how to represent a single TPU VM and a multi-host lifecycle in the shared model. Validate machine-specific Hyperdisk types, IOPS/throughput exposure, and existing disk behavior. [Compute release notes][gcp-compute] · [TPU migration][gcp-tpu] | P2 |
| GCP · Database/Auth | Mandatory Cloud SQL maintenance began 2026-12-01. Instances with applicable existing windows are in the 12-11–18 phase. Go API client v0.319.0 changed default HTTP redirect handling on 12-14, the official GitHub release date. | [Cloud SQL `CreateRDBMS` and `GetRDBMS`][gcp-rdb] use `v1beta4`. The baseline HEAD includes the Edition/TLS fix in [#1993][pr1993]. | Check database reconnection and transaction retries during maintenance. Test token refresh, permitted endpoints and redirects, timeouts, and least privilege when upgrading the SDK. [Maintenance notice][gcp-maint] · [SDK release][gcp-sdk] | P1 |
| Alibaba · Compute/Network/IAM | Go SDK V1 support ended 2025-03-01. Since 2025-12-20 UTC+8, ECS `DescribeInstances` and `DescribeDisks` return HTTP 403/`Forbidden.RAM` when RAM permission is missing. | [`AlibabaDriver.go`][ali-driver] initializes ECS/VPC V1 and V2. [`ListVM`][ali-vm] uses the [V1 Describe helpers][ali-common], and VM detail includes a disk lookup. | Prioritize V2. Distinguish missing permission from empty results. Check 403/429/5xx, pagination, request IDs, cleanup after failures, and existing IIDs. [SDK EOL][ali-eos] · [RAM notice][ali-ram] | P0 |
| Alibaba · Storage/Regions | ECS added tag-based snapshot policy association in selected regions 2026-09-10 and announced all-region availability 10-08. Region documentation was updated 12-11. OSS Signature V1 restrictions began in phases on 2025-03-01 and 09-01. | VM, image, and disk paths and the [shared S3 client][s3] were checked. A rollout diff for the 12-11 document could not be verified. | Evaluate tag-based snapshot consistency. Migrate native OSS V1 signing wherever it is found. Test the current S3-compatible SigV4 path for new buckets and region signing. [ECS release notes][ali-ecs-notes] · [Regions][ali-regions] · [OSS notice][ali-oss] | P2 |
| Tencent · Security/Pricing | Some CVM Describe/InquiryPrice operations gained stricter authorization on 2025-06-30. TencentCloud API ended TLS 1.0/1.1 outside mainland China, including Seoul, at 00:00 UTC+8 on 2026-12-01. | [`TencentDriver.go`][tc-driver] builds CVM/VPC/CLB/TKE clients. [`GetPriceInfo`][tc-price] calls `DescribeZoneInstanceConfigInfos`. The driver review found no setting that forces legacy TLS. | Test restricted CAM roles, TLS ≥1.2, deployment proxies, Seoul endpoints, and SDK error handling. Tag changes alone do not establish a production failure. [CAM notice][tc-cam] · [TLS notice][tc-tls] | P1 |
| IBM · Compute/Network/Storage | Flex reservations for 96/128 vCPUs reached all regions on 2026-12-08. The API changelog previews `InstanceProfile.zones` and staged, version-dated asynchronous DELETE 204→202 changes. | [`IBMCloudDriver.ConnectCloud`][ibm-driver] uses the SDK's default API date. Reviewed [`ListVMSpec` and `setVmSpecInfo`][ibm-spec] and [`DeleteDisk`][ibm-disk]. Disk deletion already waits for 404. | Test date changes and optional fields with fixtures. Track Flex reservations separately from VM creation. Confirm SDK responses and zones before normalizing Gaudi/MI300X metadata. [VPC releases][ibm-release] · [API changelog][ibm-api] · [Accelerators][ibm-accel] | P2 |
| NCP · Compute/Kubernetes | Classic server quota increases ended for all Classic customers on 2026-03-01. The provider FAQ describes limits on creating new Classic servers for its stated customer scope. VPC uses Server v2. NKS v1.34 support ends in 2027-01. | [`NCPDriver.ConnectCloud`][ncp-driver] also creates a Classic client. [`StartVM`][ncp-vm] uses VPC vserver. [`CreateCluster` and `AddNodeGroup`][ncp-cluster] and add-on code are present. | Verify VPC provisioning and the Classic key-management fallback independently. Compare v1.6.32 multi-zone subnet and add-on changes with the current implementation. Check v1.34 selection and errors. [Classic notice][ncp-classic] · [FAQ][ncp-faq] · [NKS][ncp-nks] · [SDK comparison][ncp-sdk] | P1 |
| NHN · Compute/Storage/Kubernetes | Instance API v2.1 and Block Storage API v3 launched on 2026-10-27 with v2 still available. NKS added v1.36.4 and platform `1.202611.0` support on 11-24. | [`NHNDriver.go`][nhn-driver] `getVMClient` and `getVolumeClient`, [`StartVM`][nhn-vm], and [`DeleteDisk`][nhn-disk]. | Compare regional service catalogs and migrate Nova and Cinder in phases. Test the default page size of 100, image and volume attachment extensions, snapshots, and status waits. [Compute][nhn-compute] · [Block Storage][nhn-block] · [NKS releases][nhn-k8s-release] | P2 |
| KT · Compute/Network/Storage/API | KT publishes the token-based @D OpenStack-compatible API and @G Classic OpenAPI. A dated retirement announcement or new stable Go SDK announcement could not be verified. | D1 [`getVMClient`, `getVolumeClient`, and `getNLBClient`][kt-driver] use the zone for catalog region selection. Classic [`getVMClient` and `getNLBClient`][kt-classic] branch between M2 and standard zones. | Test D1 catalogs, Classic API versions by zone, authentication expiry, and disk state after VM deletion. Confirm provider notices before scheduling an API version change. [@D API][kt-d] · [@G API][kt-g] · [Disk management][kt-disk-wiki] | P2 |

## 6. Critical Issues & Technical Debt

| Priority | Item | Evidence and next checks |
|---|---|---|
| P0 | Unsupported AWS and Alibaba SDKs | Maintain a service-by-service inventory and migrate in stages. Preserve region and permission errors and existing successful responses. AWS tracks the work in [#1118][issue1118]. |
| P1 | Cloud SQL maintenance and reconnection | The provider confirms the maintenance window. Impact on individual accounts and actual downtime could not be verified. Test reconnection, timeouts, retries, and TLS. [Google Cloud notice][gcp-maint] · [#1993][pr1993] |
| P1 | SDK/API authentication compatibility | Check Alibaba RAM 403 handling, Tencent TLS retirement and CAM rules, and Azure Blob TLS 1.2 using fixtures and deployed network paths. Prioritize affected calls and policies when evaluating version differences. [RAM][ali-ram] · [Tencent TLS][tc-tls] · [Blob TLS][az-tls] |
| P1 | NLB creation for registered NCP/NHN VPCs | [#1902][issue1902] is open. Test a registered VPC ID and a new VPC's NameId. |
| P1 | IBM IAM credential rotation and cache | [#1777][issue1777] is open. Verify rotation, cache limits, and concurrent access. |
| P1 | GCP AnyCall credential handling | Static review identified a need to reduce how sensitive data is stored and displayed. Production exposure could not be verified. Review access control, masking, and retention with owners. |

### Public Go Security Advisories

The 227 module versions declared in `go.mod` were queried in OSV. After deduplicating aliases, the advisories below matched four modules. The review considered direct imports and runtime reachability separately. The Go version used to build deployed binaries could not be verified.

| Dependency | Evidence and follow-up |
|---|---|
| `github.com/aws/aws-sdk-go v1.39.4` | AWS S3 Crypto advisories matched the module version. No direct import of the affected package was found, and general S3 requests use `minio-go/v7`. Verify remaining reachability as part of CAM-0001. [GO-2022-0635](https://pkg.go.dev/vuln/GO-2022-0635) · [GO-2022-0646](https://pkg.go.dev/vuln/GO-2022-0646) |
| `golang.org/x/crypto v0.58.0` | The OpenPGP advisory matched. No direct import of that package was found. Check transitive reachability in the binary. [GO-2026-5932](https://pkg.go.dev/vuln/GO-2026-5932) |
| `github.com/labstack/echo/v4 v4.16.1` | The REST dependency is present. The review found no direct use of the relevant middleware and could not verify individual deployments. Test REST and proxy boundaries with v4.16.3 or later. [GO-2026-6872](https://pkg.go.dev/vuln/GO-2026-6872) · [GO-2026-6875](https://pkg.go.dev/vuln/GO-2026-6875) |
| `golang.org/x/net v0.61.0` and Go toolchain | Four advisories matched x/net by version. The two newer HTTP advisories are fixed in x/net v0.64.0 and Go 1.26.12/1.27.5. The [Dockerfile][docker] pins `golang:1.26.2`; verify builds from that path. CI uses `go-version-file`. [GO-2026-6860](https://pkg.go.dev/vuln/GO-2026-6860) · [GO-2026-6866](https://pkg.go.dev/vuln/GO-2026-6866) · [GO-2026-7051](https://pkg.go.dev/vuln/GO-2026-7051) · [GO-2026-7052](https://pkg.go.dev/vuln/GO-2026-7052) · [Go release history](https://go.dev/doc/devel/release) |

## 7. API & SDK Deprecation Tracker

The [cumulative tracker](API-and-SDK-Deprecation-Tracker) records status and evidence. Follow AWS and Alibaba SDK retirements until the remaining calls are removed, and repeat imminent NCP and NHN Kubernetes end dates in weekly reports. Track GCP T4/P4 through 2027-08-01 and confirm with operators whether older AKS or EKS images are in use.

## 8. CB-Spider Development Candidates

| New IDs | Candidates | Priority |
|---|---|---|
| CAM-0001, CAM-0002 | Migrate remaining AWS Go SDK v1 calls and start Alibaba Go SDK V2 migration with ECS/VPC | P0 |
| CAM-0003, CAM-0004 | Azure VNet egress contract and GCP Compute Engine TPU v5e | P1 / P2 |
| CAM-0005, CAM-0006 | NHN Nova v2.1/Cinder v3 and NCP NKS multi-zone/add-on SDK compatibility | P2 / P2 |
| CAM-0007, CAM-0008 | IBM accelerator/zone metadata and API date, and Tencent TLS/CAM regressions | P2 / P1 |
| CAM-0009, CAM-0010 | KT D1/Classic contracts and AWS EBS Multi-AZ/Adaptive Volumes | P2 / P2 |
| CAM-0011 | Verify security fixes for the Go toolchain and HTTP dependencies | P1 |

See the [development tracker](CB-Spider-Development-Candidates) and [issue tracking status](Multi-Cloud-Issue-Tracking-Status) for proposed scope, acceptance criteria, tests, and linked work.

## 9. Priority-Based Development Roadmap

- **P0** — Compare the AWS service inventory in [#1118][issue1118] against completed migrations. Start Alibaba migration planning with VM and disk `Describe*` calls and RAM 403 handling. Require removal of active legacy calls and passing tests for permitted and denied requests, empty lists, and page boundaries.
- **P1** — Check reconnection during Cloud SQL maintenance. Validate Azure egress and AKS OS SKU combinations when moving to newer VNet APIs. Review NKS production versions for NCP and NHN. Test Tencent CAM/TLS, IBM IAM caching, and registered NCP/NHN VPC NLB behavior. Assess advisory reachability and patch priority.
- **P2** — Add mocks and contract fixtures for TPU v5e, NHN Instance v2.1/Cinder v3, IBM accelerator and zone metadata, AWS EBS Multi-AZ, and KT API compatibility. Preserve candidate IDs as the work progresses.
- **P3** — Track demand and operational adoption of Alibaba tag-based snapshot policies, AWS QUIC CID encryption, Azure NP replacement, and GCP GPU migration guidance.

## 10. Coverage & Verification Limits by CSP

| CSP | Covered | Unverified or still under review |
|---|---|---|
| AWS | SDK EOL and releases, EC2/EBS/NLB/EKS, current S3 path, and pricing SDK imports | Complete comparison of regional SKUs, account limits, and S3/RDS options |
| Azure | VM/VNet/AKS tags and REST dates, egress, TLS, Basic SKU, and VM retirements | Existing Basic resources and pools by account, all other AKS major SDK paths, and live egress under newer APIs |
| GCP | Compute/accelerators/GKE, Cloud SQL, Go API and Storage clients, and TPU AnyCall | Customer database impact and complete regional verification of multi-host TPU and Hyperdisk |
| Alibaba | ECS/VPC/ACK SDKs and RAM, ECS snapshots and regions, and OSS signing restrictions | Previous revision of the 12-11 region document, and a full SLB/RDS/pricing and ancillary SDK diff |
| Tencent | CVM/VPC/CLB/TKE APIs and tags, CAM/TLS, and pricing calls | Service-wide API changelogs, international TKE feature differences, and live COS calls |
| IBM | VPC API/SDK default dates, Flex reservations, accelerators/zones, planned DELETE change, and IAM issue | 202 rollout schedule, account-specific SKUs, and detailed DNS/COS/DB/IKS diffs |
| NCP | Classic notices, VPC Server, and NKS API and SDK comparison | The 1.33 support table gives conflicting schedule and technical-support entries. Actual Classic permission responses across regions remain unverified. |
| NHN | Official Instance/Image, network/LB, Block Storage and NKS APIs, and community Go client | General-purpose first-party Go SDK and account-specific v2.1/v3 service catalogs |
| KT | Official @D/@G APIs and separate community Go clients | First-party general-purpose Go SDK, EOL dates, dated API changes, and whether a new change occurred |

**Still under review** indicates additional work remains. **Unverified** indicates that public sources and the authorized static review could not establish the result. Use **no change** for cases where a comparison confirmed the same version, notice, or code behavior.

## 11. Official References

- Pinned CB-Spider source, dependencies, releases, and public issues. [Source commit][spider] · [go.mod][gomod] · [go.sum][gosum] · [v0.14.0][spider-release] · [Issue Tracking Status](Multi-Cloud-Issue-Tracking-Status)
- Provider APIs, releases, SDKs, security, and retirement notices. [Official CSP References](Official-CSP-References)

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
