
---

## WIP

---

### 1. CB-Spider Security Group and Rules
- 특정 VPC를 대상으로 Security Group을 정의할 수 있다.
- 하나의 Security Group은 하나 이상의 허용 Rule을 포함할 수 있다.
- Rule은 다음과 같은 속성들로 정의할 수 있다.
  - Direction: 트래픽 방향
    - `inbound` | `outbound`
  - Protocol: 대상 프로토콜
    - `ALL`: 모든 트래픽 허용
    - `TCP` | `UDP` | `ICMP` 
  - Port Range: 대상 포트 범위
    - `FromPort: 1`, `ToPort: 65535`, ...
    - `-1`: 포트 설정이 무의미함 또는 모든 포트 대상
  - Source or Destination: 적용 대상, Address CIDR Block으로 표현
    - `0.0.0.0/0`, `::/0`, `1.2.3.4/32`, ...

- Security Group의 기본 Rule은 다음과 같다.
  - `inbound`: 모든 트래픽 차단
  - `outbound`: 모든 트래픽 허용

- CSP Driver 개발 가이드
  - Cloud Driver: Security Group 생성시 기본 Rule 확인 및 필요시 설정 필요
  - `ALL`, `-1`: 대상 CSP에서 의미가 다를 경우 변환 필요, ex) `ALL` <-> `-1`

- Rule's Data Structure
  ```go
  type SecurityRuleInfo struct {
        Direction  string
        IPProtocol string
        FromPort   string
        ToPort     string
        CIDR       string
  }
  ```

- 프로토콜별 Rule 정의 참고

	Direction | IPProtocol | FromPort | ToPort | CIDR Block (source or destination) | 비고
	-- | -- | -- | -- | -- | --
	inbound,   outbound | ALL | -1 | -1 | IPv4 ex) 0.0.0.0/0 <br>  IPv6 ex) ::/0 | * ALL: All traffic <br> * -1: 보안 측면에서 명시적 입력
	inbound,   outbound | TCP | 1~65535  <br>   ex) 443 | 1~65535  <br>   ex) 443 | IPv4 ex) 0.0.0.0/8 <br>  IPv6 ex) ::/8 | 
	inbound,   outbound | UDP | 1~65535   <br>  ex) 6000 | 1~65535  <br>   ex) 8000 | IPv4 ex) 0.0.0.0/32 <br> IPv6 ex) ::/32 | 
	inbound,   outbound | ICMP | -1 | -1 | IPv4 ex) 1.2.3.4/32 <br> IPv6 ex) ::/64 | * ICMP: network layer <br>  - Port 지정 불필요 <br> * ICMP 세부 타입 설정 미제공 <br>  - ICMP 예시: ping, echo, tracert 등 <br> * -1: 보안 측면에서 명시적 입력

