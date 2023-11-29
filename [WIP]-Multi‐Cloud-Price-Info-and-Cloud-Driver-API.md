## Multi-Cloud Price Info Features and Cloud Driver API

<br>

```
◉ CB-Spider Price Info Specification V0.1
```

- 검토의견: TBD
- 제공현황: [CSP별 Price 정보 제공 현황 분석 및 제공 정보 예시](https://docs.google.com/spreadsheets/d/1n-XzAeUZXOw59Xmb7Ihxc4lMF_rElUUC/edit?usp=sharing&ouid=108635813398159139552&rtpof=true&sd=true)

---

#### [Notice]

  ```
  ※ CB-Spider가 제공하는 모든 가격 정보는 대상 CSP API를 활용하여 제공한다.
    - 가격 및 요금 산정 기준 등에 대한 세부 정보는 CSP가 제공하는 관련 정보를 참고한다.

  ※ 대상 CSP의 모든 제품에 대한 가격 정보를 제공하지 않을 수도 있다.
    - 이 경우 대상 CSP가 API를 통해서 제공하지 않는 정보일 수도 있고,
    - CB-Spider의 제공 범위가 아닐 수도 있다.
    - 또한, 추상화 과정에서 누락 되었을 수도 있다.

  ※ API 반환 결과에는 대상 CSP에 따라 일부 정보가 제공 되지 않는 경우가 있다. 
    - 이 경우 'NA'로 표시될 수 있다. (NA: Nat Applicable)
    - 이러한 경우는 주로 대상 CSP에게는 과금에 영향을 주지 않는 정보 이거나, 
      - 대상 CSP API로 제공되지 않는 정보일 수 있다.
      - 또한, 추상화 변환 과정에서 누락 되었을 수도 있다.

  ※ 제공 되는 가격은 실제 제공 받을 수 있는 가격과는 차이가 발생할 수도 있다.
    - 이 경우 대상 CSP가 제공하는 가격 정보 산출 조건 입력이 달라서 발생할 수도 있다.
    - 또한, 프로모션 등의 반영 되지 않은 가격일 수 있다.
  ```

### 1. CB-Spider 가격 정보 개요
- CB-Spider는 연동 대상 클라우드(CSP)가 제공하는 컴퓨팅 인프라에 대한 가격 정보(Price Info)를 
  - 동일한 API를 사용하여 제공하는 기능을 제공한다.
  - filter 검색을 제공하며, 검색 결과는 JSON 포맷으로 제공한다. 
    - filter 적용 가능한 대상 field는 모든 CSP가 제공할 수 있는 field로 제한 된다.
  - 가격을 결정 짓는 조건 및 과금 정책 조건 등 가격 정보 특성 상 CSP가 제공하는 가격 정보 추상화를 최소화 하고, 
  - CSP별 가격 및 과금에 의미 있는 정보는 대상 CSP 정보 그대로 포함하여 제공한다.
- 가격 정보 제공 구조
  - CB-Spider가 제공하는 가격 정보 제공 구조는 다음 그림과 같고, 주요 처리 흐름은 다음과 같다.
  - 사용자는 Global Schema View(JSON 구조)를 대상으로 API를 사용하여 filter 기반 질의(G-Query; Global-Query) 요청
  - Driver는 대상 CSP가 제공하는 Local Schema(JSON 구조)를 대상으로 CSP API를 사용하여 질의(L-Query; Local-Query) 요청
  - Driver는 L-Query 질의 결과를 Global Schema View를 준수하는 JSON 구조로 변환하여 제공

<p align="center">
<img width="550" src="https://github.com/cloud-barista/cb-spider/assets/46367962/47006164-0c8a-44d0-9b28-a9a5232388c4">
<br>


### 2. CB-Spider 가격 정보 제공 대상 자원 및 서비스
- CB-Spider가 제공하는 가격 정보 제공 대상은 컴퓨팅 인프라 관련 자원 및 서비스이며, 
  - CSP별로 컴퓨팅 인프라 자원 및 서비스 구성은 다를 수 있다.
- 대상 CSP API를 이용하여 제공 대상 자원 및 서비스 분류를 활용하며, 
  - AWS 경우 제공 대상 범위 예시가 다음과 같고, 다음 정보는 Spider API를 통해서 목록을 제공한다.
    ```
    "productFamily" : "CPU Credits",
    "productFamily" : "Compute Instance (bare metal)",
    "productFamily" : "Compute Instance",
    "productFamily" : "Data Transfer",
    "productFamily" : "Dedicated Host",
    "productFamily" : "EBS direct API Requests",
    "productFamily" : "Elastic Graphics",
    "productFamily" : "Fast Snapshot Restore",
    "productFamily" : "Fee",
    "productFamily" : "IP Address",
    "productFamily" : "Load Balancer",
    "productFamily" : "Load Balancer-Application",
    "productFamily" : "Load Balancer-Network",
    "productFamily" : "NAT Gateway",
    "productFamily" : "Provisioned Throughput",
    "productFamily" : "Storage Snapshot",
    "productFamily" : "Storage",
    "productFamily" : "System Operation"
    ```

### 3. CB-Spider 가격 정보 구조 및 추상화 개요
- **CB-Spider가 제공하는 가격 정보 주요 구조(JSON 구조)는 그림과 같다.**
  - (1) 클라우드 가격 리스트(`json:"cloudPriceList"`)
    - `(2) CSP 이름` 및 `(3) 가격 리스트` 정보를 한 세트로 Array 형태로 반복 포함한다.
  - (2) CSP 이름(`json:"cloudName"`)
    - 가격 정보를 포함시킬 대상 CSP 이름(Cloud 이름)
  - (3) 가격 리스트(`json:"priceList"`)
    - `(4) 제품 정보` 및 `(5) 가격 정보`를 한 세트로 Array 형태로 반복 포함한다. 
  - (4) 제품 정보(`json:"productInfo"`)
    - 제품을 이해할 수 있는 제품 ID, 제공 리전 이름 및 제품의 속성 정보 등을 포함한다.
  - (5) 가격 정보(`json:"priceInfo"`)
    - 가격 정보는 사용자가 선택할 수 있는 여러 종류의 `(6) 가격 정책`을 포함한다. 
  - (6) 가격 정책(`json:"pricePolicies"`)
    - 제품 사용 시 과금 책정 방법 및 비용 등의 정보를 포함한다.

<p align="center">
<img width="750" src="https://github.com/cloud-barista/cb-spider/assets/46367962/6e1a4dad-7bfe-491a-aedd-f86a95b47729">
<br>

<br>

- **CB-Spider 가격 정보 추상화 구조 및 CSP 원본 정보**
  - CB-Spider가 제공하는 가격 정보 예시는 다음과 같다. 
    ```JSON
    {
        "meta": {
            "version": "v0.1",
            "description": "Multi-Cloud Price Info"
        },
        "cloudPriceList": [
            {
                "cloudName": "AWS",
                "priceList": [
                    {
                        "productInfo": {
                            "productId": "2223RRAP6Z3VBN3N",
                            "regionName": "us-east-1",
                            "instanceType": "c5d.2xlarge",
                            "vcpu": "8",
                            "memory": "16 GiB",
                            "storage": "1 x 200 NVMe SSD",
                            "gpu": "2", 
                            "gpuMemory": "NA",
                            "operatingSystem": "RHEL",
                            "preInstalledSw": "SQL Web",
                            + "cspProductInfo": { ... }            <=====
                        }, 
                        "priceInfo": {                        
                            "pricingPolicies": [
                                {
                                    "pricingId": "2223B6PCG6QAUYY6.JRTCKXETXF",
                                    "pricingPolicy": "OnDemand",                                
                                    "unit": "Hrs",
                                    "currency": "USD",
                                    "price" : "0.2773000000",
                                    "description": "$0.2773 per Dedicated Windows with SQL Web c6i.large Instance Hour"
                                },
                                {
                                    "pricingId": "2223B6PCG6QAUYY6.7NE97W5U4E",
                                    "pricingPolicy": "Reserved",
                                    "pricingPolicyInfo": {
                                        "LeaseContractLength": "1yr",
                                        "OfferingClass": "convertible",
                                        "PurchaseOption": "No Upfront"
                                    },
                                    "unit": "Hrs",
                                    "currency": "USD",
                                    "price" : "0.2489500000",
                                    "description": "Windows with SQL Server Web (Amazon VPC), c6i.large reserved instance applied"
                                }
                            ],
                            + "cspPriceInfo": { ... }         <====
                            }
                        }
                    }
                ]
            }
        ]
    }
    ```

  - 예시에 표시된 다음 2가지 정보를 제외한 모든 정보들은 추상화된 정보이다.
    - (1) 제품 정보(`productInfo`)에 포함된 `cspProductInfo`: 대상 CSP가 제공하는 제품 관련 원본 정보를 포함(JSON 구조, CSP별 자체 구조 제공)
    - (2) 가격 정보(`priceInfo`)에 포함된 `cspPriceInfo`: 대상 CSP가 제공하는 가격 관련 원본 정보를 포함(JSON 구조, CSP별 자체 구조 제공)
  - 추상화된 정보는 모든 CSP에 대해서 가능한 동일한 구조의 정보를 제공하며,
  - **사용자는 추상화된 정보에 대해서만 Filter 검색을 요청할 수있다.**


  - CB-Spider JSON 포맷의 AWS 가격 정보 예시(※ AWS Driver 개발 시 변경 될 수 있음)
    ```JSON
    {
        "meta": {
            "version": "v0.1",
            "description": "Multi-Cloud Price Info"
        },
        "cloudPriceList": [
            {
                "cloudName": "AWS",
                "priceList": [
                    {
                        "productInfo": {
                            "productId": "2223RRAP6Z3VBN3N",
                            "regionName": "us-east-1",
                            "instanceType": "c5d.2xlarge",
                            "vcpu": "8",
                            "memory": "16 GiB",
                            "storage": "1 x 200 NVMe SSD",
                            "gpu": "2", 
                            "gpuMemory": "NA",
                            "operatingSystem": "RHEL",
                            "preInstalledSw": "SQL Web",
                            "cspProductInfo": {
                                "productFamily": "Compute Instance",
                                "attributes": {
                                    "enhancedNetworkingSupported": "Yes",
                                    "intelTurboAvailable": "Yes",
                                    "memory": "16 GiB",
                                    "dedicatedEbsThroughput": "Up to 2250 Mbps",
                                    "vcpu": "8",
                                    "classicnetworkingsupport": "false",
                                    "capacitystatus": "Used",
                                    "locationType": "AWS Region",
                                    "storage": "1 x 200 NVMe SSD",
                                    "instanceFamily": "Compute optimized",
                                    "operatingSystem": "RHEL",
                                    "intelAvx2Available": "Yes",
                                    "regionCode": "us-east-1",
                                    "physicalProcessor": "Intel Xeon Platinum 8124M",
                                    "clockSpeed": "3 GHz",
                                    "ecu": "39",
                                    "networkPerformance": "Up to 10 Gigabit",
                                    "servicename": "Amazon Elastic Compute Cloud",
                                    "gpuMemory": "NA",
                                    "vpcnetworkingsupport": "true",
                                    "instanceType": "c5d.2xlarge",
                                    "tenancy": "Shared",
                                    "usagetype": "BoxUsage:c5d.2xlarge",
                                    "normalizationSizeFactor": "16",
                                    "intelAvxAvailable": "Yes",
                                    "processorFeatures": "Intel AVX; Intel AVX2; Intel AVX512; Intel Turbo",
                                    "servicecode": "AmazonEC2",
                                    "licenseModel": "No License required",
                                    "currentGeneration": "Yes",
                                    "preInstalledSw": "SQL Web",
                                    "location": "US East (N. Virginia)",
                                    "processorArchitecture": "64-bit",
                                    "marketoption": "OnDemand",
                                    "operation": "RunInstances: 0210",
                                    "availabilityzone": "NA"
                                },
                                "sku": "2223RRAP6Z3VBN3N"
                            }
                        }, 
                        "priceInfo": {                        
                            "pricingPolicies": [
                                {
                                    "pricingId": "2223B6PCG6QAUYY6.JRTCKXETXF",
                                    "pricingPolicy": "OnDemand",                                
                                    "unit": "Hrs",
                                    "currency": "USD",
                                    "price" : "0.2773000000",
                                    "description": "$0.2773 per Dedicated Windows with SQL Web c6i.large Instance Hour"
                                },
                                {
                                    "pricingId": "2223B6PCG6QAUYY6.7NE97W5U4E",
                                    "pricingPolicy": "Reserved",
                                    "pricingPolicyInfo": {
                                        "LeaseContractLength": "1yr",
                                        "OfferingClass": "convertible",
                                        "PurchaseOption": "No Upfront"
                                    },
                                    "unit": "Hrs",
                                    "currency": "USD",
                                    "price" : "0.2489500000",
                                    "description": "Windows with SQL Server Web (Amazon VPC), c6i.large reserved instance applied"
                                }
                            ],
                            "cspPriceInfo": {
                                "OnDemand": {
                                    "2223B6PCG6QAUYY6.JRTCKXETXF": {
                                        "priceDimensions": {
                                            "2223B6PCG6QAUYY6.JRTCKXETXF.6YS6EN2CT7": {
                                                "unit": "Hrs",
                                                "endRange": "Inf",
                                                "description": "$0.2773 per Dedicated Windows with SQL Web c6i.large Instance Hour",
                                                "appliesTo": [],
                                                "rateCode": "2223B6PCG6QAUYY6.JRTCKXETXF.6YS6EN2CT7",
                                                "beginRange": "0",
                                                "pricePerUnit": {
                                                    "USD": "0.2773000000"
                                                }
                                            }
                                        },
                                        "sku": "2223B6PCG6QAUYY6",
                                        "effectiveDate": "2023-11-01T00: 00: 00Z",
                                        "offerTermCode": "JRTCKXETXF",
                                        "termAttributes": {}
                                    }
                                },
                                "Reserved": {
                                    "2223B6PCG6QAUYY6.7NE97W5U4E": {
                                        "priceDimensions": {
                                            "2223B6PCG6QAUYY6.7NE97W5U4E.6YS6EN2CT7": {
                                                "unit": "Hrs",
                                                "endRange": "Inf",
                                                "description": "Windows with SQL Server Web (Amazon VPC), c6i.large reserved instance applied",
                                                "appliesTo": [],
                                                "rateCode": "2223B6PCG6QAUYY6.7NE97W5U4E.6YS6EN2CT7",
                                                "beginRange": "0",
                                                "pricePerUnit": {
                                                    "USD": "0.2489500000"
                                                }
                                            }
                                        },
                                        "sku": "2223B6PCG6QAUYY6",
                                        "effectiveDate": "2022-04-01T00: 00: 00Z",
                                        "offerTermCode": "7NE97W5U4E",
                                        "termAttributes": {
                                            "LeaseContractLength": "1yr",
                                            "OfferingClass": "convertible",
                                            "PurchaseOption": "No Upfront"
                                        }
                                    },
                                    "2223B6PCG6QAUYY6.4NA7Y494T4": {
                                        "priceDimensions": {
                                            "2223B6PCG6QAUYY6.4NA7Y494T4.6YS6EN2CT7": {
                                                "unit": "Hrs",
                                                "endRange": "Inf",
                                                "description": "Windows with SQL Server Web (Amazon VPC), c6i.large reserved instance applied",
                                                "appliesTo": [],
                                                "rateCode": "2223B6PCG6QAUYY6.4NA7Y494T4.6YS6EN2CT7",
                                                "beginRange": "0",
                                                "pricePerUnit": {
                                                    "USD": "0.2372200000"
                                                }
                                            }
                                        },
                                        "sku": "2223B6PCG6QAUYY6",
                                        "effectiveDate": "2022-04-01T00: 00: 00Z",
                                        "offerTermCode": "4NA7Y494T4",
                                        "termAttributes": {
                                            "LeaseContractLength": "1yr",
                                            "OfferingClass": "standard",
                                            "PurchaseOption": "No Upfront"
                                        }
                                    }
                                }
                            }
                        }
                    }
                ]
            }
        ]
    }
    ```

- 제품 종류별 추상화 정보
  - `Computing Instance` Family(Category) 추상화 정보
    ```JSON
    "productInfo": {
        "productId": "2223RRAP6Z3VBN3N",
        "regionName": "us-east-1",
        "instanceType": "c5d.2xlarge",
        "vcpu": "8",
        "memory": "16 GiB",
        "storage": "1 x 200 NVMe SSD",
        "gpu": "2", 
        "gpuMemory": "NA",
        "operatingSystem": "RHEL",
        "preInstalledSw": "SQL Web",
        + "cspProductInfo": { ... }            <=====
    }, 
    ```
  - 그 외 common 정보

3. filter 규격

### 2. CB-Spider Price Info API 활용 예시
1) product family(category) 검색 및 선택
2) product family에 대한 1개 결과 검색(반환 JSON 구조 확인용)
3) JSON 구조 확인 후 원하는 가격 정보를 위한 Filter 검색

