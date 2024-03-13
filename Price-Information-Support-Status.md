#### ※ CB-Spider Multi-Cloud Price Information Documentation

- ##### 분석: [CSP별 Price Info 제공 현황 분석](https://docs.google.com/spreadsheets/d/1n-XzAeUZXOw59Xmb7Ihxc4lMF_rElUUC/edit?usp=sharing&ouid=108635813398159139552&rtpof=true&sd=true)
- ##### 개요: [CB-Spider Multi-Cloud Price Info 개요](Price-Info-and-Cloud-Driver-API)
- ##### 현황: [CB-Spider Multi-Cloud Price Info 지원 현황(지원 CSP 등)](Price-Information-Support-Status) ······· (현재 문서)
- ##### 활용: [AdminWeb: Multi-Cloud Price Info 활용 가이드](AdminWeb-Product-and-Price-Information-Guide)
- ##### 활용: [REST API: Multi-Cloud Price Info 활용 가이드](RestAPI-Multi‐Cloud-Price-Information-Guide)
---
# [CB-Spider Price Information Support Status]

- ### CB-Spider Price Info 지원 대상 CSP 및 제공 현황 ([Latest](https://docs.google.com/spreadsheets/d/1YVp6yoC09dO3ZzN-OvmwdA_eZ1Hqh0owK2_Y5Mp4TT8/edit#gid=0))

  Provider | Product Family | Price Info (ComputeInstance) | 이슈/비고
  :--: | :--: | :--: | --
  AWS | O | O | ※ GetPriceInfo: 약 2분30초 소요
  Azure | O | △ | - 일부 Spec 정보 미지원 <br> - Spec 정보 제공 방법 확인 중
  GCP | O | - | - MSP관리=>권한 이슈로 통합 시험 전 <br> - 권한 설정 방안 확인 중
  Alibaba | O | O | ※ GetPriceInfo: 약 8분 소요
  Tencent | O | O |
  IBM VPC | O | △ | ※ GetPriceInfo: 약 1분 소요 <br> - 일부 Spec 정보 미지원 <br> - Spec 정보 제공 방법 확인 중
  NCP | O | 통합 시험 중 |
  NCP VPC | O | 통합 시험 중 |

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ※ OpenStack, NHN, KT Cloud: 관련 API 미지원

<br>


- ### CB-Spider ProductFamily 제공 현황
  - CB-Spider는 ProductFamily별로 가격 정보를 제공하며, 
  - Price Info 제공 API 호출 시 Product Family 이름 입력 필요
  - v0.8.9 기준, Compute Instance(VM)과 관련된 Product Family를 제공
  - Compute Instance Product Family 이름은 다음과 같이 CSP별 고유한 이름이나,
  - CB-Spider에서 정의한 공통 이름 `ComputeInstance` 사용 가능 

    <table border="1">
      <tr>
        <th rowspan="2">Provider</th>
        <th colspan="2">Product Family Name</th>
      </tr>
      <tr>
        <td>Name from CSP</td>
        <td>Common Name</td>
      </tr>
      <tr>
        <td>AWS</td>
        <td>Compute Instance</td>
        <td rowspan="8">ComputeInstance</td>
      </tr>
      <tr>
        <td>Azure</td>
        <td>Compute</td>
      </tr>
      <tr>
        <td>GCP</td>
        <td>Compute</td>
      </tr>
      <tr>
        <td>Alibaba</td>
        <td>ecs</td>
      </tr>
      <tr>
        <td>Tencent</td>
        <td>cvm</td>
      </tr>
      <tr>
        <td>IBM VPC</td>
        <td>is.instance</td>
      </tr>
      <tr>
        <td>NCP</td>
        <td>SVR</td>
      </tr>
      <tr>
        <td>NCP VPC</td>
        <td>SVR</td>
      </tr>
    </table>


<br>

-----------

### [참고]

- #### Cloud Driver별로 지원하는 CSP별 ProductFamily 목록 현황(v0.8.9 기준)
  - 현재 드라이버 수준에서 제공하는 개별 ProductFamily 목록이 아래 표와 같고, 
  - 이 목록의 값들을 사용하여도 Price Info를 제공 받을 수도 있다.
  - 다만, 일부 ProductFamily는 Price Info를 제공하지 않거나 
  - 오류가 발생할 수도 있으므로 감안하여 참고 자료로만 활용한다.

