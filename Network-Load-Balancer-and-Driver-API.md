# Work In Progress

<br>

```
- CB-Spider Network Load Balancer(NLB) Specification V0.1
  - Version 0.1: Driver 개발용
```

### 1. CB-Spider NLB Overview
- VPC 내의 VM을 향한 입력 네트워크 부하 분산(Load Balancing)을 관리하가 위해서 
  - 특정 VPC에 소속되는 Network Load Balancer(NLN)를 구성할 수 있다.
- NLB는 Public 타입과 Internal 타입을 선택할 수 있다. 
  - Public Type: 외부 인터넷 클라이언트 요청에 대한 부하 분산 (default)
  - Internal Type: 내부 VM 사이 요청에 대한 부하 분산
- NLB는 Region 범위와 Global 범위에서 운영을 선택할 수 있다.
  - Regional NLB: 단일 Region에서 운영 (default)
  - Global NLB: 멀티 Region 기반으로 운영 (전체 CSP 추후 고려)

### 2. CB-Spider NLB Components
- NLB 운영을 위한 구성 요소는 다음과 같다.(그림 참고)
  - #### [NLB-Frontend] 

    #### (1) Frontend Service IP
      - 사용자(Client)의 입력 스트림을 수신할 IP
      - IP 사용자 입력 또는 자동 할당 설정 가능 
      - ※ DNS Name: 추후 고려

    #### (2) Service Listener
      - 사용자(Client)의 입력 스트림을 수신 및 백엔드 Service Group으로 전달
      - Protocol(TCP|UDP)과 Port(1-65535)로 구성
      - 하나의 NLB는 여러 개의 Service Listener 추가 가능 

  - #### [NLB-Backend]

    #### (3) Service Group
      - a

    #### (4) Health Checker
      - a

    #### (5) Scaling 
      - a

<p align="center">
<img width=800 src="https://user-images.githubusercontent.com/46367962/167663140-aea05338-08db-4386-aeb8-e7521caa3e79.png">
<br>
<b>[CB-Spider Network Load Balancer(NLB) Components]</b>
</p>



- NLB 동작 흐름은 다음과 같다.


### 3. NLB Driver Common API
- Source Tree

- Driver API Spec

