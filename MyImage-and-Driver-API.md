## MyImage and Driver API

<br>

```
- CB-Spider MyImage Specification V0.1
- V0.1 : Driver 검토/개발 용
```

- 검토의견: https://github.com/cloud-barista/cb-spider/issues/718
- 분석참고: [주요 CSP VM Snapshot 제공 기능 분석]()

---

### 1. CB-Spider MyImage Overview
- Snapshot은 현재 운영 중인 자원의 상태를 저장한 후 필요 시에 동일한 상태로 복제하여 재 생산할 수 있는 기능을 말한다.
- Snapshot은 VM의 상태를 저장해주는 'VM Snapshot'과 Disk(Volume)의 데이터 상태를 저장해주는 'Disk Snapshot'이 존재한다.
- CB-Spider MyImage 관리 기능은 VM Snapshot 실행과 결과로 생성된 VM Image(MyImage 중 한 종류)를 관리하는 기능을 제공한다.
  - MyImage 종류: VM Snapshot 결과 이미지, 사용자가 직접 업로드한 이미지(지원 미정) 등이 될 수 있다
- CB-Spider VM Snapshot은 운영 중인 VM의 상태와 VM에 Attach된 Data-Disk의 상태도 저장된다.
  - VM 상태에는 VM의 운영체제, 추가 설치된 SW, VM에 저장된 파일 등을 포함하며, 
    - 세부 항목은 CSP마다 차이가 있을 수 있다.
    - 예시: Command History의 경우 AWS와 같이 복제되는 경우와 Azure, GCP와 같이 복제되지 않는 경우가 있음
    - CB-Spider에서는 이와 같은 세부 항목의 차이는 고려하지 않고, 각 CSP별 특성을 그대로 제공한다.
  - VM에 연동된 Data-Disk도 함께 저장되므로 상태 저장을 원하지 않을 경우에는 
    - 대상 VM에서 먼저 Data-Disk를 Detach 후 Snapshot을 요청해야 한다.
- CB-Spider는 아래 그림과 같이 MyImage는 VM Snapshot과 Image를 관리하며, VM Image의 사용은 VM 관리 기능에서 활용한다.


<br>

<p align="center">
<img width=900 src="https://user-images.githubusercontent.com/46367962/184271577-59d62b17-6375-47b5-ae32-9bbbb0ee8029.png">
<br>
<br>
<b>[CB-Spider VM Snapshot 및 MyImage 활용 개요]</b>
</p>

<br>

