# DNS Zone/Record Management — Status and Hold Decision

> **Language**: [English](#) | [한국어](DNS-Zone-Record-Management-(Status-and-Hold-Decision)(KR))

- **Date**: 2026-11-15
- **Status**: Development on hold. Existing code is preserved as-is (not modified). Refer to this document when resuming.
- **Alternative**: Providing ALB(L7) is planned for review next year (currently only NLB-L4 is provided).

---

## 0. Summary of Hold Reasons

1. It was known from the start that DNS features can only be applied after a domain is manually registered (via a registrar or a CSP that offers one), but **while preparing for actual testing, a number of additional steps requiring direct user intervention were identified** (WHOIS verification, NS delegation, renewal, etc. — see Section 1)
2. Final E2E verification requires **waiting until configuration propagation completes (worst case: 48 hours)**, which is unsuitable for repeated verification/CI testing
3. Given the effort involved, **actual usage frequency is judged to be low**
4. **ALB(L7)** is being considered as an alternative, but given its complexity at this time, its delivery is planned for next year

---

## 1. Summary of DNS Feature Scope Currently Provided by Spider

### 1.1 API Documentation
- Swagger: https://cloud-barista.github.io/api/?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/master/api/swagger.yaml#/%5BDNS%20Management%5D

### 1.2 Scope Provided (Included/Excluded)

| Category | Description | Included? |
|---|---|---|
| **DNS Zone management** | CreateDNSZone / ListDNSZone / GetDNSZone / DeleteDNSZone | ✅ Included |
| **DNS Record management** | AddDNSRecord / ChangeDNSRecord / RemoveDNSRecord | ✅ Included |
| Supported record types | A, AAAA, CNAME, MX, TXT, NS, SRV, CAA | ✅ Included (support varies by CSP) |
| Domain registration (registrar, WHOIS) | Purchasing/registering ownership of a new domain | ❌ Out of scope (user handles this directly via an external registrar) |
| Registrar → CSP name server delegation (NS setup) | Registering the name servers returned after Zone creation with the registrar | ❌ Out of scope (manual) |
| Private/VPC DNS | DNS private to a VPC | ❌ Out of scope |
| Weighted/Latency/Geo routing policies | Traffic distribution based on weight/latency/region | ❌ Out of scope |
| Health check + Failover | Automatic failover based on endpoint health | ❌ Out of scope |
| DNSSEC | Signing of the authoritative DNS zone | ❌ Out of scope |

> Design principle: only the **minimal common denominator (Public Authoritative DNS Zone/Record CRUD)** needed to "map an already-registered domain to a server IP such as a VM" is abstracted as a common API across all CSPs. Advanced features with large CSP-to-CSP variance are excluded from scope.

### 1.3 Implementation Layers

| Layer | Description |
|---|---|
| Common interface | `cloud-control-manager/cloud-driver/interfaces/resources/DNSHandler.go` |
| Capability/Connection | `DriverCapabilityInfo.DNSHandler`, `CloudConnection.CreateDNSHandler()` |
| CSP drivers (9 implemented) | AWS (Route 53, reference implementation) / Azure (armdns) / GCP (Cloud DNS) / Alibaba (alidns) / Tencent (DNSPod) / IBM (CIS zonesv1·dnsrecordsv1) / OpenStack (Designate) / NHN Cloud (Designate-based DNS Plus) / NCP (Global DNS, custom-signed REST) |
| Unsupported (stub) | KT Cloud, KT Classic, Mock, Oracle — return a "not supported" error |
| Common runtime | `api-runtime/common-runtime/DNS-ZoneManager.go` (IID/NameId↔SystemId mapping, metadb persistence) |
| REST API | `api-runtime/rest-runtime/DNS-ZoneRest.go` (`/dnszone`, `/dnszone/{Name}/record/...`) |
| Admin-web UI | `api-runtime/rest-runtime/admin-web/html/dns-zone.html` + `AdminWeb-DNS-Zone.go` (Zone/Record create·view·edit·delete, left-menu "DNS (WIP)") |

### 1.4 Known Limitations (Code-Level)

| Item | Description |
|---|---|
| PERMISSION_BASED_CONTROL_MODE not supported | Unlike the VPC/Subnet manager, cross-connection IID lookup (`getAuthIIDInfoList`) is not implemented |
| IBM CIS Instance CRN input path incomplete | The `CredentialInfo.CISInstanceCRN` field was added, but the flow for the connection-setup API to accept this value is not implemented — the IBM driver currently compiles, but returns a "no CRN" error at actual runtime |
| Not wired into generic resource-management functions | DNS cases are not registered in multi-resource bulk list/delete utilities such as `UnregisterResource`/`ListAllResource`/`Destroy` (individual DNS APIs work normally) |
| No real-account E2E verification | `go build`/`go vet`/the production build tag all pass, but Zone/Record creation, lookup, and deletion have never been verified with real cloud credentials |
| Multi-value record handling differs | Alibaba/Tencent/IBM only support a single value per record, so when a record has multiple values, multiple records are created internally and managed under a comma-joined ID (AWS/GCP/OpenStack/NHN natively support multi-value records) |

---

## 2. CSP-by-CSP DNS Feature Status

### 2.1 Registrar (Domain Registration) and DNS Feature Availability

| Cloud | Representative Service Name | Domain Registration (Registrar) | Public Authoritative DNS | Private/VPC DNS | Weighted Routing | Latency Routing | Geo Routing | Health Check + Failover | DNSSEC | API/IaC |
|---|---|---|---|---|---|---|---|---|---|---|
| AWS | Route 53 (+ Domains) | O | O | O | O | O | O | O | O | O |
| Azure | Azure DNS + Private DNS + Traffic Manager + App Service Domains | O | O | O | O | O(Performance) | O(Geographic) | O | O | O |
| GCP | Cloud DNS + Cloud Domains | O | O | O | O | **X (confirmed)** | O | O | O | O |
| Alibaba Cloud | Alibaba Cloud DNS + PrivateZone + GTM + Domains | O | O | O | O | O△ (GTM Ultimate tier only) | O | O | O△ (paid + specific TLDs only) | O |
| Tencent Cloud | DNSPod + Private DNS + Domains | O | O | O | O | △ (ISP/region-based, no confirmed RTT measurement) | O | O△ (some paid) | O△ (paid plans) | O |
| IBM Cloud | CIS + DNS Services | **X (service discontinued 2023-06-30)** | O (CIS) | O (DNS Services) | O (CIS) | O (CIS `dynamic_latency`) | O (CIS) | O | O△ (CIS signing only) | O |
| OpenStack | Designate (DNSaaS) | X | O | **X△ (downgraded: not a true private zone)** | X | X | X | X | X△ (incomplete) | O |
| NHN Cloud | DNS Plus (+ separate Private DNS) | X | O | O (separate product) | △ (not an independent policy) | X | O (GEOLOCATION) | O (FAILOVER) | X | O |
| NCP | Global DNS + GTM | X | O | X (no product) | O (GTM) | X | O (GTM) | O (GTM) | O | O (API) / X (Terraform) |
| KT Cloud (VPC) | Private DNS/GSLB | X* | △ (no confirmed dedicated Public DNS product) | O | O (GSLB WRR) | △ | △ | O (GSLB) | △ | O (API) / X (Terraform) |

Legend: O = confirmed, X = explicitly unsupported/absent, △ = insufficient evidence/conditional. *For KT Cloud, no explicit negative statement was found, but it is judged X based on circumstantial evidence.

### 2.2 What Spider Actually Provides Today (Implementation Detail for 9 CSP Drivers)

| CSP | API/SDK Used | Zone ID Scheme | Record ID Scheme | Record Cleanup on Delete |
|---|---|---|---|---|
| AWS | Route 53 (aws-sdk-go) | Hosted Zone ID | Synthetic `Name:Type` | Delete all records except the apex NS/SOA first, then delete the Zone (a Route53 requirement) |
| Azure | armdns (Zones/RecordSets) | ARM Resource ID | Synthetic `Name:Type` | Confirmed automatic cascade; no separate cleanup |
| GCP | Cloud DNS v1 (Change API) | Managed zone name | Synthetic `Name:Type` | Submit a record-deletion Change, then delete the Zone |
| Alibaba Cloud | alidns | DomainId | Real RecordId (multi-value grouped via comma) | Delete all records first, then delete the Domain |
| Tencent Cloud | DNSPod v20210323 | DomainId | Real RecordId (multi-value grouped via comma) | Delete all records first, then delete the Domain |
| IBM Cloud | CIS zonesv1/dnsrecordsv1 | Zone ID | Real Record ID (multi-value grouped via comma) | Cascade assumed (unverified — actual behavior unconfirmed due to missing CRN input) |
| OpenStack | Designate (gophercloud v2) | Zone UUID | Real RecordSet UUID | Confirmed asynchronous cascade; no separate cleanup |
| NHN Cloud | Designate-based DNS Plus | Zone ID | Real RecordSet ID | Confirmed cascade; no separate cleanup |
| NCP | Global DNS REST (custom signing, no SDK) | DomainId | Grouped record IDs | Deletion-first is mandatory (confirmed via official docs) + includes an Apply (publish) step |

**Common design principle**: For Zones, the opaque ID assigned by the CSP is used as-is (the same "SP-UUID:CSP-ID" pattern as VPC/Subnet). For Records, if the CSP provides a real unique ID, that is used directly (Alibaba/Tencent/IBM/OpenStack/NHN/NCP); otherwise (AWS/GCP) a synthetic `Name:Type` key is used.

---

## 3. Research & Analysis Notes, by Category

### 3.1 Conceptual Clarification — Domain Registration vs. DNS Hosting

| Question | Conclusion |
|---|---|
| Are domain registration (registrar) and DNS Zone creation the same thing? | **No, they are different.** Registration = purchasing WHOIS ownership; a DNS Zone = creating the name servers that will answer for that domain. A Zone can be created even without owning the domain (though it is meaningless until NS delegation happens) |
| Can a new domain be registered (RegisterDomain) via the registrar APIs provided by CSPs? | The APIs themselves are supported by 5 CSPs (AWS/GCP/Azure/Alibaba/Tencent), but **full automation is not possible** due to ICANN WHOIS email verification, real-name verification for certain ccTLDs, pre-registered payment methods, etc. |
| Can Public Authoritative DNS be provided standalone (without Private DNS/routing/Failover/DNSSEC)? | **Yes.** Of the 8 features, it is the only one that is self-contained; all the others are optional add-ons layered on top of it |
| Can an AWS DNS record point to an Azure VM? | **Yes.** A DNS record is just a "name → IP" mapping, so which cloud the IP belongs to is irrelevant to the DNS protocol. This is in fact a common pattern in real multi-cloud operations |

### 3.2 Design — IID/Resource Management Approach

| Question | Conclusion |
|---|---|
| Even if only Public DNS is provided, is cb-spider's IID (NameId/SystemId) management still required? | **Yes.** The criterion is not "feature scope" but "is this a stateful resource the user creates and owns" — DNS Zones/Records are stateful just like VPC/SG, and therefore subject to IID management |

### 3.3 CSP Platform Research — Domain Registration Services

| Item | Conclusion |
|---|---|
| IBM Cloud domain registration | Discontinued as of 2023-06-30 (end of Tucows partnership, existing domains force-migrated to Hover) — the initial research had mistakenly judged this as still active; corrected after re-verification |
| NHN Cloud / NCP domain registration | Official documentation explicitly states "cannot purchase new domains, must register with an external registrar first" — confirmed X |
| KT Cloud domain registration | No explicit negative statement was found, but no mention of a registration feature exists anywhere in official materials, so it remains judged X based on circumstantial evidence |

### 3.4 CSP Platform Research — DNS Routing/Advanced Features

| Item | Conclusion |
|---|---|
| Does GCP Cloud DNS have Latency routing? | Per official documentation, only 3 policies exist — Weighted, Geolocation, Failover — no Latency policy (confirmed X) |
| NHN Cloud actually has more features than the original table showed | Confirmed a separate Private DNS product exists, and GEOLOCATION/FAILOVER policies are documented — upgraded from the initial assessment |
| NCP's "Private DNS" labeling error | NCP has no separate Private DNS product (this was confusion with NHN Cloud's product name) — corrected |
| OpenStack Designate's "Private/VPC DNS" | The Neutron integration is only an auto-record-registration feature, not a true private-zone concept that restricts access scope — downgraded/corrected |

