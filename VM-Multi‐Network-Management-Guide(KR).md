# VM Multi-Network Management Guide(KR) --- WIP

---

## 목차

1. [VM Multi-Network 개요](#1-vm-multi-network-개요)
   - [1.1 정의 및 소개](#11-정의-및-소개)
   - [1.2 활용 예시](#12-활용-예시)
2. [AI 추론 서비스를 위한 VM Multi-Network 필요성](#2-ai-추론-서비스를-위한-vm-multi-network-필요성)
3. [CB-Spider VM Multi-Network 추진 현황](#3-cb-spider-vm-multi-network-추진-현황)
   - [3.1 CB-Spider VM Multi-Network 운영 형상 및 기능](#31-cb-spider-vm-multi-network-운영-형상-및-기능)
   - [3.2 배포 대상 CSP 및 제약 사항](#32-배포-대상-csp-및-제약-사항)
   - [3.3 배포 상태 및 시험 결과](#33-배포-상태-및-시험-결과)
   - [3.4 REST API 소개 및 활용 예시](#34-rest-api-소개-및-활용-예시)
4. [CB-Spider VM Multi-Network 관련 향후 추진 계획](#4-cb-spider-vm-multi-network-관련-향후-추진-계획)

---

## 1. VM Multi-Network 개요

### 1.1 정의 및 소개

VM Multi-Network란 하나의 VM(가상머신)에 **복수의 네트워크 인터페이스(NIC) 또는 복수의 Private IP**를 부여하여, VM이 둘 이상의 서브넷 또는 네트워크에 동시에 속하거나 다수의 IP로 서비스를 제공할 수 있도록 구성하는 기능이다.

일반적으로 VM 생성 시 기본 NIC 1개와 Primary Private IP 1개가 부여되는 단일 네트워크 구성이 일반적이다. 그러나 AI 추론, 고가용성 서비스, 컨테이너 호스트, 보안 구간 분리 등 다양한 워크로드 제공을 위해서 VM에 다중 네트워크 구성 요구가 증가하고 있다.

CB-Spider VM Multi-Network 구성 개념 및 주요 구성 요소가 다음과 같다.

```
[VM Multi-Network 구성 개념]

  ┌──────────────────────────────────────────┐
  │                  VM                      │
  │                                          │
  │  ┌───────────┐       ┌──────────┐        │
  │  │  NIC-0    │       │  NIC-1   │  ...   │
  │  │10.0.1.10  │       │10.0.2.20 │        │
  │  │10.0.1.11  │       │          │        │
  │  │(secondary)│       │          │        │
  │  └────┬──────┘       └────┬─────┘        │
  └───────┼───────────────────┼──────────────┘
          │                   │
    [Subnet-A: 앱망]   [Subnet-B: DB망]
```

**주요 구성 요소:**

| 구성 요소 | 설명 |
|----------|------|
| **NIC (Network Interface Card)** | VM에 부착되는 가상 네트워크 인터페이스. 서브넷 소속이며 Primary Private IP를 제공 |
| **Secondary Private IP** | 기존 NIC에 추가로 부여되는 IP 주소. 동일 서브넷 내에서 복수 IP 운용 가능 |
| **Public IP** | NIC-Private IP 또는 VM에 연결되는 외부 접근용 공인 IP. Private IP와 1:1 매핑 |

---

### 1.2 활용 예시

VM Multi-Network 활용 예시는 다음과 같다.

| 예시 | 명칭 | 설명 | 구성 예시 | 필요 기능 |
|:---:|------|------|----------|----------|
| 1 | 멀티 서브넷 연결 (Multi-homing) | VM이 여러 서브넷에 동시에 속해야 하는 경우 | NIC-0 → 앱 서브넷(10.0.1.x) / NIC-1 → DB 서브넷(10.0.2.x) | NIC 생성 + VM Attach (동일 VPC 다른 서브넷) |
| 2 | 가상화 / 컨테이너 호스트 | VM 위 컨테이너·가상머신이 각각 고유 IP를 가져야 하는 경우 | 기본 NIC에 Secondary IP 다수 부여 → 컨테이너별 IP 할당 (Kubernetes 노드, Docker 호스트) | AddPrivateIP (동일 서브넷 Secondary IP 추가) |
| 3 | 고가용성 / Failover (VIP) | 장애 시 서비스 연속성을 위해 가상 IP(VIP)를 운용하는 경우 | Secondary IP를 VIP로 운용 → 장애 시 다른 VM으로 IP 이전 (Keepalived, Pacemaker Active-Standby) | AddPrivateIP / RemovePrivateIP |
| 4 | 멀티 서비스 바인딩 | 동일 포트를 서로 다른 IP로 복수 서비스에 바인딩해야 하는 경우 | Secondary Private IP 추가 → 서비스별 IP 바인딩 (SNI 미사용 레거시 SSL 인증서 분리) | AddPrivateIP |
| 5 | Multi-NIC 트래픽 분리 | NIC별로 트래픽 유형을 완전히 분리하는 경우 | NIC-0(서비스망) + NIC-1(관리망) + NIC-2(스토리지망) | NIC 생성 + VM Attach |
| 6 | 클러스터 내부 전용 통신망 | DB·분산 시스템의 노드 간 내부 통신을 서비스 트래픽과 격리하는 경우 | NIC-0(서비스망) + NIC-1(클러스터 전용 내부망) (MySQL Galera, Oracle RAC, Ceph 복제) | NIC 생성 + VM Attach |
| 7 | 보안 구간 분리 (DMZ) | VM이 DMZ와 내부 구간 사이에서 보안 게이트웨이 역할을 하는 경우 | NIC-0(DMZ 서브넷) + NIC-1(내부 서브넷) (방화벽 VM, 프록시 서버, 배스천 호스트) | NIC 생성 + VM Attach (동일 VPC 다른 서브넷) |

---

## 2. AI 추론 서비스를 위한 VM Multi-Network 필요성

GPU/NPU 기반 AI 추론 서버는 VM이 다중 네트워크를 구성해야 하는 대표적인 워크로드 활용 예시다. 

#### AI 추론 클러스터 전용 고속 인터커넥트망 구성

여러 GPU/NPU 서버 간 모델 파라미터 동기화 및 병렬처리를 위한 전용 고속망이 필요하다.

```
[AI 추론 클러스터 Multi-NIC 구성 예시]

  ┌─────────────────────────────────┐
  │         GPU 추론 서버 VM          │
  │                                 │
  │  NIC-0 (10G)  │  NIC-1 (100G+)  │
  │  서비스 트래픽   │  GPU 인터커넥트    │
  └──────┬────────┴────────┬────────┘
         │                 │
   [외부 요청망]        [고속 인터커넥트망]
                    (RoCE / InfiniBand)
                  ┌──────┴───────┐
             [GPU 서버 A]   [GPU 서버 B]
```

| 항목 | 내용 |
|------|------|
| **목적** | GPU/NPU 간 직접 통신 (모델 파라미터 동기화, 텐서 병렬처리) |
| **네트워크** | RoCE (RDMA over Converged Ethernet), InfiniBand |
| **네트워크 구성** | 서비스 트래픽 NIC (10G) + 인터커넥트 전용 NIC (100G/400G) 분리 |
| **적용 CSP** | AWS (EFA), Azure (InfiniBand H/N 시리즈), Alibaba (eRDMA) 등 |

> **참고:** 클라우드 환경에서 고속 인터커넥트는 일반 NIC 생성이 아닌 CSP 전용 인스턴스 타입(EFA, InfiniBand 지원 인스턴스) 선택으로 처리. 구체적인 Multi-네트워크 구성 및 고속 NIC 제공 방법 등은 향후 추가 분석 필요.

#### 모델 서빙 네트워크 격리 예시

추론 서버의 외부 서비스 트래픽과 모델 가중치 로드용 스토리지 트래픽을 NIC 단위로 완전 분리

```
[모델 서빙 Multi-NIC 구성 예시]

  ┌──────────────────────────────────────┐
  │            GPU 추론 서버 VM            │
  │                                      │
  │  NIC-0 (서비스망)  │  NIC-1 (스토리지망)  │
  │  추론 요청 수신     │  모델 가중치 로드     │
  └─────────┬──────────┴─────────┬───────┘
            │                    │
      [외부 클라이언트]        [모델 스토리지]
                           (NFS/Ceph/S3)
```

---

## 3. CB-Spider VM Multi-Network 추진 현황

[참고:before]
* VM 생성 시 할당된 Public IP 변경/추가 API 및 NIC 동적으로 추가/삭제 기능 부재

| 기능 | 제공 여부 | 비고 |
|------|:--------:|------|
| VPC 생성/관리 | ✅ | |
| Subnet 생성/관리 | ✅ | |
| VM 생성 시 단일 NIC/IP 부여 | ✅ | 기본 NIC 1개, Primary IP 1개 |
| SecurityGroup 관리 | ✅ | |
| VM에 추가 NIC 생성/연결 | ❌ | NICHandler 없음 |
| Secondary Private IP 추가/삭제 | ❌ | |
| Public IP 독립 생성/관리 | ❌ | PublicIPHandler 없음 |
| Public IP ↔ VM/NIC 연결/해제 | ❌ | |


### 3.1 CB-Spider VM Multi-Network 운영 형상 및 기능

CB-Spider VM Multi-Network는 **NIC 관리**와 **Public IP 관리** 두 축으로 구성된다.

#### 전체 운영 형상

```
[CB-Spider VM Multi-Network 운영 형상]

                  CB-Spider REST API
                        │
          ┌─────────────┴─────────────┐
          │                           │
    [NIC 관리]                 [Public IP 관리]
          │                           │
  ┌───────┴────────┐         ┌────────┴────────────┐
  │ CreateNIC      │         │ CreatePublicIP      │
  │ ListNIC        │         │ ListPublicIP        │
  │ GetNIC         │         │ GetPublicIP         │
  │ DeleteNIC      │         │ DeletePublicIP      │
  │ AttachNIC ─────┼────┐    │ AssociatePublicIP   │
  │ DetachNIC      │    │    │ DisassociatePublicIP│
  │ AddPrivateIP   │    │    └────────┬────────────┘
  │ RemovePrivateIP│    │             │
  └───────┬────────┘    │    ┌────────┴──────────┐
          │             │    │  Private IP에 매핑  │
          │             │    └───────────────────┘
          └─────────────┤
                   ┌────┴──────────────────────┐
                   │           VM              │
                   │  NIC-0 ── 10.0.1.10       │
                   │           10.0.1.11       │
                   │  NIC-1 ── 10.0.2.20       │
                   └───────────────────────────┘
```

#### NIC 관리 기능

| 기능 | API | 설명 |
|------|-----|------|
| NIC 생성 | `POST /nic` | VPC/Subnet/SecurityGroup 지정하여 독립 NIC 생성 |
| NIC 목록 | `GET /nic` | 현재 ConnectionConfig의 NIC 목록 조회 |
| NIC 상세 | `GET /nic/:Name` | 특정 NIC 상세 정보 조회 |
| NIC 삭제 | `DELETE /nic/:Name` | NIC 삭제 (Detach 후 삭제 필요) |
| NIC Attach | `PUT /nic/:Name/attach` | VM에 NIC 부착 |
| NIC Detach | `PUT /nic/:Name/detach` | VM에서 NIC 탈착 |
| Secondary IP 추가 | `POST /nic/:Name/privateip` | NIC에 Secondary Private IP 추가 |
| Secondary IP 삭제 | `DELETE /nic/:Name/privateip/:IP` | NIC의 Secondary Private IP 삭제 |

**NICInfo 구조:**

| 필드 | 타입 | 설명 |
|------|------|------|
| `IId` | IID | NIC 식별자 {NameId, SystemId} |
| `VpcIID` | IID | NIC가 속한 VPC |
| `SubnetIID` | IID | NIC가 속한 Subnet |
| `SecurityGroupIIDs` | []IID | 연결된 보안 그룹 목록 |
| `PrivateIP` | string | Primary Private IP (편의 필드) |
| `PrivateIPs` | []string | 전체 Private IP 목록 (Primary + Secondary) |
| `PublicIPs` | []string | PrivateIPs와 인덱스 대응되는 Public IP 목록 |
| `OwnerVM` | IID | 부착된 VM |
| `DeviceIndex` | int | 0=기본 NIC, 1,2,...=추가 NIC |
| `MACAddress` | string | MAC 주소 |
| `Status` | NICStatus | Available / Attached / Deleting / Error |

**NIC 상태 전이:**

```
[생성] → Available → [AttachNIC] → Attached → [DetachNIC] → Available → [DeleteNIC] → (삭제됨)
```

#### Public IP 관리 기능

| 기능 | API | 설명 |
|------|-----|------|
| Public IP 생성 | `POST /publicip` | 독립 Public IP 할당 |
| Public IP 목록 | `GET /publicip` | 할당된 Public IP 목록 조회 |
| Public IP 상세 | `GET /publicip/:Name` | 특정 Public IP 상세 정보 조회 |
| Public IP 삭제 | `DELETE /publicip/:Name` | Public IP 반환 (Disassociate 후 삭제 필요) |
| Public IP 연결 | `PUT /publicip/:Name/associate` | NIC의 Private IP에 Public IP 연결 |
| Public IP 해제 | `PUT /publicip/:Name/disassociate` | Public IP 연결 해제 |

**PublicIPInfo 구조:**

| 필드 | 타입 | 설명 |
|------|------|------|
| `IId` | IID | Public IP 식별자 |
| `PublicIPAddress` | string | 할당된 공인 IP 주소 |
| `Status` | PublicIPStatus | Available / Associated / Deleting / Error |
| `OwnedVM` | IID | 연결된 VM |
| `OwnedNIC` | IID | 연결된 NIC |
| `OwnedPrivateIP` | string | 매핑된 Private IP 주소 |

**Public IP 상태 전이:**

```
[생성] → Available → [AssociatePublicIP] → Associated → [DisassociatePublicIP] → Available → [DeletePublicIP] → (삭제됨)
```

#### Network Topology UI 제공
- AdminWeb: VPC 중심의 Network Topology PoC 제공
- Network Topology UI 예시
<img width="941" height="616" alt="image" src="https://github.com/user-attachments/assets/e6cc21e1-d312-4e26-87b3-645d7ba0008a" />


---

### 3.2 배포 대상 CSP 및 제약 사항

#### 1차 배포 대상 CSP

1차 배포는 멀티 네트워크 구성에 필요한 핵심 API(NIC 독립 생성, VM Attach, NIC별 Public IP 연결)를 모두 지원하는 CSP를 대상으로 한다.

| CSP | NIC 생성/Attach | Secondary IP | Public IP (NIC별) |
|-----|:--------------:|:------------:|:-----------------:|
| **AWS** | ✅ | ✅ | ✅ |
| **Azure** | ✅ | ✅ | ✅ |
| **Alibaba** | ✅ | ✅ | ✅ |
| **Tencent** | ✅ | ✅ | ✅ |
| **IBM** | ✅ | ✅ | ✅ |
| **OpenStack** | ✅ | ✅ | ✅ |

#### 미배포 CSP 및 제약 사항

다음 CSP들은 다음과 같은 제약 등으로 인해 1차 배포에서 제외되었으며, 향후 필요 시점에 재고려한다.

| CSP | 제약 사항 | 향후 고려 |
|-----|----------|----------|
| **GCP** | Spider가 현재 nic0 고정 사용. 플랫폼은 멀티 NIC + NIC별 외부 IP 지원하나 Spider 개선 필요. RDMA/InfiniBand는 CSP 전용 인스턴스 타입으로만 제공 | 멀티 NIC 지원 개선 후 재고려 |
| **NHN** | 플랫폼에서 AttachNIC API 미지원 (콘솔 전용). Secondary IP는 동일 서브넷만 가능. Public IP는 VM 단위만 지원 | 플랫폼 API 지원 시 재고려 |
| **KT** | 플랫폼에서 NIC 독립 생성 API 미지원 (POST /ports → 500). Secondary IP는 ports.Update로 구현(동작 미검증). Public IP는 StaticNAT(Secondary IP당 개별 매핑 가능) | 플랫폼 API 지원 확인 후 재고려 |
| **NCP** | 플랫폼에서 서버 인스턴스당 Public IP 1개 제한. NIC Attach는 지원하나 Private 서브넷만 가능. Public IP는 VM 단위만 지원 | 플랫폼 정책 변경 시 재고려 |

#### 1 VM에 2개 이상의 Private IP / Public IP 지원 현황 요약

| CSP | 2개 이상 Private IP | 방법 | 2개 이상 Public IP | 방법 |
|-----|:-----------------:|------|:-----------------:|------|
| AWS | ✅ | ENI Secondary IP | ✅ | ENI별 EIP |
| Azure | ✅ | NIC IP Configuration | ✅ | NIC별 PublicIP |
| Alibaba | ✅ | ENI Secondary IP | ✅ | ENI별 EIP |
| Tencent | ✅ | ENI Secondary IP | ✅ | ENI별 EIP |
| IBM | ✅ | NIC Secondary IP | ✅ | NIC별 FloatingIP |
| OpenStack | ✅ | Port FixedIPs | ✅ | 포트별 FloatingIP |
| GCP | ✅ 플랫폼O/Spider 미구현 | Alias IP Range | ✅ 플랫폼O/Spider 개선 필요 | NIC별 AccessConfig |
| NHN | ✅ | Port FixedIPs (동일 서브넷) | ❌ | 플랫폼 제약 |
| KT | ✅ 동작 미검증 | Port FixedIPs | ✅ | StaticNAT (PrivateIP당) |
| NCP | ✅ | AssignSecondaryIps | ❌ | 플랫폼 1개 제한 |

#### VM Multi-Network 타입별 CSP 지원 현황 및 Spider 지원 타입

* CB-Spider VM Multi-Network 지원 타입:
- CB-Spider는 현재 `① 동일 서브넷 VM간` 및 `② 동일 VPC 다른 서브넷 VM간` 네트워크 구성 지원을 폭표로 한다.
- 즉, 서로 다른 VPC에 포함된 VM간 Multi-Network 구성은 현재는 제외
  - 사유: CSP별 특성이 강한 VPC Peering, Transit Gateway 등 추상화 복잡

| 구성 형태 | AWS·Azure·Alibaba·Tencent·IBM·OpenStack | GCP | NHN | KT | NCP |
|--------|:--------------------------------------:|:---:|:---:|:--:|:---:|
| ① 동일 서브넷 VM간 | ✅ | ✅ | ✅ | ✅ | ✅ |
| ② 동일 VPC 다른 서브넷 VM간 | ✅ Spider API로 가능 | ✅ Spider 개선 필요 | ❌ 플랫폼 제약 | ❌ 플랫폼 제약 | ✅ Spider API로 가능 |
| ③ 다른 VPC VM간 | ✅ VPC Peering 등 별도 자원 추가 제어 필요 | ✅ NIC를 다른 VPC에 직접 배치 가능 | ❌ | ❌ | ✅ VPC Peering 별도 필요 |

---

### 3.3 배포 상태 및 시험 결과

#### 배포 버전: ([v0.12.33](https://github.com/cloud-barista/cb-spider/releases/tag/v0.12.33))

#### 배포 상태: WIP

| 항목 | 내용 |
|------|------|
| **상태** | WIP (Work In Progress) 상태로 배포 |
| **비고** | 변경된 소스 커버리지가 넓어 조기에 코드 통합. NICHandler, PublicIPHandler 신규 추가 및 기존 VMHandler, CommonManager, REST Runtime 등 다수 파일 변경 포함 |

#### 시험 결과: Public IP 기반 VM Multi-Network 구성만 시험

| 기능 | AWS | Azure | Alibaba | Tencent | IBM | OpenStack |
|------|:---:|:-----:|:-------:|:-------:|:---:|:---------:|
| Public IP 생성 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Public IP 조회 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Public IP 삭제 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| NIC 생성 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| NIC Attach | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| NIC Detach | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Secondary IP 추가 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Secondary IP 삭제 | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| AssociatePublicIP | - | - | - | - | - | - |
| DisassociatePublicIP | - | - | - | - | - | - |

> **미시험:** AssociatePublicIP, DisassociatePublicIP

---

### 3.4 REST API 소개 및 활용 예시

모든 API 호출 시 `ConnectionName` 헤더로 대상 클라우드 연결 설정을 지정한다.

#### [1. Public IP 생성]

```bash
curl -sX POST http://localhost:1024/spider/publicip \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-ap-northeast-2",
    "ReqInfo": {
      "IId": { "NameId": "my-public-ip-01" }
    }
  }' | jq
```

**응답 예시:**

```json
{
  "IId": { "NameId": "my-public-ip-01", "SystemId": "eipalloc-0a1b2c3d4e5f" },
  "PublicIPAddress": "52.78.100.200",
  "Status": "Available",
  "CreatedTime": "2025-06-22T10:00:00Z"
}
```

#### [2. Public IP를 VM에 연결]

```bash
curl -sX PUT http://localhost:1024/spider/publicip/my-public-ip-01/associate \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-ap-northeast-2",
    "ReqInfo": {
      "VMIID":     { "NameId": "my-vm-01" },
      "NICIID":    { "NameId": "my-nic-01" },
      "PrivateIP": "10.0.1.10"
    }
  }' | jq
```

#### [3. Public IP 연결 해제]

```bash
curl -sX PUT http://localhost:1024/spider/publicip/my-public-ip-01/disassociate \
  -H 'Content-Type: application/json' \
  -d '{ "ConnectionName": "aws-ap-northeast-2" }' | jq
```

#### [4. NIC 생성]

```bash
curl -sX POST http://localhost:1024/spider/nic \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-ap-northeast-2",
    "ReqInfo": {
      "IId":       { "NameId": "my-nic-01" },
      "VpcIID":    { "NameId": "my-vpc" },
      "SubnetIID": { "NameId": "my-subnet-b" },
      "SecurityGroupIIDs": [
        { "NameId": "my-sg" }
      ]
    }
  }' | jq
```

**응답 예시:**

```json
{
  "IId": { "NameId": "my-nic-01", "SystemId": "eni-0a1b2c3d4e5f" },
  "VpcIID":    { "NameId": "my-vpc",      "SystemId": "vpc-xxx" },
  "SubnetIID": { "NameId": "my-subnet-b", "SystemId": "subnet-yyy" },
  "PrivateIP":  "10.0.2.15",
  "PrivateIPs": ["10.0.2.15"],
  "Status": "Available"
}
```

#### [5. NIC를 VM에 부착]

```bash
curl -sX PUT http://localhost:1024/spider/nic/my-nic-01/attach \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-ap-northeast-2",
    "ReqInfo": {
      "VMIID": { "NameId": "my-vm-01" }
    }
  }' | jq
```

#### [6. Secondary Private IP 추가]

```bash
curl -sX POST http://localhost:1024/spider/nic/my-nic-01/privateip \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-ap-northeast-2",
    "ReqInfo": {
      "PrivateIP": "10.0.1.11"
    }
  }' | jq
```

#### [7. Secondary Private IP 삭제]

```bash
curl -sX DELETE http://localhost:1024/spider/nic/my-nic-01/privateip/10.0.1.11 \
  -H 'Content-Type: application/json' \
  -d '{ "ConnectionName": "aws-ap-northeast-2" }' | jq
```

#### [8. NIC 탈착]

```bash
curl -sX PUT http://localhost:1024/spider/nic/my-nic-01/detach \
  -H 'Content-Type: application/json' \
  -d '{ "ConnectionName": "aws-ap-northeast-2" }' | jq
```

#### [전체 흐름 예시: VM에 추가 NIC + Public IP 구성]

```bash
# 1. 추가 NIC 생성 (Subnet-B)
curl -sX POST http://localhost:1024/spider/nic \
  -d '{"ConnectionName":"aws-ap-northeast-2","ReqInfo":{"IId":{"NameId":"extra-nic"},"VpcIID":{"NameId":"my-vpc"},"SubnetIID":{"NameId":"subnet-b"},"SecurityGroupIIDs":[{"NameId":"my-sg"}]}}'

# 2. VM에 NIC 부착
curl -sX PUT http://localhost:1024/spider/nic/extra-nic/attach \
  -d '{"ConnectionName":"aws-ap-northeast-2","ReqInfo":{"VMIID":{"NameId":"my-vm"}}}'

# 3. Public IP 생성
curl -sX POST http://localhost:1024/spider/publicip \
  -d '{"ConnectionName":"aws-ap-northeast-2","ReqInfo":{"IId":{"NameId":"extra-pip"}}}'

# 4. Public IP를 NIC의 Private IP에 연결
curl -sX PUT http://localhost:1024/spider/publicip/extra-pip/associate \
  -d '{"ConnectionName":"aws-ap-northeast-2","ReqInfo":{"NICIID":{"NameId":"extra-nic"},"PrivateIP":"10.0.2.15"}}'
```

---

## 4. CB-Spider VM Multi-Network 관련 향후 추진 계획
- Private IP 기반 Multi-Network 구성 시험/개선
- VM Multi-Network 고속 인터커넥트망 구성 지원 가능성 추가 분석
- 참고: 필요 기능 예시

| 필요 기능 | 내용 |
|----------|------|
| NIC 타입 지정 | `NICReqInfo`에 NIC 타입 필드 추가 (일반 / EFA / InfiniBand / SR-IOV) |
| 고대역폭 NIC 지정 | NIC 생성 시 대역폭 지정 (10G / 100G / 400G) |
| Placement Group 지원 | `VMReqInfo`에 Placement Group / Cluster 배치 옵션 추가 |
| VMSpec RDMA 정보 | VMSpec 조회 결과에 RDMA / 고속 인터커넥트 지원 여부 포함 |

