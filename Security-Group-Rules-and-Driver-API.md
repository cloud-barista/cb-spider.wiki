
---

## WIP

---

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

	Direction | IPProtocol | FromPort | ToPort | CIDR (source or destination) | 비고
	-- | -- | -- | -- | -- | --
	inbound,   outbound | ALL | ALL | ALL | ex)   IPv4 CIDR Block   <br>     0.0.0.0/0, 0.0.0.0/8, 0.0.0.0/16,   0.0.0.0/24, 0.0.0.0/32   <br>  ex) IPv6 CIDR Block         ::/0, ::/8, ::/16, ::/24, ::/32 |  ALL: All traffic
	inbound,   outbound | TCP | 1~65535  <br>   ex) 22, 443 | 1~65535  <br>   ex) 1024, 6000 | ex)   IPv4 CIDR Block  <br>      0.0.0.0/0, 0.0.0.0/8, 0.0.0.0/16,   0.0.0.0/24, 0.0.0.0/32  <br>   ex) IPv6 CIDR Block         ::/0, ::/8, ::/16, ::/24, ::/32 |  
	inbound,   outbound | UDP | 1~65535   <br>  ex) 22, 443 | 1~65535  <br>   ex) 1024, 6000 | ex)   IPv4 CIDR Block  <br>      0.0.0.0/0, 0.0.0.0/8, 0.0.0.0/16,   0.0.0.0/24, 0.0.0.0/32  <br>   ex) IPv6 CIDR Block         ::/0, ::/8, ::/16, ::/24, ::/32 |  
	inbound,   outbound | ICMP | -1 | -1 | ex)   IPv4 CIDR Block   <br>     0.0.0.0/0, 0.0.0.0/8, 0.0.0.0/16,   0.0.0.0/24, 0.0.0.0/32  <br>   ex) IPv6 CIDR Block         ::/0, ::/8, ::/16, ::/24, ::/32 | *   icmp: network layer => Port 지정 불필요 <br>      - icmp 예시: ping, echo, tracert   등  <br>   * icmp 세부 타입 설정 미제공

  - [CSP별 현황 및 세부 내용 참고](https://docs.google.com/spreadsheets/d/1m2xih9QedxiQ3pHY6_5F9YLoQYJRIkPe/edit?usp=sharing&ouid=108635813398159139552&rtpof=true&sd=true)

### 2. API Enhancement: add/delete rule


### 3. Test Cases


---
