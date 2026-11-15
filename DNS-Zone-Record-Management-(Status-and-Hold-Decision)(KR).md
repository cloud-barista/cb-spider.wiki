# DNS Zone/Record Management — Status and Hold Decision

> **Language**: [English](DNS-Zone-Record-Management-(Status-and-Hold-Decision)) | [한국어](#)

- **작성일**: 2026-11-15
- **상태**: 개발 홀딩 (Hold). 기존 코드는 수정하지 않고 보존. 재개 시 본 문서를 참고.
- **대안**: ALB(L7) 제공을 차년도에 검토 예정 (현재는 NLB-L4만 제공)

---

## 0. 홀딩 사유 요약

1. 도메인은 수동 등록(등록기관 또는 일부 CSP) 후에만 DNS 기능 적용이 가능하다는 건 처음부터 알고 시작했으나, **실제 시험을 준비하는 과정에서 그 외에도 사용자가 직접 개입해야 하는 구간이 다수 추가로 확인됨** (WHOIS 인증, NS 위임, 갱신 등 — 1절 참고)
2. 최종 동작 확인(E2E 테스트)을 하려면 **설정 전파가 완료되는 시점(최악 48시간)까지 대기**해야 해서, 반복 검증/CI 테스트에 부적합
3. 위 노력 대비 **실사용 빈도가 높지 않을 것으로 판단**
4. 대안으로 **ALB(L7)**를 검토하되, 현재 시점에는 복잡도가 높아 내년으로 제공 시점을 계획

---

## 1. 현재 Spider가 제공하는 DNS 기능 범위 요약

### 1.1 API 문서
- Swagger: https://cloud-barista.github.io/api/?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/master/api/swagger.yaml#/%5BDNS%20Management%5D

### 1.2 제공 범위 (포함/제외)

| 구분 | 내용 | 포함 여부 |
|---|---|---|
| **DNS Zone 관리** | CreateDNSZone / ListDNSZone / GetDNSZone / DeleteDNSZone | ✅ 포함 |
| **DNS Record 관리** | AddDNSRecord / ChangeDNSRecord / RemoveDNSRecord | ✅ 포함 |
| 대상 레코드 타입 | A, AAAA, CNAME, MX, TXT, NS, SRV, CAA | ✅ 포함(CSP별 지원 타입 편차 있음) |
| 도메인 등록(레지스트라, WHOIS) | 신규 도메인 구매/소유권 등록 | ❌ 범위 밖 (사용자가 외부 레지스트라에서 직접 처리) |
| 레지스트라 → CSP 네임서버 위임(NS 설정) | Zone 생성 후 반환된 네임서버를 레지스트라에 등록 | ❌ 범위 밖 (수동) |
| Private/VPC DNS | VPC 내부 전용 DNS | ❌ 범위 밖 |
| Weighted/Latency/Geo 라우팅 정책 | 가중치/지연시간/지역 기반 트래픽 분산 | ❌ 범위 밖 |
| 헬스체크 + Failover | 엔드포인트 상태 기반 자동 장애조치 | ❌ 범위 밖 |
| DNSSEC | 권한 DNS 서명 | ❌ 범위 밖 |

> 설계 원칙: "이미 등록된 도메인을 VM 등 서버 IP에 매핑"하는 **최소 공통분모(Public 권한 DNS Zone/Record CRUD)** 만 전 CSP 공통 API로 추상화. 그 외 CSP별 편차가 큰 고급 기능은 범위에서 제외.

### 1.3 구현 계층

| 계층 | 내용 |
|---|---|
| 공통 인터페이스 | `cloud-control-manager/cloud-driver/interfaces/resources/DNSHandler.go` |
| Capability/Connection | `DriverCapabilityInfo.DNSHandler`, `CloudConnection.CreateDNSHandler()` |
| CSP 드라이버 (9개 구현) | AWS(Route 53, 참조 구현) / Azure(armdns) / GCP(Cloud DNS) / Alibaba(alidns) / Tencent(DNSPod) / IBM(CIS zonesv1·dnsrecordsv1) / OpenStack(Designate) / NHN Cloud(Designate 기반 DNS Plus) / NCP(Global DNS, 자체 서명 REST) |
| 미지원(스텁) | KT Cloud, KT Classic, Mock, Oracle — "not supported" 에러 반환 |
| 공통 런타임 | `api-runtime/common-runtime/DNS-ZoneManager.go` (IID/NameId↔SystemId 매핑, metadb 영속화) |
| REST API | `api-runtime/rest-runtime/DNS-ZoneRest.go` (`/dnszone`, `/dnszone/{Name}/record/...`) |
| Admin-web UI | `api-runtime/rest-runtime/admin-web/html/dns-zone.html` + `AdminWeb-DNS-Zone.go` (Zone/Record 생성·조회·수정·삭제, 좌측 메뉴 "DNS (WIP)") |

### 1.4 알려진 제한사항 (코드 레벨)

| 항목 | 내용 |
|---|---|
| PERMISSION_BASED_CONTROL_MODE 미지원 | VPC/Subnet 매니저와 달리 cross-connection IID 조회(`getAuthIIDInfoList`) 미구현 |
| IBM CIS Instance CRN 입력 경로 미완성 | `CredentialInfo.CISInstanceCRN` 필드는 추가했으나, 커넥션 설정 API에서 이 값을 입력받는 플로우는 미구현 — 현재 IBM 드라이버는 컴파일은 되지만 실사용 시 CRN 없음 에러 반환 |
| 범용 리소스 관리 함수 미연동 | `UnregisterResource`/`ListAllResource`/`Destroy` 등 멀티 리소스 일괄 조회/삭제 유틸에 DNS 케이스 미등록 (개별 DNS API는 정상 동작) |
| 실계정 E2E 미검증 | `go build`/`go vet`/프로덕션 빌드 태그까지는 전부 통과했으나, 실제 클라우드 자격증명으로 Zone/Record 생성·조회·삭제까지 확인한 적은 없음 |
| 멀티밸류 레코드 처리 방식 상이 | Alibaba/Tencent/IBM은 레코드당 단일 값만 지원해 값이 여러 개면 내부적으로 레코드를 여러 개 생성 후 콤마로 묶은 ID로 관리(AWS/GCP/OpenStack/NHN은 네이티브 멀티밸류 지원) |

---

## 2. CSP별 DNS 제공 기능 현황

### 2.1 레지스트라(도메인 등록) 및 DNS 기능 제공 현황

| 클라우드 | 대표 서비스명 | 도메인 등록(레지스트라) | Public 권한 DNS | Private/VPC DNS | Weighted 라우팅 | Latency 라우팅 | Geo 라우팅 | 헬스체크+Failover | DNSSEC | API/IaC |
|---|---|---|---|---|---|---|---|---|---|---|
| AWS | Route 53 (+ Domains) | O | O | O | O | O | O | O | O | O |
| Azure | Azure DNS + Private DNS + Traffic Manager + App Service Domains | O | O | O | O | O(Performance) | O(Geographic) | O | O | O |
| GCP | Cloud DNS + Cloud Domains | O | O | O | O | **X(확정)** | O | O | O | O |
| Alibaba Cloud | Alibaba Cloud DNS + PrivateZone + GTM + Domains | O | O | O | O | O△(GTM Ultimate 등급 전용) | O | O | O△(유료+특정 TLD 한정) | O |
| Tencent Cloud | DNSPod + Private DNS + Domains | O | O | O | O | △(ISP/지역 기반, RTT측정 근거 미확인) | O | O△(일부 유료) | O△(유료 플랜) | O |
| IBM Cloud | CIS + DNS Services | **X(2023.06.30 서비스 종료)** | O(CIS) | O(DNS Services) | O(CIS) | O(CIS `dynamic_latency`) | O(CIS) | O | O△(CIS만 서명) | O |
| OpenStack | Designate (DNSaaS) | X | O | **X△(다운그레이드: 진짜 프라이빗 존 아님)** | X | X | X | X | X△(미완성) | O |
| NHN Cloud | DNS Plus(+별도 Private DNS) | X | O | O(별도 상품) | △(독립 정책 아님) | X | O(GEOLOCATION) | O(FAILOVER) | X | O |
| NCP | Global DNS + GTM | X | O | X(상품 없음) | O(GTM) | X | O(GTM) | O(GTM) | O | O(API)/X(Terraform) |
| KT Cloud (VPC) | Private DNS/GSLB | X* | △(전용 Public DNS 상품 미확인) | O | O(GSLB WRR) | △ | △ | O(GSLB) | △ | O(API)/X(Terraform) |

범례: O=확인됨, X=명시적 미지원/부재, △=근거 불충분·조건부, *KT Cloud는 명시적 부정 문구는 미확인이나 정황상 X로 판정

### 2.2 Spider가 현재 실제로 제공하는 기능 (9개 CSP 드라이버 구현 상세)

| CSP | 사용 API/SDK | Zone ID 방식 | Record ID 방식 | Delete 시 레코드 정리 |
|---|---|---|---|---|
| AWS | Route 53 (aws-sdk-go) | Hosted Zone ID | 합성 `Name:Type` | apex NS/SOA 제외 전체 선삭제 후 Zone 삭제(Route53 필수 요구사항) |
| Azure | armdns (Zones/RecordSets) | ARM Resource ID | 합성 `Name:Type` | 자동 cascade 확인, 별도 정리 생략 |
| GCP | Cloud DNS v1 (Change API) | 관리존 Name | 합성 `Name:Type` | 레코드 삭제 Change 제출 후 Zone Delete |
| Alibaba Cloud | alidns | DomainId | 실제 RecordId(멀티밸류는 콤마로 그룹핑) | 전체 레코드 선삭제 후 Domain 삭제 |
| Tencent Cloud | DNSPod v20210323 | DomainId | 실제 RecordId(멀티밸류는 콤마로 그룹핑) | 전체 레코드 선삭제 후 Domain 삭제 |
| IBM Cloud | CIS zonesv1/dnsrecordsv1 | Zone ID | 실제 Record ID(멀티밸류는 콤마로 그룹핑) | cascade 가정(미검증, CRN 미입력으로 실동작 미확인) |
| OpenStack | Designate (gophercloud v2) | Zone UUID | 실제 RecordSet UUID | 비동기 cascade 확인, 별도 정리 생략 |
| NHN Cloud | Designate 기반 DNS Plus | Zone ID | 실제 RecordSet ID | cascade 확인, 별도 정리 생략 |
| NCP | Global DNS REST(자체 서명, SDK 없음) | DomainId | 레코드ID 그룹핑 | 선삭제 필수(공식 문서로 확인됨) + Apply(발행) 단계 포함 |

**공통 설계 원칙**: Zone은 CSP가 할당하는 불투명 ID를 그대로 사용(VPC/Subnet과 동일한 "SP-UUID:CSP-ID" 패턴), Record는 CSP가 실제 고유 ID를 주면 그걸 그대로 쓰고(Alibaba/Tencent/IBM/OpenStack/NHN/NCP), 없으면(AWS/GCP) `Name:Type` 합성 키를 사용.

---

## 3. 조사·분석 내용 분류별 정리

### 3.1 개념 정리 — 도메인 등록 vs DNS 호스팅

| 질문 | 결론 |
|---|---|
| 도메인 등록(레지스트라)과 DNS Zone 생성은 같은가? | **다름.** 등록=WHOIS 소유권 구매, DNS Zone=그 도메인에 응답할 네임서버를 만드는 것. Zone은 도메인을 소유하지 않아도 생성 자체는 가능(단, NS 위임 전까지는 무의미) |
| 레지스트라가 제공하는 API로 신규 도메인 등록(RegisterDomain)이 가능한가? | API 자체는 AWS/GCP/Azure/Alibaba/Tencent 5곳이 지원하나, ICANN WHOIS 이메일 인증·실명 인증(특정 ccTLD)·결제수단 사전등록 등으로 **완전 자동화는 불가** |
| Public 권한 DNS만 독립적으로 제공 가능한가(Private DNS/라우팅/Failover/DNSSEC 없이)? | **가능.** 8개 기능 중 유일하게 단독으로 완결되는 기능이며, 나머지는 전부 그 위에 선택적으로 얹히는 부가 기능 |
| AWS DNS로 Azure VM을 가리킬 수 있는가? | **가능.** DNS 레코드는 "이름→IP" 매핑일 뿐이라 어느 클라우드의 IP인지는 DNS 프로토콜 입장에서 무관. 실제로 멀티클라우드 운영에서 흔한 패턴 |

### 3.2 설계 — IID/리소스 관리 방식

| 질문 | 결론 |
|---|---|
| Public DNS 기능만 제공해도 cb-spider의 IID(NameId/SystemId) 관리가 필요한가? | **필요.** 기준은 "기능 범위"가 아니라 "사용자가 생성·소유하는 상태(stateful) 자원인가"이며, DNS Zone/Record는 VPC/SG와 동일하게 stateful이라 IID 관리 대상 |

### 3.3 CSP 플랫폼 조사 — 도메인 등록 서비스

| 항목 | 결론 |
|---|---|
| IBM Cloud 도메인 등록 | 2023.06.30부로 서비스 종료(Tucows 파트너십 종료, 기존 도메인 Hover로 강제 이관) — 최초 조사 시 오판했다가 재검증으로 정정 |
| NHN Cloud / NCP 도메인 등록 | 공식 문서에 "신규 도메인 구매 불가, 외부 등록기관에서 먼저 등록" 명시적 문구로 확정 X |
| KT Cloud 도메인 등록 | 명시적 부정 문구는 못 찾았으나, 전체 공식 자료 어디에도 등록 관련 기능 언급이 없어 정황상 X로 유지 |

### 3.4 CSP 플랫폼 조사 — DNS 라우팅/고급 기능

| 항목 | 결론 |
|---|---|
| GCP Cloud DNS에 Latency 라우팅이 있는가? | 공식 문서 기준 Weighted/Geolocation/Failover 3종만 존재, Latency 정책 없음(확정 X) |
| NHN Cloud가 원표보다 실제로 더 많은 기능을 가짐 | 별도 Private DNS 상품 존재 확인, GEOLOCATION·FAILOVER 정책 문서로 확인 — 최초 조사보다 상향 정정 |
| NCP "Private DNS" 표기 오류 | NCP에는 별도 Private DNS 상품이 없음(NHN Cloud 상품명과 혼동이었음) — 정정 |
| OpenStack Designate의 "Private/VPC DNS" | Neutron 연동은 레코드 자동 등록 기능일 뿐, 접근 범위를 제한하는 진짜 프라이빗 존 개념이 아님 — 다운그레이드 정정 |

### 3.5 운영 애로사항 — 전파 지연 및 사용자 개입 구간

| 단계 | 주체 | cb-spider 관여 | 예상 소요 시간 |
|---|---|---|---|
| 1. 도메인 구매 | 가비아 등 | ❌ (사용자가 직접) | 수 분~수 시간(결제·본인확인). **과금 체계가 1년 단위(또는 2·5년 다년) 선결제 등록/갱신 방식** — Zone/레코드처럼 즉시 생성·종량 과금이 아니라, 매년 수동 갱신하지 않으면 도메인 자체가 해제되는 구조 |
| 2. WHOIS 이메일 인증 | 가비아/ICANN | ❌ (사용자가 직접 메일 클릭) | 구매 직후 수 분이면 충분하나, **15일 내 미인증 시 도메인 자동 정지** — API로 대리 처리 불가 |
| 3. Zone 생성 | cb-spider → AWS | ✅ `POST /spider/dnszone` | 수 초(API 동기 응답) |
| 4. 레코드 추가 | cb-spider → AWS | ✅ `POST /spider/dnszone/{Zone}/record` | 수 초(API 동기 응답) |
| 5. NS 위임 | 가비아 콘솔 | ❌ (3단계 결과를 사용자가 직접 복사 입력) | 입력은 수 분 / **전파는 보통 1~2시간, 최대 48시간** |
| 6. 실제 접속 | 전 세계 DNS+라우팅 | ❌ (자동 처리) | 전파 완료 후 요청당 수십~수백 ms, 이후 TTL(300초) 동안 캐시 |
| 7. 레코드 값 변경(운영 중) | cb-spider → AWS | ✅ `ChangeDNSRecord` | API는 수 초지만, **전 세계 캐시된 옛 값은 TTL 동안 유지 — 변경할 때마다 매번 반복**되는 구조적 제약 |

추가로 발견된 숨은 리스크(표에 포함되지 않았으나 운영 체크리스트에 남겨둘 것):
- **Zone 삭제 후 Dangling DNS(서브도메인 탈취) 리스크**: Zone만 지우고 레지스트라 NS 위임을 해제하지 않으면, 공격자가 동일 도메인명으로 자신의 CSP 계정에 Zone을 재생성해 트래픽을 가로챌 수 있음(실제 공격 유형)
- **TLS 인증서 DNS 검증 연계 지연**: ACM/Let's Encrypt DNS-01 챌린지도 레코드 전파를 기다려야 해 체감 대기시간 추가

### 3.6 대안 검토 — ALB(L7) 사전 조사

| 항목 | 결론 |
|---|---|
| 현재 제공 중인 NLB를 제공하는 11개 CSP가 전부 ALB도 네이티브로 제공하는가? | **10곳은 L4·L7 둘 다 네이티브 제공**(KT Classic만 L7 콘텐츠 기반 라우팅 지원 여부 불확실). 다만 제공 방식이 2가지로 나뉨 |
| 제공 방식 그룹 1 (별도 상품) | AWS(NLB/ALB), Azure(Load Balancer/App Gateway), GCP(Network/HTTP(S) LB), Alibaba(SLB·CLB/ALB), IBM(Network·Application LB for VPC), NCP(Type=NETWORK/APPLICATION) — **6곳** |
| 제공 방식 그룹 2 (리스너 프로토콜로 통합 제공) | Tencent(CLB 하나로 TCP/UDP=L4, HTTP/HTTPS+전달규칙=L7), KT Cloud(VPC)/NHN Cloud/OpenStack(Octavia 기반, L7Policy+L7Rule로 L7 구현) — **4곳** |
| cb-spider 현재 NLBHandler로 L7까지 커버 가능한가? | **불가.** `NLBInfo`가 Listener 1개:VMGroup 1개 **고정 구조**라, HTTP 프로토콜 설정은 가능해도 경로/호스트 기반 멀티 백엔드 라우팅(Rule) 표현이 원천적으로 불가능 |
| ALB 추가 시 Rule(라우팅 규칙)도 CSP마다 다른가? | **다름.** AWS/Alibaba는 평면적 조건 목록+우선순위, Azure는 Path/Host 라우팅이 서로 다른 메커니즘으로 분리, GCP는 호스트→경로 2단 중첩 구조, Tencent는 Domain+Path 단순 조합만, Octavia는 Policy+Rule 2리소스 분리 — **DNS 라우팅 정책 때와 동일한 이종(異種) 구조 문제** 재발 |
| 공통분모로 삼을 만한 최소 Rule 스펙 | `{Priority, Host(선택), Path(선택, 와일드카드 수준), 단일 TargetGroup forward}` 정도까지는 거의 전 CSP 공통 지원. 가중치 분산·헤더/쿼리 조건·정규식·Redirect 액션 등은 CSP 편차가 커서 범위 밖 후보 |

### 3.7 보안 검토 결과 (security-review 스킬 수행)

| 항목 | 결과 |
|---|---|
| 검토 범위 | DNS 기능 전체(공통 인터페이스, common-runtime, REST API, Admin-web UI, 9개 CSP 드라이버) |
| HIGH/MEDIUM 발견 | **없음** |
| 점검 항목 | Admin-web 신규 템플릿(`dns-zone.html`) XSS 가능성 → html/template 자동 이스케이핑으로 안전 확인 / NCP 자체 HMAC 서명 로직 → 시크릿 키 노출 없음 확인 / DB 쿼리 파라미터 바인딩 → 기존 VPC/Subnet과 동일 방식으로 안전 확인 / `CredentialInfo.CISInstanceCRN` 로깅 여부 → 로그에 노출되지 않음 확인 |

---

## 4. 재개 시 우선 검토 권고 사항

1. **실계정 E2E 테스트**부터 선행 — 현재는 컴파일/정적 분석만 검증된 상태
2. **IBM CIS CRN 입력 경로** 완성(커넥션 설정 API 확장)
3. **운영 가이드/체크리스트 문서화** — 특히 WHOIS 인증 기한(15일), 도메인 갱신 주기, Zone 삭제 시 NS 위임 해제 안내를 사용자 문서에 명시
4. ALB(L7) 착수 시, 본 문서 3.6절의 CSP 그룹 분류와 최소 Rule 스펙안을 출발점으로 재검토
5. PERMISSION_BASED_CONTROL_MODE 지원 여부는 실사용 피드백을 본 뒤 우선순위 결정