### 3.5 Operational Pain Points — Propagation Delay and Required User Intervention

| Step | Actor | cb-spider Involvement | Estimated Duration |
|---|---|---|---|
| 1. Purchase domain | Registrar (e.g. Gabia) | ❌ (user handles directly) | Minutes to hours (payment, identity verification). **Billing is a 1-year (or multi-year, e.g. 2/5-year) prepaid registration/renewal model** — unlike Zones/Records, which are created instantly and billed per use, a domain requires at least a 1-year payment and is released if not manually renewed each year |
| 2. WHOIS email verification | Registrar/ICANN | ❌ (user must click the verification email) | A few minutes right after purchase is enough, but **failure to verify within 15 days auto-suspends the domain** — cannot be handled on the user's behalf via API |
| 3. Create Zone | cb-spider → AWS | ✅ `POST /spider/dnszone` | Seconds (synchronous API response) |
| 4. Add record | cb-spider → AWS | ✅ `POST /spider/dnszone/{Zone}/record` | Seconds (synchronous API response) |
| 5. NS delegation | Registrar console | ❌ (user manually copies the result of step 3 and enters it) | Entry itself takes minutes / **propagation usually takes 1–2 hours, up to 48 hours** |
| 6. Actual connectivity | Global DNS + routing | ❌ (handled automatically by DNS/network infrastructure) | Tens to hundreds of ms per request once propagated; cached by resolvers for the record's TTL (300s) afterward |
| 7. Changing a record value (in operation) | cb-spider → AWS | ✅ `ChangeDNSRecord` | The API itself takes seconds, but **old values cached worldwide persist for the TTL duration — a structural constraint that repeats every time the value is changed**, not just a one-time initial-setup issue |

