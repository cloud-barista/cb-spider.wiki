## Region/Zone Driver API

<br>

---

### 1. CB-Spider Region/Zone 개요
- CB-Spider는 연동 대상 클라우드(CSP)가 제공하는 Region/Zone 목록을 동일 인터페이스로 제공한다.
- [CSP별 Region/Zone 제공 현황 분석 및 제공 정보 예시](https://docs.google.com/spreadsheets/d/1X0IV4p4FdF3PDD1VpBlZXTi4VHhADHJC/edit#gid=1180727129)
- [Region/Zone 추상화/규격 정의, Driver 개발 가이드](https://docs.google.com/spreadsheets/d/1DeEOcJZLBe3wJbb_e9A7DY3O3sITwoXp/edit#gid=748266323)
- [CSP별 Region/Zone 정보 제공 특이사항](https://github.com/cloud-barista/cb-spider/issues/905#issuecomment-1723298454)
- [RegionZone 제공 정보 개선 작업 완료](https://docs.google.com/presentation/d/1pe8SG-e6OJjMjGv2rhq6zmUFUApzsFl6/edit#slide=id.p1)


<br>

### 2. Region/Zone Driver Common API
- Source Tree
    ```
    $tree cb-spider/cloud-control-manager/cloud-driver/interfaces/
    cb-spider/cloud-control-manager/cloud-driver/interfaces/
    |-- CloudDriver.go
    |-- README.md
    |-- connect
    |   `-- CloudConnect.go
    `-- resources
        |-- AnyCallHandler.go
        |-- ClusterHandler.go
        |-- DiskHandler.go
        |-- IId.go
        |-- ImageHandler.go
        |-- KeyPairHandler.go
        |-- KeyValue.go
        |-- MyImageHandler.go
        |-- NLBHandler.go
        |-- RegionZoneHandler.go  <================= Region/Zone Driver API
        |-- SecurityHandler.go
        |-- VMHandler.go
        |-- VMSpecHandler.go
        `-- VPCHandler.go

    ```

- Driver API Spec ([latest](https://github.com/cloud-barista/cb-spider/blob/master/cloud-control-manager/cloud-driver/interfaces/resources/RegionZoneHandler.go))


<br>

### 3. CB-Spider Region/Zone REST API 규격
  - [최신 API Spec 참고](https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-User-Interface)

<br>