- [CSP별 Security Group Rule 참고](https://docs.google.com/spreadsheets/d/1m2xih9QedxiQ3pHY6_5F9YLoQYJRIkPe/edit?usp=sharing&ouid=108635813398159139552&rtpof=true&sd=true)


- Note
  - GCP
  - KTCloud

### 2. Security Group 기능 개선
- 생성한 Security Group에 Rule 추가/삭제 기능 추가
- AddRules(), RemoveRules() API 추가

#### 2.1. AS-IS
```go
type SecurityReqInfo struct {
        IId IID // {NameId, SystemId}

        VpcIID        IID    // {NameId, SystemId}
        Direction     string // To be deprecated
        SecurityRules *[]SecurityRuleInfo
}

type SecurityRuleInfo struct {
        Direction  string
        IPProtocol string
        FromPort   string
        ToPort     string
        CIDR       string
}

type SecurityInfo struct {
        IId IID // {NameId, SystemId}

        VpcIID        IID    // {NameId, SystemId}
        Direction     string // To be deprecated
        SecurityRules *[]SecurityRuleInfo

        KeyValueList []KeyValue
}

type SecurityHandler interface {
        CreateSecurity(securityReqInfo SecurityReqInfo) (SecurityInfo, error)
        ListSecurity() ([]*SecurityInfo, error)
        GetSecurity(securityIID IID) (SecurityInfo, error)
        DeleteSecurity(securityIID IID) (bool, error)
}
```

#### 2.2. TO-BE
```go
type SecurityReqInfo struct {
        IId IID // {NameId, SystemId}

        VpcIID        IID    // {NameId, SystemId}
        //Direction     string // To be deprecated                                              <=== Deleted
        SecurityRules *[]SecurityRuleInfo
}

type SecurityRuleInfo struct {
        Direction  string
        IPProtocol string
        FromPort   string
        ToPort     string
        CIDR       string
}

type SecurityInfo struct {
        IId IID // {NameId, SystemId}

        VpcIID        IID    // {NameId, SystemId}
        //Direction     string // To be deprecated                                              <=== Deleted
        SecurityRules *[]SecurityRuleInfo

        KeyValueList []KeyValue
}

type SecurityHandler interface {
        CreateSecurity(securityReqInfo SecurityReqInfo) (SecurityInfo, error)
        ListSecurity() ([]*SecurityInfo, error)
        GetSecurity(securityIID IID) (SecurityInfo, error)
        DeleteSecurity(securityIID IID) (bool, error)

        AddRules(sgIID IID, securityRules *[]SecurityRulesInfo) (SecurityInfo, error)                 <==== Added
        RemoveRules(sgIID IID, securityRules *[]SecurityRulesInfo) (bool, error)                      <==== Added
}
```

#### 2.3. 주의 사항
- `SecurityReqInfo.Direction`과 `SecurityInfo.Direction` 삭제 예정
  - AdminWeb, Test, Driver/Test, Tumblebug/Test 등 반영 작업 전파 필요
- CSP와 Spider의 'ALL', '-1' 의미가 다를 경우 Spider 의미로 변환하여 입출력 필요

- AddRules()/RemoveRules() Driver 구현시 고려 사항
  - Spider Rules는 ID가 존재 하지 않음
  - 대부분의 CSP Rule은 ID로 관리 되고 있음
  - (1) Driver 내부에서 Rule's ID 생성 및 처리 필요                     <=========== (1)
    - Rule ID's Max Length 초과하지 않도록 고려 필요
  - (2) AddRules() 시 Rule 중복 체크                                   <=========== (2)
    - CSP 포맷 또는 구조체로 변환 후 CSP에 던진 후 반환 결과로 확인
  - (3) RemoveRules()시 대상 Rule 찾기                                 <=========== (3)
    - CSP 포맷 또는 구조체로 변환 후 SecurityRuleInfo의 모든 속성 값을 비교

#### 2.4. SG 관련 이슈 및 참고 사항
- GCP: SG(firewall) 정의시 2개 이상의 Rule 포함시 잠재적 오류 발생 가능
  - https://github.com/cloud-barista/cb-spider/issues/595
- AWS: CIDR 값 검증 관련 이슈 
  - https://github.com/cloud-barista/cb-spider/pull/381

### 3. 주요 Test Cases

#### 3.1. Inbound Test Cases
- 시험용 Security Group으로 생성된 대상 VM을 향한 Test

- **CASE-1: default inbound test**
  - Test Command
    ```
    nc -w 2 -zv {$VM_IP} 22
    ```
    - Expected Results
    ```
    Connection to {$VM_IP} port [tcp/http] succeeded!
    ```
- WIP

#### 3.2. Outbound Test Cases

- 이후 생성된 대상 VM에 로그인 후 Test

- **CASE-1: default outbound test**
  - Test Command
    ```
    nc -w 2 -zv 142.250.190.99 80
    ```
    - Expected Results
    ```
    Connection to 142.250.190.99 80 port [tcp/http] succeeded!
    ```

- **CASE-2: remove default outbound test**
  - 설정: remove default rule (outbound TCP 80 80 0.0.0.0/0)
  - Test Command
    ```
    nc -w 2 -zv 142.250.190.99 80
    ```
    - Expected Results
    ```
    nc: connect to 142.250.190.99 port 80 (tcp) timed out: Operation now in progress
    ```

- **CASE-3: add outbound 80 port test**
  - 설정: add rule (outbound TCP 80 80 0.0.0.0/0)
  - Test Command
    ```
    nc -w 2 -zv 142.250.190.99 80
    ```
    - Expected Results
    ```
    Connection to 142.250.190.99 80 port [tcp/http] succeeded!
    ```

---
