# VM Price Info Guide

> **Language**: [English](#) | [한국어](VM-Price-Info-Guide(KR))

<br>

### 1. CB-Spider VM Price Info Overview

- CB-Spider provides VM pricing information from various CSPs (Cloud Service Providers) through a unified API.
- Results are standardized in JSON format with a consistent structure.
- Users can leverage this for efficient price comparison and VM selection decisions in multi-cloud environments.
- The scope and validation criteria for the pricing information provided by CB-Spider are as follows:

	| Item | Description |
	|------|-------------|
	| **Provided Info** | OnDemand pricing based on VM Spec (USD / Hour) <br> ※ VM Spec Price: inclusion of Root Disk and Network varies per CSP |
	| **Method** | Latest pricing information based on each CSP's API <br> ※ Exception: GCP provides latest pricing based on [Compute Pricing Page](https://cloud.google.com/compute/all-pricing?hl=en) ([reason](GCP-Price-Info-Driver-Development-Guide)) |
	| **Accuracy** | Price: 100% accurate / Count: slight variance allowed |
	| **Validation** | Based on each CSP's official website pricing |
	| **Supported CSPs** | AWS, Azure, GCP, Alibaba, Tencent, IBM, NCP |

<br>

### 2. CB-Spider VM Price Info Status
- Validation status and notes per supported CSP are as follows:

	| CSP | Price Accuracy | Count | Official Pricing | Notes |
	|-----|----------------|-------|-----------------|-------|
	| **AWS** | Accurate | Same as Web | [AWS EC2 Pricing](https://aws.amazon.com/ec2/pricing/on-demand/) | |
	| **Azure** | Accurate | ~50 more than Web | [Azure VM Pricing](https://azure.microsoft.com/en-us/pricing/details/virtual-machines/linux/#pricing) | |
	| **GCP** | Accurate | Some difference from Web | [GCP Compute Pricing](https://cloud.google.com/compute/all-pricing?hl=en) | Prices provided based on VM Specs available via API <br> ※ `API VM Spec list` != `Compute Pricing Page VM Spec list` |
	| **Alibaba** | Accurate | May vary | [Alibaba ECS Pricing](https://www.alibabacloud.com/en/product/ecs?_p_lc=1&spm=a3c0i.7938564.8215766810.1.27fe441e3kyo5w) | Count based on Available Instance Types |
	| **Tencent** | Accurate | ~10 more than Web | [Tencent CVM Pricing](https://intl.cloud.tencent.com/pricing/cvm/overview) | |
	| **IBM** | Accurate | ~10 fewer than Web | [IBM Pricing](https://cloud.ibm.com/infrastructure/provision/vs) | Some items not provided via API |
	| **NCP** | Accurate | G3 pricing not available | [NCP Server Pricing](https://www.ncloud.com/product/compute/server#pricing) | Current API does not provide G3 pricing |

<br>

### 3. CB-Spider VM Price Info API and Response Examples
- Users can retrieve VM pricing information in JSON format via the following [CB-Spider REST API](https://cloud-barista.github.io/api/?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/master/api/swagger.yaml#/%5BCloud%20Metadata%5D%20Price%20Info):

  ```http
  GET /priceinfo/vm/{RegionName}
  ```

- Example API call and response for AWS `ap-northeast-2` (Seoul) region:

	#### [Request Example]

	```bash
	curl -s 'http://localhost:1024/spider/priceinfo/vm/ap-northeast-2?ConnectionName=aws-config01' | json_pp
	```

	#### [Response Example]

	```json
      {
         "CloudName" : "AWS",
         "Meta" : {
            "Description" : "Multi-Cloud Price Info",
            "Version" : "0.5"
         },
         "PriceList" : [
            {
               "PriceInfo" : {
                  "OnDemand" : {
                     "Currency" : "USD",
                     "Description" : "$2.1018 per On Demand Linux m7gd.8xlarge Instance Hour",
                     "Price" : "2.1018",
                     "PricingId" : "SJ7S6NGHJ8HZZW7K.JRTCKXETXF.6YS6EN2CT7",
                     "Unit" : "Hour"
                  },
                  "CSPPriceInfo" : {... omitted ...}
               },
               "ProductInfo" : {
                  "Description" : "productFamily= Compute Instance, version= 20250918064406",
                  "ProductId" : "SJ7S6NGHJ8HZZW7K",
                  "VMSpecInfo" : {
                     "DiskSizeGB" : "-1",
                     "MemSizeMiB" : "131072",
                     "Name" : "m7gd.8xlarge",
                     "Region" : "ap-northeast-2",
                     "VCpu" : {
                        "ClockGHz" : "-1",
                        "Count" : "32"
                     }
                  },
                  "CSPProductInfo" : {... omitted ...}
               },
               "ZoneName" : "NA"
            },
            ...
	```

<br>

- Example API call and response using the `simple` option:
  - `simple` option: returns only VMSpecName instead of the full VMSpec structure

	#### [Request Example]

	```bash
	curl -s 'http://localhost:1024/spider/priceinfo/vm/ap-northeast-2?ConnectionName=aws-config01&simple' | json_pp
	```

	#### [Response Example]

	```json
      {
         "CloudName" : "AWS",
         "Meta" : {
            "Description" : "Multi-Cloud Price Info",
            "Version" : "0.5"
         },
         "PriceList" : [
            {
               "PriceInfo" : {
                  "OnDemand" : {
                     "Currency" : "USD",
                     "Description" : "$2.1018 per On Demand Linux m7gd.8xlarge Instance Hour",
                     "Price" : "2.1018",
                     "PricingId" : "SJ7S6NGHJ8HZZW7K.JRTCKXETXF.6YS6EN2CT7",
                     "Unit" : "Hour"
                  },
                  "CSPPriceInfo" : {... omitted ...}
               },
               "ProductInfo" : {
                  "Description" : "productFamily= Compute Instance, version= 20250918064406",
                  "ProductId" : "SJ7S6NGHJ8HZZW7K",
                  "VMSpecName" : "m7gd.8xlarge"
                  },
                  "CSPProductInfo" : {... omitted ...}
               },
               "ZoneName" : "NA"
            },
            ...
	```

<br>

### 4. CB-Spider VM Price Info AdminWeb Example
- Navigate to the target CSP and go to the `Price` page as shown below.

![image](https://github.com/user-attachments/assets/8b14598a-06b1-415c-a332-32b37f8cb778)

<br>

- Select the target Region and request VM Price information.

![image](https://github.com/user-attachments/assets/8bf58348-3b35-4fc1-bd5b-17b4d7cf0f77)

<br>

- Example of AWS VM Price Info provided:

![image](https://github.com/user-attachments/assets/f4615f5c-518a-4fa5-a937-15c06b3e7e89)