- AWS Storage 가격 정보 검색
- AWS EC2 
 
### Cloud Driver 개발 가이드
* Cloud Driver 1차 개발 대상은 다음과 같습니다.
  - AWS
  - GCP
  - Alibaba
  - Tencent
  - Azure
  - IBM VPC
  - NCP Classic
  - NCP VPC
  - 제외 대상([분석 정보 참고](https://docs.google.com/spreadsheets/d/1n-XzAeUZXOw59Xmb7Ihxc4lMF_rElUUC/edit?usp=sharing&ouid=108635813398159139552&rtpof=true&sd=true)) 
    - OpenStack: 기능을 제공하지 않음(기본 배포 버전 기준)
    - NHN, KT Classic, KT VPC: API를 제공하지 않음

* 반환 값은 기본적으로 AWS가 제공하는 JSON 구조와 유사하게 정의하였습니다.
  - AWS의 경우 Key 이름, 값 등 가급적 변형하지 않고 활용
  - 사유: AWS의 경우 제공하는 정보 수가 많아서 가급적 변환 부하 최소화
- Key 이름은 camelCase 준수: 소문자로 시작, 2단어 이상일 경우 2번째 단어부터 첫글자 대문자
  - 예시: serviceName
  - 예외: CSP 제공 Key를 그대로 활용하는 경우(예시: servicename)
- 가급적 모든 정보는 API로 얻은 값을 활용
  - 사유: 가격 제공 정보는 변경될 확률이 많음, 변경시 잘못된 정보를 제공할 수 있음. 가격관련 잘못된 정보는 민감할 수 있음
  - 예시: productFamily 목록, API로 얻은 정보에서 추출하여 제공
- 부득이 값이 없는 경우 `NA`로 표시(N/A 아님)
- 변환 대상: 반환하는 JSON 구조, 세부 Key:Value는 CSP 값 제공
- 변환하면 안되는 것들
  - 상품 구성 정보: CSP마다 의미 있는 상품 정보가 다름
  - 가격 책정 모델(과금 방식): 책정 모델에 따라 기본 요금이 다를 수 있음
  - 가격 단위: 단위에 따가 기본 요금이 다를 수 있음
- 가격 정보 관련
  - 통화 정보를 함께 제공, 기본적으로 USD 값으로 제공 
  - USD 값 획득 불가시, CSP가 제공하는 default 통화 정보와 가격 제공(환율 적용 금지)
- API 호출 비용 및 QPS(Query/Sec)고려하여 CSP API 최소 호출 개발 필요


