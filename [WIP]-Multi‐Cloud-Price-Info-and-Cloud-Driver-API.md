## Multi-Cloud Price Info Features and Cloud Driver API

<br>

```
◉ CB-Spider Price Info Specification V0.5
```

- 검토의견: TBD
- 제공현황: [CSP별 Price 정보 제공 현황 분석 및 제공 정보 예시](https://docs.google.com/spreadsheets/d/1n-XzAeUZXOw59Xmb7Ihxc4lMF_rElUUC/edit?usp=sharing&ouid=108635813398159139552&rtpof=true&sd=true)

---

#### [Notice]

  ```
  ※ CB-Spider가 제공하는 모든 가격 정보는 대상 CSP API를 활용하여 제공한다.
    - 가격 및 요금 산정 기준 등 모든 세부 정보는 CSP가 제공하는 관련 정보를 참고한다.

  ※ 대상 CSP의 모든 제품에 대한 가격 정보를 제공하지 않을 수 있다.
    - 이 경우 대상 CSP가 제공하지 않는 정보일 수도 있고,
    - CB-Spider 제공 범위가 아닐 수도 있다.
    - 또한, 추상화 과정에서 누락되었을 수도 있다.

  ※ API 반환 결과에는 대상 CSP에 따라 일부 정보가 제공 되지 않는 경우가 있다. 
    - 이 경우 'NA'로 표시될 수 있다. (NA: Nat Applicable)
    - 이러한 경우는 주로 대상 CSP에게는 과금에 영향을 주지 않는 정보 이거나, 
      - 대상 CSP API로 제공되지 않는 정보일 수 있다.
      - 또한, 추상화 변환 과정에서 누락되었을 수도 있다.

  ※ 제공 되는 가격은 실제 제공 받을 수 있는 가격과는 차이가 발생할 수도 있다.
    - 이 경우 대상 CSP가 제공하는 가격 정보의 대상 조건이 달라서 발생할 수 있다.
    - 또한, 추상화 변환 과정에서 변형되었을 수도 있다.
  ```

### 1. CB-Spider Price Info Overview
- CB-Spider는 연동 대상 클라우드(CSP)가 제공하는 컴퓨팅 인프라에 대한 가격 정보(Price Info)를 
  - 동일한 인터페이스를 사용하여 검색할 수 있는 기능을 제공한다. 
  - filter 검색을 제공하며, 검색 결과는 JSON 포맷으로 제공한다.
  - 가격을 결정 짓는 조건 및 과금 정책 조건 등 가격 정보 특성 상 CSP가 제공하는 가격 정보 추상화를 최소화 하고, 
  - CSP별 가격 및 과금에 의미 있는 정보는 그대로 제공한다.
- 가격 정보 제공 구조
  - 구조는 다음 그림과 같고, 주요 처리 흐름은 다음과 같다.
  - 사용자는 Global Schema View(JSON 구조)를 대상으로 API를 사용하여 filter 기반 질의(G-Query; Global-Query) 요청
  - Driver는 대상 CSP가 제공하는 Local Schema(JSON 구조)를 대상으로 CSP API를 사용하여 질의(L-Query; Local-Query) 요청
  - Driver는 L-Query 질의 결과를 Global Schema View를 준수하는 JSON 구조로 변환하여 반환

<p align="center">
<img width="550" src="https://github.com/cloud-barista/cb-spider/assets/46367962/47006164-0c8a-44d0-9b28-a9a5232388c4">
<br>


### 2. CB-Spider 가격 정보 제공 대상
- 기본 제공 대상: 컴퓨팅 인프라 관련 자원 및 서비스, 세부 정보는 CSP별로 다를 수 있음
- CSP별 제공 대상 및 분류: CSP가 제공하는 Product Family(Category) 분류 및 제공 정보에 의존적임
  - AWS 경우 제공 대상 범위 예시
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

### 3. Price Info API 반환 정보 구조 및 추상화 개요
1. Price API 반환 결과의 JSON 구조
  - Price API의 결과는 JSON 포맷이며, 주요 구조는 다음과 같다.(그림 및 JSON 포맷 가격 정보 예시 참고)
    - (1) 클라우드 가격 리스트(`cloudPriceList`)
      - Cloud별 가격 정보를 Array 형태로 반복 포함
      - cloudName 및 priceList Key로 구성
    - (2) CSP 이름(`cloudName`)
      - 가격 정보를 포함시킬 대상 CSP 이름
    - (3) 가격 리스트(`priceList`)
      - 제품(product)별 가격 정책을 Array 형태로 반복 포함
      - serviceCode, product, terms, version 및 publicationDate로 구성
    - (4) 제품 정보(`product`)
      - 제품에 대한 정보를 포함
      - sku, productFamily, commonAttributes 및 attributes Key로 구성

<p align="center">
<img width="750" src="https://github.com/cloud-barista/cb-spider/assets/46367962/db74529e-df52-4376-a73d-bad87878e8ba">
<br>

  - JSON 포맷 가격 정보 예시
    ```json
    {
        "meta": {
            "version": "v0.1",
            "description": "Multi-Cloud Price Info"
        },
        "cloudPriceList": [
            {
                "cloud": "AWS",
                "priceList": [
                    {
                        "serviceCode": "AmazonEC2",
                        "product": {
                            "sku": "2223RRAP6Z3VBN3N",
                            "productFamily": "Compute Instance",
                            "commonAttributes": {
                                "regionName": "us-east-1",
                                "instanceType": "c5d.2xlarge",
                                "vcpu": "8",
                                "memory": "16 GiB",
                                "storage": "1 x 200 NVMe SSD",
                                "gpu": "2", 
                                "gpuMemory": "NA",
                                "operatingSystem": "RHEL",
                                "preInstalledSw": "SQL Web"
                            },
                            "attributes": {
                                "servicename": "Amazon Elastic Compute Cloud",
                                "servicecode": "AmazonEC2",
                                "regionCode": "us-east-1",
                                "location": "US East (N. Virginia)",
                                "vpcnetworkingsupport": "true",
                                "instanceType": "c5d.2xlarge",
                                "vcpu": "8",
                                "memory": "16 GiB",
                                "storage": "1 x 200 NVMe SSD",
                                "processorArchitecture": "64-bit",
                                "physicalProcessor": "Intel Xeon Platinum 8124M",
                                "processorFeatures": "Intel AVX; Intel AVX2; Intel AVX512; Intel Turbo",
                                "clockSpeed": "3 GHz",
                                "ecu": "39",
                                "gpuMemory": "NA",
                                "networkPerformance": "Up to 10 Gigabit",
                                "operatingSystem": "RHEL",
                                "preInstalledSw": "SQL Web"
                            }
                        },
                        "terms": {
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
                                "2223B6PCG6QAUYY6.NQ3QZPMQV9": {
                                    "priceDimensions": {
                                        "2223B6PCG6QAUYY6.NQ3QZPMQV9.2TG2D8R56U": {
                                            "unit": "Quantity",
                                            "description": "Upfront Fee",
                                            "appliesTo": [],
                                            "rateCode": "2223B6PCG6QAUYY6.NQ3QZPMQV9.2TG2D8R56U",
                                            "pricePerUnit": {
                                                "USD": "5421"
                                            }
                                        },
                                        "2223B6PCG6QAUYY6.NQ3QZPMQV9.6YS6EN2CT7": {
                                            "unit": "Hrs",
                                            "endRange": "Inf",
                                            "description": "USD 0.0 per Windows with SQL Server Web (Amazon VPC), c6i.large reserved instance applied",
                                            "appliesTo": [],
                                            "rateCode": "2223B6PCG6QAUYY6.NQ3QZPMQV9.6YS6EN2CT7",
                                            "beginRange": "0",
                                            "pricePerUnit": {
                                                "USD": "0.0000000000"
                                            }
                                        }
                                    },
                                    "sku": "2223B6PCG6QAUYY6",
                                    "effectiveDate": "2022-04-01T00: 00: 00Z",
                                    "offerTermCode": "NQ3QZPMQV9",
                                    "termAttributes": {
                                        "LeaseContractLength": "3yr",
                                        "OfferingClass": "standard",
                                        "PurchaseOption": "All Upfront"
                                    }
                                }
                            }
                        },
                        "version": "20231117170615",
                        "publicationDate": "2023-11-17T17: 06: 15Z"
                    },
                    {
                        "_product": "..."
                    }
                ]
            }
        ]
    }
    ```

2. 공통 정보/개별 정보
  - Computing Instance Family(Category) 공통 정보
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


