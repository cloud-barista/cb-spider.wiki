### 1. CB-Spider Security Group and Rules
- VM의 in/out 네트워크 트래픽 제어를 위해서 특정 VPC에 소속되는 Security Group을 정의할 수 있다.
- Security Group은 하나 이상의 규칙을 포함할 수 있으며, 허용 규칙(Allow Rule)을 정의한다.
- Security Group 생성 시 default Rule은 다음과 같고, CSP별로 관련 Rule이 보일 수도 있고 안보일 수도 있다.
  - `inbound`: 모든 트래픽 차단
  - `outbound`: 모든 트래픽 허용

- Rule은 다음과 같은 속성들로 정의할 수 있다.
  - Direction: 트래픽 방향
    - `inbound` | `outbound`
  - Protocol: 대상 프로토콜
    - `ALL`: 모든 트래픽 허용
    - `TCP` | `UDP` | `ICMP` 
  - Port Range: 대상 포트 범위
    - `FromPort: 22`, `ToPort: 22`
    - `FromPort: 1`, `ToPort: 65535`
    - `FromPort: -1`, `ToPort: -1`: 포트 설정이 무의미, 또는 모든 포트 대상
  - Source or Destination: 적용 대상, Address CIDR Block으로 표현
    - `0.0.0.0/0`, `::/0`, `1.2.3.4/32`, ...

- CSP Driver 개발 가이드
  - Security Group 생성시 대상 CSP의 default Rule 규칙 확인
    - Spider default rule과 다를 경우 Spider default rule로 설정 필요
  - `ALL`, `-1` 관련: 대상 CSP에서 Spider와 의미가 다를 경우 변환 처리 필요
    - ex) `ALL` <---> `ANY`

- Rule's Data Structure 참고
  ```go
  type SecurityRuleInfo struct {
        Direction  string
        IPProtocol string
        FromPort   string
        ToPort     string
        CIDR       string
  }
  ```

- 프로토콜별 Rule 세부 규칙 참고

	Direction | IPProtocol | FromPort | ToPort | CIDR Block (source or destination) | 비고
	-- | -- | -- | -- | -- | --
	inbound,   outbound | ALL | -1 | -1 | IPv4 ex) 0.0.0.0/0 <br>  IPv6 ex) ::/0 | * ALL: All traffic
	inbound,   outbound | TCP | 1~65535  <br>   ex) 443 | 1~65535  <br>   ex) 443 | IPv4 ex) 0.0.0.0/8 <br>  IPv6 ex) ::/8 | 
	inbound,   outbound | UDP | 1~65535   <br>  ex) 6000 | 1~65535  <br>   ex) 8000 | IPv4 ex) 0.0.0.0/32 <br> IPv6 ex) ::/32 | 
	inbound,   outbound | ICMP | -1 | -1 | IPv4 ex) 1.2.3.4/32 <br> IPv6 ex) ::/64 | * ICMP: network layer <br>  - Port 지정 불필요(`-1`로 설정) <br> - ICMP 예시: ping, echo, tracert 등

- [CSP별 Security Group Rule 참고](https://docs.google.com/spreadsheets/d/1m2xih9QedxiQ3pHY6_5F9YLoQYJRIkPe/edit?usp=sharing&ouid=108635813398159139552&rtpof=true&sd=true)

### 2. Security Group 기능 개선
- 생성한 Security Group에 Rule 추가/삭제 기능 추가
- AddRules(), RemoveRules() API 신규 추가

#### 2.2. 변경된 Driver API
```go
type SecurityReqInfo struct {
        IId IID // {NameId, SystemId}

        VpcIID        IID    // {NameId, SystemId}
        //Direction     string // To be deprecated                            <=== Deleted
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
        //Direction     string // To be deprecated                            <=== Deleted
        SecurityRules *[]SecurityRuleInfo

        KeyValueList []KeyValue
}

type SecurityHandler interface {
        CreateSecurity(securityReqInfo SecurityReqInfo) (SecurityInfo, error)
        ListSecurity() ([]*SecurityInfo, error)
        GetSecurity(securityIID IID) (SecurityInfo, error)
        DeleteSecurity(securityIID IID) (bool, error)

        AddRules(sgIID IID, securityRules *[]SecurityRuleInfo) (SecurityInfo, error)                 <==== Added
        RemoveRules(sgIID IID, securityRules *[]SecurityRuleInfo) (bool, error)                      <==== Added
}
```

- **관련 진행 현황: https://github.com/cloud-barista/cb-spider/issues/482**

#### 2.4. SG 관련 이슈 및 참고 사항
- GCP 이슈: Security Group(GCP:firewall) 정의시 2개 이상의 Rule 포함시 잠재적 오류 발생 가능
  - 하나의 Firewall에는 동일 Direction만 포함 가능, 1개의 CIDR 값만 유효
  - 관련 Issue: https://github.com/cloud-barista/cb-spider/issues/595
- AWS 이슈: CIDR 값 validation 여부 관련
  - 관련 Issue: https://github.com/cloud-barista/cb-spider/pull/381
- NCP Classic 이슈: Security Group 생성은 웹 console로만 가능, API는 List/Get만 가능

---

### 3. 주요 Test Cases

#### 3.1. Security Group 시험 분류 
- Security Group 및 Rule 기능 시험
  - SG 생성/삭제, Rule 추가/삭제 등
  - 담당: 각 Driver 개발팀
- Rule 적용 검증 시험
  - Rule이 적용된 VM의 in/out traffic 접근 여부 등
  - 담당: Server팀(시험항목/도구 제공) + 각 Driver 개발팀

#### 3.2. 세부 시험 항목 및 가이드 참고
- [Security Group 시험 항목 및 예상 결과 등](https://docs.google.com/spreadsheets/d/1ehHzhTDdUrsKZ2u1VfVnhbq6RiigStV2/edit?usp=sharing&ouid=108635813398159139552&rtpof=true&sd=true)

