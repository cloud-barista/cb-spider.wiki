- ### CB-Spider User Interface 종류

  - *CB-Spider AdminWeb Tool*
    - AdminWeb Tool은 웹 기반 자원 관리 및 Spider와 CSP 사이의 자원 맵핑 관리 등을 제공하는 GUI 도구이다.
    - AdminWeb Tool은 자원 생성 시 기본 입력 값을 제공함으로써 처음 사용자에게 편의성을 제공한다. 

  - *CB-Spider CLI Tool*
    - CB-Spider는 터미널 환경 사용자를 위한 CLI 도구인 spctl을 제공한다. 
    - spctl은 yaml 또는 json 형식의 입출력을 선택적으로 활용이 가능하다.

  - *CB-Spider REST API* 
    - CB-Spider는 REST(Representational State Transfer) 환경 개발자를 위한 REST API를 제공한다. 
    - REST API를 위한 별도 라이브러리를 제공하지 않으며, 개발 언어별 REST 표준 라이브러리를 활용할 수 있다.
    - ※ HTTP GET 호출시 GET-BODY 형식과 RFC7231 준수하는 도구 호환성을 위해서 [GET-QueryParam 형식](https://github.com/cloud-barista/cb-spider/issues/557#issuecomment-1021203744)을 추가 제공한다.

  - *CB-Spider Go API*
    - CB-Spider는 Go 언어 개발자를 위한 Go API를 제공하며, 전용 클라이언트 라이브러리를 제공한다. 
    - Go API는 gRPC(google RPC) 기반으로 개발되었으며, 통신 속도가 빠르고 개발 언어 확장이 가능하다. 

<p align="center">
<img width=600 src="https://user-images.githubusercontent.com/46367962/208379236-00737144-87c2-4d1d-93e6-9283fcc588de.png">
<br>
</p>


- ### CB-Spider User Interface and Examples
  | Version | REST API | GO API| CLI Tool | AdminWeb Tool | Release Date | Notes |
  |:-------------:|:-------------:|:-------------:|:-------------:|:-------------:|:-------------:|:-------------:|
  | v0.7.6           | [[CCIM Spec]](https://documenter.getpostman.com/view/9027676/UzJJvJAB) &nbsp;&nbsp;[[CCTM Spec]](https://documenter.getpostman.com/view/24786935/2s9YJjSzUj) | Deprecated |  | [[Region/Zone Guide]](https://github.com/cloud-barista/cb-spider/wiki/AdminWeb-Region-Zone-Information-Guide)  | Oct 2023 | [+RegionZone](RegionZone-and-Driver-API) |
  | v0.7.0           | [[CCIM Spec]](https://documenter.getpostman.com/view/9027676/UzJJvJAB) &nbsp;&nbsp;[[CCTM Spec]](https://documenter.getpostman.com/view/24786935/2s8YzP24sD) |  |  |   | Nov 2022 | [+PMKS](Provider-Managed-Kubernetes-and-Driver-API) |
  | v0.6.13          | [[CCIM Spec]](https://documenter.getpostman.com/view/9027676/UzJJvJAB) &nbsp;&nbsp;[[CCTM Spec]](https://documenter.getpostman.com/view/9027676/2s83zpHfX3) |  |  | [[MyImage Guide]](AdminWeb-MyImage-Management-Guide) | Oct 2022 | [+MyImage](MyImage-and-Driver-API) |
  | v0.6.9           | [[CCIM Spec]](https://documenter.getpostman.com/view/9027676/UzJJvJAB) &nbsp;&nbsp;[[CCTM Spec]](https://documenter.getpostman.com/view/9027676/2s7ZLgJXEK) |  |  | [[Disk Guide]](AdminWeb-Disk-Management-Guide) | Sep 2022 | [+Disk](Disk-and-Driver-API), [+AnyCall](AnyCall-API-Extension-Guide) |
  | v0.6.6           | [[CCIM Spec]](https://documenter.getpostman.com/view/9027676/UzJJvJAB) &nbsp;&nbsp;[[CCTM Spec]](https://documenter.getpostman.com/view/9027676/VUqmuK1E) |  |   |        | Aug 2022  |
  | v0.6.1           | [[CCIM Spec]](https://documenter.getpostman.com/view/9027676/UzJJvJAB) &nbsp;&nbsp;[[CCTM Spec]](https://documenter.getpostman.com/view/9027676/UzQypiBx) |  |   |        | Jul 2022  | [+NLB](Network-Load-Balancer-and-Driver-API) |
  | v0.6.0           | [[CCIM Spec]](https://documenter.getpostman.com/view/9027676/UzJJvJAB) &nbsp;&nbsp;[[CCTM Spec]](https://documenter.getpostman.com/view/9027676/UzJLMFRR) | [[Examples]](https://github.com/cloud-barista/cb-spider/wiki/Go-API-Examples)          | [[CLI Spec]](CLI-Command-Specs) &nbsp;&nbsp;[[Examples]](https://github.com/cloud-barista/cb-spider/wiki/CLI-Examples)          | [[Guide]](https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-AdminWeb-%EB%8F%84%EA%B5%AC-%EC%86%8C%EA%B0%9C-%EB%B0%8F-%ED%99%9C%EC%9A%A9-%EA%B0%80%EC%9D%B4%EB%93%9C(Korean))          | Jul 2022          |
  | v0.5.3           | [[CCIM Spec]](https://documenter.getpostman.com/view/9027676/UzJJvJAB) &nbsp;&nbsp;[[CCTM Spec]](https://documenter.getpostman.com/view/9027676/UVyvvuHm#8a158223-ef76-4a42-ab89-a1800a0eec83) |  |  |  | Apr 2022 | +Root-Disk Type&Size
  | v0.5.0           | [[CCIM Spec]](https://documenter.getpostman.com/view/9027676/UV5ZBcCw) &nbsp;&nbsp;[[CCTM Spec]](https://documenter.getpostman.com/view/9027676/UV5ZBcCz) |[[Examples]](https://github.com/cloud-barista/cb-spider/wiki/Go-API-Examples)          | [[CLI Spec]](CLI-Command-Specs) &nbsp;&nbsp;[[Examples]](https://github.com/cloud-barista/cb-spider/wiki/CLI-Examples)          | [[Guide]](https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-AdminWeb-%EB%8F%84%EA%B5%AC-%EC%86%8C%EA%B0%9C-%EB%B0%8F-%ED%99%9C%EC%9A%A9-%EA%B0%80%EC%9D%B4%EB%93%9C(Korean))          | Dec 2021          |
  | v0.4.0           | [[CCIM Spec]](https://cloud-barista.github.io/rest-api/v0.4.0/spider/ccim/) &nbsp;&nbsp;[[CCTM Spec]](https://cloud-barista.github.io/rest-api/v0.4.0/spider/cctm/) &nbsp;&nbsp;[[Examples]](https://github.com/cloud-barista/cb-spider/wiki/REST-API-Examples)          | [[Examples]](https://github.com/cloud-barista/cb-spider/wiki/Go-API-Examples)          | [[CLI Spec]](CLI-Command-Specs) &nbsp;&nbsp;[[Examples]](https://github.com/cloud-barista/cb-spider/wiki/CLI-Examples)          | [[Guide]](https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-AdminWeb-%EB%8F%84%EA%B5%AC-%EC%86%8C%EA%B0%9C-%EB%B0%8F-%ED%99%9C%EC%9A%A9-%EA%B0%80%EC%9D%B4%EB%93%9C(Korean))          | Jun 2021          |
  | v0.3.0         | [[CCIM Spec]](https://cloud-barista.github.io/rest-api/v0.3.0/spider/ccim/) &nbsp;&nbsp;[[CCTM Spec]](https://cloud-barista.github.io/rest-api/v0.3.0/spider/cctm/)          | [[Examples]](https://github.com/cloud-barista/cb-spider/wiki/Go-API-Examples)          |  -         |  [[Guide]](https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-AdminWeb-%EB%8F%84%EA%B5%AC-%EC%86%8C%EA%B0%9C-%EB%B0%8F-%ED%99%9C%EC%9A%A9-%EA%B0%80%EC%9D%B4%EB%93%9C(Korean))         | Dec 2020          |
  | v0.2.0           | [[CCIM Spec]](https://cloud-barista.github.io/rest-api/v0.2.0/spider/ccim/) &nbsp;&nbsp;[[CCTM Spec]](https://cloud-barista.github.io/rest-api/v0.2.0/spider/cctm/)          | -          | -          | -          | Jun 2020          |          |
  | v0.1.0       | [[CCIM Spec]](https://cloud-barista.github.io/rest-api/v0.1.0/spider/ccim/) &nbsp;&nbsp;[[CCTM Spec]](https://cloud-barista.github.io/rest-api/v0.1.0/spider/cctm/)          | -          | -          | -          | Dec 2019          |

  - CCIM(CLOUD CONNECTION INFO MGMT): 클라우드 연결 설정 정보 관리    
    - Cloud Driver Info, Cloud Credential Info, Cloud Region/Zone Info, Cloud Connection Configuration Info

  - CCTM(CLOUD CONTROL MGMT): 클라우드 인프라 제어 관리
    - VM Image, MyImage, VM Spec, VPC/Subnet, SecurityGroup, VM KeyPair, VM, Disk
    - NLB 
    - Kubernetes

- ### 참고: CB-Spider 사용자 기능 및 활용 가이드
  - https://github.com/cloud-barista/cb-spider/wiki/features-and-usages
