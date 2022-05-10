# Work In Progress

<br>

```
- Spider NLB Specification V0.1
  - Version 0.1: Driver 개발용
```

### 1. CB-Spider Network Load Balancer(NLB)
- VPC 내의 VM을 향한 입력 네트워크 부하 분산(Load Balancing)을 관리하가 위해서 
  - 특정 VPC에 소속되는 Network Load Balancer(NLN)를 구성할 수 있다.
- NLB는 Public 타입과 Internal 타입을 선택할 수 있다. 
  - Public Type: 외부 인터넷 클라이언트 요청에 대한 부하 분산 (default)
  - Internal Type: 내부 VM 사이 요청에 대한 부하 분산 (
- NLB는 Region 범위와 Global 범위에서 운영을 선택할 수 있다.
  - Regional NLB: 단일 Region에서 운영 (default)
  - Global NLB: 멀티 Region 기반으로 운영
- NLB 운영을 위한 구성 요소는 다음과 같다. 
  - (1) Frontend 
  - (2) Listener
  - (3) Backend Pool
  - (4) Health Checker

- NLB 동작 흐름은 다음과 같다.

### 2. NLB Components
- (1) Frontend
- (2) Listner
- (3) Backend Pool
- (4) Health Checker

### 3. NLB Driver Common API
- Source Tree

- Driver API Spec