| Provider  | Product Family                                                                                                                                                                                                                                                                                      |
|-----------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| AWS       | CPU Credits, Compute Instance (bare metal), Compute Instance, Data Transfer, Dedicated Host, EBS direct API Requests, Elastic Graphics, Fast Snapshot Restore, Fee, IP Address, Load Balancer-Application, Load Balancer-Network, Load Balancer, NAT Gateway, Provisioned Throughput, Storage Snapshot, Storage, System Operation |
| Azure     | AI + Machine Learning, Analytics, Azure Communication Services, Compute, Data, Databases, Developer Tools, Integration, Internet of Things, Management and Governance, Microsoft Syntex, Networking, Other, Quantum Computing, Security, Storage, Web                                                  |
| GCP       | Compute                                                                                                                                                                                                                                                                                                |
| Alibaba   | ecs                                                                                                                                                                                                                                                                                                    |
| Tencent   | cvm                                                                                                                                                                                                                                                                                                    |
| IBM VPC   | is.backup-policy, is.bare-metal-server, is.dedicated-host, is.endpoint-gateway, is.floating-ip, is.flow-log-collector, is.image, is.instance, is.instance-group, is.key, is.load-balancer, is.network-acl, is.placement-group, is.public-gateway, is.reservation, is.security-group, is.share, is.snapshot, is.snapshot-consistency-group, is.subnet, is.virtual-network-interface, is.volume, is.vpc, is.vpn, is.vpn-server |
| NCP       | 5GCON, ACEYE, AICCN, APIWF, ARCST, BAKUP, BKUP, BLCHN, BST, CAREC, CCAI, CDN3, CF, CGRNE, CHADP, CHTBT, CLA, CLCON, CLDUB, CLFCS, CLOCR, CLSPH, CLSTD, CMS, COLOC, CSWAT, CTNRR, DAS, DATFW, DBOX, DBXFM, DFPRQ, DFRCM, DFRNT, DFRPB, DFRPR, DT, DTCTL, DV, ELSTS, EMAIL, GEOLC, GMCHT, GMPOT, GMRPT, HENHA, HENPI, IMGOP, IOTDV, IPSEC, LOADB, LVSTN, MCC, MIPSC, MONTR, MSSQL, MTDRM, MYSQL, NAS, NATGW, NCCHT, NCLOS, NET, NKS, NKSFM, NKSWK, NOTIF, NWRPL, OBJST, PBLIP, PKMRR, PRLVS, PRSBN, REDIS, RPASV, SCBLD, SCBND, SCCOM, SCDEP, SCMGR, SCMTR, SCPIP, SECZF, SLVPN, SST, SVR, SW, VCDSS, VCHDP, VCNSL, VELST, VIPSE, VLB, VMGDB, VMSSL, VMYSL, VNKS, VODSN, VPC, VPCPR, VPGSL, VRDS |
| NCP VPC   | 5GCON, ACEYE, AICCN, APIWF, ARCST, BAKUP, BKUP, BLCHN, BST, CAREC, CCAI, CDN3, CF, CGRNE, CHADP, CHTBT, CLA, CLCON, CLDUB, CLFCS, CLOCR, CLSPH, CLSTD, CMS, COLOC, CSWAT, CTNRR, DAS, DATFW, DBOX, DBXFM, DFPRQ, DFRCM, DFRNT, DFRPB, DFRPR, DT, DTCTL, DV, ELSTS, EMAIL, GEOLC, GMCHT, GMPOT, GMRPT, HENHA, HENPI, IMGOP, IOTDV, IPSEC, LOADB, LVSTN, MCC, MIPSC, MONTR, MSSQL, MTDRM, MYSQL, NAS, NATGW, NCCHT, NCLOS, NET, NKS, NKSFM, NKSWK, NOTIF, NWRPL, OBJST, PBLIP, PKMRR, PRLVS, PRSBN, REDIS, RPASV, SCBLD, SCBND, SCCOM, SCDEP, SCMGR, SCMTR, SCPIP, SECZF, SLVPN, SST, SVR, SW, VCDSS, VCHDP, VCNSL, VELST, VIPSE, VLB, VMGDB, VMSSL, VMYSL, VNKS, VODSN, VPC, VPCPR, VPGSL, VRDS |

---

