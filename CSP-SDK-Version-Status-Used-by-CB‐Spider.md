# CSP SDK Version Status Used by CB-Spider (as of 2026-09-07)

**Legend:** ✅ Up to date · 🔶 Minor version behind · 🔴 Significantly behind / outdated scheme · 🆕 Newer major version available · ℹ️ Non-standard versioning (self-maintained SDK)

| CSP | SDK Module | Version Used in cb-spider | Latest Stable Version | Notes |
|---|---|---|---|---|
| **AWS** | `aws-sdk-go` (v1) | v1.39.4 | v1.55.8 | 🔴 v1 series, significantly outdated |
| | `aws-sdk-go-v2` | v1.43.8 | v1.46.0 | 🔶 Slightly behind |
| | `aws-sdk-go-v2/service/ec2` | v1.323.0 | v1.329.0 | 🔶 Slightly behind |
| **Azure** | `sdk/azcore` | v1.21.1 | v1.23.1 | 🔶 Slightly behind |
| | `sdk/azidentity` | v1.13.1 | v1.14.1 | 🔶 Slightly behind |
| | `armcompute/v8` | v8.0.0 | v8.3.0 | 🔶 Slightly behind (v8 line) |
| | `armnetwork/v9` | v9.0.0 | v9.0.0 | ✅ Up to date 🆕 New major v10.0.0 released |
| | `storage/azblob` | v1.6.4 | v1.8.0 | 🔶 Slightly behind |
| **GCP** | `google.golang.org/api` | v0.272.0 | v0.297.0 | 🔶 Slightly behind |
| | `cloud.google.com/go` | v0.123.0 | v0.123.0 | ✅ Up to date |
| | `cloud.google.com/go/storage` | v1.56.0 | v1.67.0 | 🔶 Slightly behind |
| **Alibaba Cloud** | `alibaba-cloud-sdk-go` (legacy) | v1.63.103 | v1.63.107 | ✅ Up to date |
| | `ecs-20140526/v4` (new, Tea-based) | v4.24.17 | v4.26.10 | 🔶 Slightly behind (v4 line) 🆕 New major v7.11.1 released |
| | `vpc-20160428/v6` | v6.4.0 | v6.16.0 | 🔶 Slightly behind |
| | `cs-20151215/v4` | v4.5.8 | v4.5.8 | ✅ Up to date (v4 line) 🆕 New major v5.9.8 released |
| **Tencent Cloud** | `tencentcloud-sdk-go/common` | v1.3.136 | v1.3.174 | 🔶 Slightly behind |
| | `.../cvm` | v1.0.1064 | v1.3.173 | 🔴 Pinned to old versioning scheme, significantly behind |
| | `.../vpc` | v1.3.134 | v1.3.174 | 🔶 Slightly behind |
| | `tencentcloud-sdk-go-intl-en` | v3.0.1453 | v3.0.1482 | 🔶 Slightly behind |
| **IBM** | `go-sdk-core/v5` | v5.21.2 | v5.23.3 | 🔶 Slightly behind |
| | `vpc-go-sdk` | v0.82.1 | v0.91.0 | 🔶 Slightly behind |
| | `platform-services-go-sdk` | v0.97.2 | v0.103.1 | 🔶 Slightly behind |
| **OpenStack** | `gophercloud/v2` | v2.12.0 | v2.14.0 | 🔶 Slightly behind |
| **NHN Cloud** | `cloud-barista/nhncloud-sdk-go` | v0.0.2 (pseudo, commit 2026-05-22) | v0.0.1 (last tagged release) | ℹ️ No official vendor SDK; cb-spider tracks unreleased HEAD, ahead of last tag |
| **NCP (Naver Cloud Platform)** | `NaverCloudPlatform/ncloud-sdk-go-v2` | v1.6.30 | v1.6.31 | ✅ Official SDK, essentially up to date |
| **KT Cloud** | `cloud-barista/ktcloud-sdk-go` | v0.2.1 (pseudo, commit 2025-11-03) | v0.2.0 (last tagged release) | ℹ️ No official vendor SDK; cb-spider tracks unreleased HEAD, ahead of last tag |
| | `cloud-barista/ktcloudvpc-sdk-go` | v0.0.0 (pseudo, commit 2026-07-13) | No tags exist | ℹ️ Used directly at HEAD, no releases ever tagged |