Additional hidden risks discovered (not in the table above, but worth keeping on an operational checklist):
- **Dangling DNS (subdomain takeover) risk after Zone deletion**: if only the Zone is deleted via API but the registrar's NS delegation is not removed, an attacker could re-create a Zone for the same domain name under their own CSP account and hijack traffic (a real-world attack pattern)
- **Delay from TLS certificate DNS validation dependency**: ACM/Let's Encrypt DNS-01 challenges also need to wait for record propagation, adding to the perceived wait time

### 3.6 Alternative Under Consideration — ALB(L7) Preliminary Research

| Item | Conclusion |
|---|---|
| Do all 11 CSPs that currently provide NLB also natively provide ALB? | **10 of them natively provide both L4 and L7** (only KT Classic's support for L7 content-based routing is unconfirmed). However, they fall into 2 groups by how it's offered |
| Group 1 (separate product) | AWS (NLB/ALB), Azure (Load Balancer/App Gateway), GCP (Network/HTTP(S) LB), Alibaba (SLB·CLB/ALB), IBM (Network·Application LB for VPC), NCP (Type=NETWORK/APPLICATION) — **6 CSPs** |
| Group 2 (unified via listener protocol) | Tencent (one CLB: TCP/UDP=L4, HTTP/HTTPS+forwarding rules=L7), KT Cloud(VPC)/NHN Cloud/OpenStack (Octavia-based, L7 implemented via L7Policy+L7Rule) — **4 CSPs** |
| Can cb-spider's current NLBHandler cover L7 as well? | **No.** `NLBInfo` has a **fixed 1 Listener : 1 VMGroup structure**, so while the HTTP protocol can be set, expressing path/host-based multi-backend routing (Rules) is fundamentally impossible |
| If ALB is added, do Rule (routing rule) definitions also differ by CSP? | **Yes, they differ.** AWS/Alibaba use a flat condition list + priority; Azure splits Path-based and Host-based routing into different mechanisms; GCP uses a two-level nested host→path structure; Tencent only supports a simple Domain+Path combination; Octavia splits it into two resources, Policy+Rule — **the same heterogeneous-structure problem seen with DNS routing policies recurs here** |
| Minimal common Rule spec candidate | `{Priority, Host (optional), Path (optional, wildcard-level only), forward to a single TargetGroup}` is supported in common by nearly all CSPs. Weighted distribution, header/query conditions, regex matching, redirect actions, etc. vary too much by CSP and are candidates for exclusion from scope |

### 3.7 Security Review Result (via the `security-review` skill)

| Item | Result |
|---|---|
| Review scope | The entire DNS feature (common interface, common-runtime, REST API, Admin-web UI, 9 CSP drivers) |
| HIGH/MEDIUM findings | **None** |
| Items checked | XSS potential in the new Admin-web template (`dns-zone.html`) → confirmed safe via html/template auto-escaping / NCP's custom HMAC signing logic → confirmed no secret-key exposure / DB query parameter binding → confirmed safe, same approach as the existing VPC/Subnet code / Whether `CredentialInfo.CISInstanceCRN` is logged → confirmed not exposed in logs |

---

## 4. Recommendations to Review First When Resuming

1. Start with **real-account E2E testing** — currently only compile/static-analysis checks have been verified
2. Complete the **IBM CIS CRN input path** (extend the connection-setup API)
3. **Document an operational guide/checklist** — in particular, clearly state the WHOIS verification deadline (15 days), the domain renewal cycle, and the need to remove NS delegation when deleting a Zone
4. When starting work on ALB(L7), use the CSP grouping and minimal Rule spec draft in Section 3.6 of this document as a starting point for re-review
5. Decide the priority of PERMISSION_BASED_CONTROL_MODE support after reviewing real-usage feedback
