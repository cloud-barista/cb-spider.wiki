# Quota Info Guide

> **Language**: [English](#) | [한국어](Quota-Info-Guide(KR))

### 1. CB-Spider Quota Info Overview

- Users can retrieve quota information (limit, usage, available) per service type provided by each CSP.
- Quota retrieval is a two-step process:
  1. Call `ListQuotaServiceType` to get the list of available service types.
  2. Call `GetQuotaInfo` with a specific service type to retrieve detailed quota information.
- CB-Spider passes through the CSP's original quota items as-is. Values not exposed by the CSP are returned as `NA`.
- Supported CSPs: **AWS, Azure, GCP, Alibaba**

```text
┌─────────────────────────────────────────────────────────────┐
│                    CB-Spider Quota Info                     │
│                                                             │
│  ConnectionName (CSP + Region)                              │
│        │                                                    │
│        ├── ListQuotaServiceType()                           │
│        │      └── ServiceType list                          │
│        │           e.g. ec2, eks, Compute                   │
│        │                compute.googleapis.com, ecs         │
│        │                                                    │
│        └── GetQuotaInfo(ServiceType)                        │
│               └── Quotas                                    │
│                    ├── QuotaName                            │
│                    ├── Limit                                │
│                    ├── Used                                 │
│                    ├── Available                            │
│                    ├── Unit                                 │
│                    └── Description                          │
└─────────────────────────────────────────────────────────────┘
```

### 2. Prerequisites

#### 2.1 Common

- The target CSP Connection must be registered and working correctly.

#### 2.2 GCP

- **The Cloud Quotas API must be enabled in the GCP Project.**
- How to enable:
  - GCP Console: https://console.cloud.google.com/apis/library/cloudquotas.googleapis.com?project=spider
  - gcloud CLI: `gcloud services enable cloudquotas.googleapis.com --project=123456789012`

### 3. CB-Spider Quota API Specification

- Users can retrieve quota information in JSON format via the [CB-Spider REST API](https://cloud-barista.github.io/api/?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/master/api/swagger.yaml#/%5BCloud%20Metadata%5D%20Quota%20Info).

#### 3.1 Quota API Endpoints

```text
# List available service types for quota
GET /spider/quotaservicetype        - List Quota Service Types

# Get quota details for a specific service type
GET /spider/quotainfo               - Get Quota Info
```

#### 3.2 Request Parameters

**ListQuotaServiceType**

| Parameter | Description | Example |
|-----------|-------------|---------|
| ConnectionName | Name of the target Connection to query quota information | `aws-seoul-config`, `gcp-seoul-config` |

**GetQuotaInfo**

| Parameter | Description | Example |
|-----------|-------------|---------|
| ConnectionName | Name of the target Connection to query quota information | `aws-seoul-config` |
| ServiceType | Service type name obtained from `ListQuotaServiceType` | `ec2`, `compute.googleapis.com`, `ecs` |

#### 3.3 Response Schema

**Quota Information (QuotaInfo)**

| Field | Description | Example |
|-------|-------------|---------|
| CSP | Cloud provider name | `AWS`, `AZURE`, `GCP`, `ALIBABA` |
| Region | Region/location the quotas apply to | `ap-northeast-2`, `koreacentral`, `asia-northeast3`, `cn-beijing` |
| Quotas | List of quota details under the service type | See Quota below |

**Quota Detail (Quota)**

| Field | Description | Example |
|-------|-------------|---------|
| QuotaName | Quota item name | `Running On-Demand Standard (A, C, D, H, I, M, R, T, Z) instances`, `CPUs` |
| Limit | Maximum allowed value | `500`, `24`, `801` |
| Used | Currently consumed amount | `12`, `8`, `26` |
| Available | Remaining capacity (`Limit - Used`) | `488`, `16`, `775` |
| Unit | Unit of measurement | `count`, `vCPU`, `Count`, `NA` |
| Description | Additional quota information | AWS `QuotaArn`, etc. |

> **Note**
> - If the CSP does not expose `Used`, `Available`, `Unit`, etc., those values are returned as `NA`.
> - Quota item names and descriptions are passed through from the CSP as-is.

### 4. CB-Spider Quota API Examples

#### 4.1 List Service Types

```bash
curl -u "$SPIDER_USERNAME:$SPIDER_PASSWORD" -sX 'GET' 'http://localhost:1024/spider/quotaservicetype?ConnectionName=aws-seoul-config' | jq
```

**Response example:**

```json
{
  "ServiceTypes": [
    "ec2",
    "vpc",
    "ebs",
    ...
  ]
}
```

#### 4.2 Get Quota Info for a Service Type

```bash
curl -u "$SPIDER_USERNAME:$SPIDER_PASSWORD" -sX 'GET' 'http://localhost:1024/spider/quotainfo?ConnectionName=aws-seoul-config&ServiceType=ec2' | jq
```

**Response example:**

```json
{
  "CSP": "AWS",
  "Region": "ap-northeast-2",
  "Quotas": [
    {
      "QuotaName": "Attachments per transit gateway",
      "Limit": "5000",
      "Used": "NA",
      "Available": "NA",
      "Unit": "None",
      "Description": "QuotaArn=arn:aws:servicequotas:ap-northeast-2:635484366616:ec2/L-E0233F82"
    },
    {
      "QuotaName": "Running Dedicated z1d Hosts",
      "Limit": "2",
      "Used": "NA",
      "Available": "NA",
      "Unit": "None",
      "Description": "QuotaArn=arn:aws:servicequotas:ap-northeast-2:635484366616:ec2/L-F035E935"
    }
  ]
}
```

### 5. Test Results

- Test tool: [test/quota-info-test/quota-info-test.sh](test/quota-info-test/quota-info-test.sh)
- Test scope: Service type listing and per-service-type Quota Info retrieval

#### 5.1 AWS: Pass

```text
============================================================
 Test Result Summary
============================================================
 Connection      : aws-seoul-config
 Service Types   : 218
 Success         : 218
 Failure         : 0
============================================================
```

#### 5.2 Azure: Pass

```text
============================================================
 Test Result Summary
============================================================
 Connection      : azure-koreacentral-config
 Service Types   : 14
 Success         : 14
 Failure         : 0
============================================================
```

#### 5.3 GCP: Pass

```text
============================================================
 Test Result Summary
============================================================
 Connection      : gcp-seoul-config
 Service Types   : 46
 Success         : 46
 Failure         : 0
============================================================
```

#### 5.4 Alibaba: Pass

- During testing, the following 4 service types returned errors because they are not supported in the current region.
- This is an **expected exception** (see Caveats section for details).
  - `ros`
  - `openapiexplorer`
  - `sas`
  - `cloudsso`

```text
============================================================
 Test Result Summary
============================================================
 Connection      : alibaba-beijing-config
 Service Types   : 66
 Success         : 62
 Failure         : 4
============================================================
```

### 6. Caveats and Constraints

#### 6.1 Service Type Format Differs per CSP

- AWS: `ec2`, `vpc`, `ebs`, `eks`, etc.
- Azure: `Compute`, `ContainerService`, etc.
- GCP: `compute.googleapis.com`, `container.googleapis.com`, etc.
- Alibaba: `ecs`, `csk`, etc.

#### 6.2 Alibaba Region-Specific Service Availability

- The Alibaba service type list may include entries not supported in the current region.
  - There is no single API to retrieve only the service types available in the current region.
  - Filtering supported service types would require many individual `GetQuota` API calls.
- Therefore, a `GetQuotaInfo` request for certain service types may return the following error:
  - `ErrorCode: QUOTA.DIMENSION.VALUE.UNSUPPORT`

#### 6.3 Alibaba China Account Returns Quota Info in Chinese

- When using an Alibaba **China account**, the `QuotaName` and `Description` fields returned by the Quota API are provided **in Chinese**.
- This is presumed to be a CSP policy that cannot be overridden via API language options.

```json
{
  "QuotaName": "单次可购买的包年包月实例的最大数量",
  "Limit": "300",
  "Used": "0",
  "Available": "300",
  "Unit": "NA",
  "Description": "单次可购买的包年包月ecs的最大数量"
}
```

### 7. API Response Codes

| HTTP Status | Description |
|-------------|-------------|
| 200 OK | Request successful |
| 400 Bad Request | Invalid request (missing required parameter, invalid service type, etc.) |
| 404 Not Found | Target resource not found |
| 500 Internal Server Error | Internal server error or CSP API error |

### 8. References

- [CB-Spider REST API Documentation](https://cloud-barista.github.io/api/?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/master/api/swagger.yaml)

**CSP Console — Where to Check Quotas**

- **AWS**: https://ap-northeast-2.console.aws.amazon.com/servicequotas/home/services
- **Azure**: https://portal.azure.com/#view/Microsoft_Azure_Capacity/QuotaMenuBlade/~/overview
- **GCP**: https://console.cloud.google.com/iam-admin/quotas
- **Alibaba**: https://quotas.console.alibabacloud.com/products
