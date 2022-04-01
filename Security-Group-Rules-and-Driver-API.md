
---

## WIP

---
default rule 설정
inbound rule:  TCP 22 22 0.0.0.0/0
outbound rule: ALL -1 -1 0.0.0.0/0

### 1. CB-Spider Security Group Rules
- Data Structure
  ```go
  type SecurityRuleInfo struct {
        Direction  string
        IPProtocol string
        FromPort   string
        ToPort     string
        CIDR       string
  }
  ```

- Rules Spec (CSP common spec)

	Direction | IPProtocol | FromPort | ToPort | CIDR Block (source or destination) | 비고
	-- | -- | -- | -- | -- | --
	inbound,   outbound | ALL | -1 | -1 | IPv4 ex) 0.0.0.0/0 <br>  IPv6 ex) ::/0 | * ALL: All traffic <br> * -1: 보안 측면에서 명시적인 입력을 요함
	inbound,   outbound | TCP | 1~65535  <br>   ex) 443 | 1~65535  <br>   ex) 443 | IPv4 ex) 0.0.0.0/8 <br>  IPv6 ex) ::/8 | 
	inbound,   outbound | UDP | 1~65535   <br>  ex) 6000 | 1~65535  <br>   ex) 8000 | IPv4 ex) 0.0.0.0/32 <br> IPv6 ex) ::/32 | 
	inbound,   outbound | ICMP | -1 | -1 | IPv4 ex) 1.2.3.4/32 <br> IPv6 ex) ::/64 | * ICMP: network layer <br>  - Port 지정 불필요 <br> * ICMP 세부 타입 설정 미제공 <br>  - ICMP 예시: ping, echo, tracert 등 <br> * -1: 보안 측면에서 명시적인 입력을 요함

  - [CSP별 현황 및 세부 내용 참고](https://docs.google.com/spreadsheets/d/1m2xih9QedxiQ3pHY6_5F9YLoQYJRIkPe/edit?usp=sharing&ouid=108635813398159139552&rtpof=true&sd=true)

### 2. API Enhancement: add/remove rule
#### 2.1. AS-IS
```go
type SecurityReqInfo struct {
        IId IID // {NameId, SystemId}

        VpcIID        IID    // {NameId, SystemId}
        Direction     string // To be deprecated
        SecurityRules *[]SecurityRuleInfo
}

// @definitionAlias cres.SecurityRuleInfo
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
```
type SecurityReqInfo struct {
        IId IID // {NameId, SystemId}

        VpcIID        IID    // {NameId, SystemId}
        //Direction     string // To be deprecated                                              <=== Deleted
        SecurityRules *[]SecurityRuleInfo
}

// @definitionAlias cres.SecurityRuleInfo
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

        AddRules(sgIID IID, securityRulesInfos *[]SecurityRulesInfo) (VPCInfo, error)                 <==== Added
        RemoveRules(sgIID IID, []...IID IID) (bool, error)                                            <==== Added
}
```

### 3. Test Cases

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
