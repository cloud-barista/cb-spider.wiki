# Guide to Secure Connection to CB-Spider RDBMS

> **Language**: [English](Guide-to-Secure-Connection-to-CB‐Spider-RDBMS) | [한국어](#)

## Overview
- CB-Spider가 제공하는 CSP의 RDBMS 인스턴스는 CSP마다 TLS(SSL) 지원 여부와 강제 여부(`require_secure_transport`)가 다릅니다.
- 본 가이드는 CB-Spider가 제공하는 **Secure Transport 상태 확인 API**로 대상 인스턴스의 TLS 상태와 CA 인증서를 얻은 뒤, `mysql` CLI 또는 애플리케이션(Go 등)에서 안전하게 접속하는 방법을 설명합니다.
- 전체 9개 CSP를 대상으로 한 실측 검증 결과와 상세 원리는 [rdbms-mysql-test/tls-test README](https://github.com/cloud-barista/cb-spider/blob/master/test/rdbms-mysql-test/tls-test/README.md)를 참고하세요 — 본 가이드는 그 결과를 바탕으로 한 실전 활용 가이드입니다.

### 왜 필요한가
- `require_secure_transport=ON`인 인스턴스에 평문(`tls=false`)으로 접속하면 연결 자체가 거부됩니다.
- 반대로 `OFF`인 인스턴스라도 TLS로 접속하는 것이 더 안전하지만, 클라이언트 설정에 따라 "암호화는 되지만 검증은 안 되는"(MITM에 취약한) 상태로 접속하는 경우가 흔합니다.
- CSP에 따라 자동 생성 인증서에 SAN(Subject Alternative Name)이 없는 경우도 있어(OpenStack, NHN), 완전한 신원(호스트명) 검증이 구조적으로 불가능한 경우도 존재합니다 — 이 경우에도 체인 검증만으로 안전하게 접속하는 방법이 있습니다.

### require_secure_transport 설정 현황과 CB-Spider의 접근 방식
- `require_secure_transport=ON`으로 설정되어 있으면, 클라이언트는 평문으로 접속할 수 없고 반드시 TLS 접속을 사용하도록 강제됩니다.
- 하지만 이 설정 자체를 CSP가 사용자에게 노출하고 변경할 수 있게 제공하는지는 CSP·엔진 버전마다 다릅니다. 현재 CB-Spider가 제공하는 CSP 중 일부만 이 설정을 제공합니다:
  - **IBM**: 이 설정 자체를 제공하지 않으며, 항상 `require_secure_transport=ON` 고정 상태입니다.
  - **AWS**: 기본값은 `OFF`이지만, 특정 엔진 버전(예: MariaDB 11.8)은 기본값이 `ON`입니다.
  - **Alibaba, Tencent**: 기본 배포 상태에서 TLS 자체를 제공하지 않아 평문으로만 접속해야 합니다.
  - CSP의 기본 배포 정책이나 엔진 버전별 정책은 이후 변경될 수 있습니다.
- 이런 이유로 CB-Spider는 `require_secure_transport` 및 TLS 관련 정보를 **설정(변경)하는 API는 제공하지 않고**, 대상 DB 인스턴스의 TLS 관련 정보를 **조회하는 API만** 제공합니다.
- 사용자는 이 조회 API로 현재 상태를 먼저 확인한 뒤, 그에 맞는 접속 방식(아래 [클라이언트 연결 옵션](#클라이언트-연결-옵션))을 직접 선택해야 합니다.

### Private Mode에서는 사용할 수 없음
- 이 API는 CB-Spider 서버가 대상 RDBMS 인스턴스에 **표준 SQL로 직접 접속**해서 동작합니다(아래 [Secure Transport 상태 확인 API](#secure-transport-상태-확인-api) 참고).
- 따라서 인스턴스가 Private Mode(`PublicAccess=false`, 공인 IP 없이 사설망에만 존재)로 생성되어 CB-Spider 서버에서 그 네트워크로 라우팅 경로가 없다면, 이 API는 **9개 CSP 공통으로 동작하지 않습니다.**
- CSP 관리형 API로의 대체도 불가능합니다 — 일부 CSP(AWS 파라미터그룹, Azure configuration, GCP `requireSsl`, IBM configuration API 등)는 "설정값"만 조회할 수 있을 뿐, 이 API가 실제로 확인하는 "**이 연결이 실제로 TLS로 협상됐는지/어떤 cipher를 쓰는지**"는 라이브 접속 없이는 어느 CSP에서도 알 수 없습니다.
- Private Mode 인스턴스에서 TLS 상태를 확인하려면, CB-Spider 서버가 해당 사설망에 라우팅 가능한 위치(동일 VPC/VNet, VPN, 피어링 등)에 있어야 합니다.
- 다른 Private Mode 제약사항 전체 목록은 [RDBMS Management Guide](RDBMS‐Management‐Guide(KR))의 "Private Mode에서 지원되지 않는 기능"을 참고하세요.

---

## Secure Transport 상태 확인 API

CB-Spider는 표준 SQL로 대상 RDBMS 인스턴스의 TLS 설정을 확인하고, 별도의 실제 TLS 핸드셰이크로 CA 인증서를 라이브 캡처하는 API를 제공합니다.

```
GET /spider/rdbms/{Name}/secure-transport?ConnectionName={ConnectionName}
X-Master-User-Name: {MasterUserName}
X-Master-User-Password: {Password}
```

> `MasterUserName`/`MasterUserPassword`는 URL 쿼리 파라미터가 아니라 `X-Master-User-Name`/`X-Master-User-Password` HTTP 헤더로 전달합니다 — 프록시/웹서버/APM 도구의 접근 로그에 URL이 평문으로 기록되어 노출되는 것을 막기 위함입니다. 둘 다 필수입니다 — RDBMS 인스턴스 생성 시 설정한 값을 그대로 다시 전달해야 합니다.

### 응답 필드

| 필드 | 설명 |
|------|------|
| `Engine` | `mysql`, `mariadb`, `postgres` 중 하나 |
| `RequireSecureTransport` | (MySQL/MariaDB) `require_secure_transport` 값 — `ON` / `OFF` |
| `Enforced` | (PostgreSQL) `pg_hba_file_rules` 기반으로 모든 TCP 규칙이 SSL을 요구하는지 여부 |
| `Rules` | (PostgreSQL) 판정 근거가 된 `pg_hba_file_rules` 원본 행 |
| `TLSInUse` | 이 진단 연결 자체가 실제로 TLS로 맺어졌는지(실측값) — 인스턴스가 TLS를 아예 지원하지 않으면 `false` |
| `TLSCipher` | `TLSInUse=true`일 때 협상된 암호 스위트 (예: `ECDHE-RSA-AES128-GCM-SHA256`, `TLS_AES_256_GCM_SHA384`) |
| `CACertificate` | 라이브 TLS 핸드셰이크로 캡처한 서버 인증서 — `PEM`, `Subject`, `Issuer`, `NotAfter`, `IsSelfSigned` 포함 |
| `CACertificateError` | `TLSInUse=true`인데 CA 캡처에 실패한 경우의 사유 |
| `RecommendedSSLMode` | 클라이언트가 실제로 사용 가능한 가장 강한 SSL 모드 — `DISABLED`(TLS 미지원) / `VERIFY_CA`(TLS 지원하나 서버 인증서에 SAN 없음) / `VERIFY_IDENTITY`(TLS 지원 + SAN 있음). CA 캡처 자체가 실패하면(`CACertificateError` 참고) 빈 문자열 |

> `CACertificate.PEM`은 서버가 제시하는 체인의 최상단 인증서입니다 — 일부 CSP는 이것이 자체 서명된 루트가 아니라 중간(intermediate) CA일 수 있습니다(`IsSelfSigned`로 구분). 어느 쪽이든 클라이언트의 `--ssl-ca`/`sslrootcert`로 그대로 사용 가능합니다.
>
> `RecommendedSSLMode`는 아래 [클라이언트 연결 옵션](#클라이언트-연결-옵션) 표의 `--ssl-mode` 값과 1:1로 대응합니다 — 이 값을 그대로 사용하면 아래 표를 직접 따져볼 필요 없이 가장 안전한 모드로 바로 접속할 수 있습니다.

### 호출 예시

```bash
curl -u admin:your-secure-password -sX GET \
  "http://localhost:1024/spider/rdbms/cb-spider-mysql-test/secure-transport?ConnectionName=aws-config01" \
  -H "X-Master-User-Name: myadmin" \
  -H "X-Master-User-Password: Password123!" | jq
```

**예시 응답 (AWS, TLS 사용 중)**
```json
{
  "Engine": "mysql",
  "RequireSecureTransport": "OFF",
  "TLSInUse": true,
  "TLSCipher": "ECDHE-RSA-AES128-GCM-SHA256",
  "CACertificate": {
    "PEM": "-----BEGIN CERTIFICATE-----\n...\n-----END CERTIFICATE-----\n",
    "Subject": "CN=Amazon RDS us-east-1 CA 2019",
    "Issuer": "CN=Amazon RDS Root 2019",
    "NotAfter": "2039-08-22T17:08:50Z",
    "IsSelfSigned": false
  },
  "RecommendedSSLMode": "VERIFY_IDENTITY"
}
```

**예시 응답 (OpenStack/NHN — TLS는 지원하나 서버 인증서에 SAN 없음)**
```json
{
  "Engine": "mysql",
  "RequireSecureTransport": "OFF",
  "TLSInUse": true,
  "TLSCipher": "ECDHE-RSA-AES256-GCM-SHA384",
  "CACertificate": {
    "PEM": "-----BEGIN CERTIFICATE-----\n...\n-----END CERTIFICATE-----\n",
    "Subject": "CN=MySQL_Server_8.0_Auto_Generated_CA_Certificate",
    "Issuer": "CN=MySQL_Server_8.0_Auto_Generated_CA_Certificate",
    "NotAfter": "2034-01-01T00:00:00Z",
    "IsSelfSigned": true
  },
  "RecommendedSSLMode": "VERIFY_CA"
}
```

### CA 인증서를 파일로 저장

```bash
curl -u admin:your-secure-password -sX GET \
  "http://localhost:1024/spider/rdbms/cb-spider-mysql-test/secure-transport?ConnectionName=aws-config01" \
  -H "X-Master-User-Name: myadmin" \
  -H "X-Master-User-Password: Password123!" \
  | jq -r '.CACertificate.PEM' > rds-ca.pem
```

### 흐름도

```mermaid
sequenceDiagram
    participant Client
    participant Spider as CB-Spider Server
    participant DB as RDBMS Instance (CSP)

    Client->>Spider: GET /rdbms/{Name}/secure-transport
    Spider->>DB: SQL 접속 (SHOW VARIABLES LIKE 'require_secure_transport')
    DB-->>Spider: require_secure_transport 값
    Spider->>DB: 별도 TLS 핸드셰이크 (인증서 캡처용)
    DB-->>Spider: 서버 인증서 체인
    Note over Spider: 서버(leaf) 인증서의 SAN 유무 확인<br/>→ RecommendedSSLMode 결정
    Spider-->>Client: RequireSecureTransport, TLSInUse, TLSCipher, CACertificate(PEM), RecommendedSSLMode
    Note over Client: rds-ca.pem으로 저장 후<br/>RecommendedSSLMode 값을 --ssl-mode로 사용
```

---

## 클라이언트 연결 옵션

CA 인증서를 확보했다면, 클라이언트(`mysql` CLI, 애플리케이션 드라이버)에서 다음 중 하나로 접속합니다. **보안이 약한 것 → 강한 것** 순:

> 어떤 모드를 골라야 할지 직접 판단할 필요 없이, `secure-transport` 응답의 `RecommendedSSLMode` 값을 그대로 `--ssl-mode`에 사용하면 됩니다 (`DISABLED`/`VERIFY_CA`/`VERIFY_IDENTITY`).

| 옵션 | `mysql` CLI | 설명 | 권장 |
|---|---|---|---|
| 평문 | `--ssl-mode=DISABLED` | 암호화 없음. `RequireSecureTransport=ON`이면 접속 자체가 거부됨 | ❌ 비권장 |
| 암호화만 | `--ssl-mode=REQUIRED` | 암호화되지만 인증서 검증이 전혀 없음 — MITM에 취약 | ⚠️ 개발/테스트 전용 |
| 체인 검증 | `--ssl-mode=VERIFY_CA --ssl-ca=rds-ca.pem` | 암호화 + CA 신뢰 체인 검증. 호스트명은 확인하지 않음 | ✅ SAN 없는 인증서에도 안전하게 접속 가능 |
| 완전 검증 | `--ssl-mode=VERIFY_IDENTITY --ssl-ca=rds-ca.pem` | 암호화 + 체인 검증 + 호스트명(SAN) 검증 — 가장 안전 | ✅ **최우선 권장** |

> `VERIFY_IDENTITY`가 항상 되는 것은 아닙니다 — OpenStack Trove, NHN Cloud RDS는 MySQL 자체 자동 생성 인증서를 쓰는데, 여기에는 SAN이 없어 `VERIFY_IDENTITY`가 구조적으로 실패합니다(클라이언트가 아니라 서버 인증서 자체의 한계). 이 경우 `VERIFY_CA`가 실질적으로 사용 가능한 가장 안전한 선택입니다. 자세한 내용은 아래 [CSP별 참고사항](#csp별-참고사항)을 참고하세요.

### go-sql-driver/mysql (Go) 예시

```go
import (
    "crypto/tls"
    "crypto/x509"
    "database/sql"
    "github.com/go-sql-driver/mysql"
)

// 완전 검증 (VERIFY_IDENTITY 상당)
caPool := x509.NewCertPool()
caPool.AppendCertsFromPEM(caCertPEM) // secure-transport API로 받은 CACertificate.PEM
cfg := mysql.NewConfig()
cfg.User, cfg.Passwd = "myadmin", "Password123!"
cfg.Net, cfg.Addr = "tcp", "cb-spider-mysql-test.xxx.rds.amazonaws.com:3306"
cfg.TLS = &tls.Config{RootCAs: caPool, ServerName: "cb-spider-mysql-test.xxx.rds.amazonaws.com"}
connector, _ := mysql.NewConnector(cfg)
db := sql.OpenDB(connector)
```

```go
// 체인 검증만 (VERIFY_CA 상당) — SAN 없는 인증서에도 안전하게 접속
cfg.TLS = &tls.Config{
    InsecureSkipVerify: true, // Go 기본 검증을 끄고 아래에서 직접 검증하기 위함
    VerifyPeerCertificate: func(rawCerts [][]byte, _ [][]*x509.Certificate) error {
        cert, err := x509.ParseCertificate(rawCerts[0])
        if err != nil {
            return err
        }
        _, err = cert.Verify(x509.VerifyOptions{Roots: caPool}) // DNSName 생략 = 호스트명 검사 안 함
        return err
    },
}
```

> `go-sql-driver/mysql`은 `VERIFY_CA`에 해당하는 내장 DSN 옵션이 없습니다(`tls-verify=ca` 파라미터를 추가하는 PR이 제안됐으나 머지되지 않고 closed됨 — [go-sql-driver/mysql#1742](https://github.com/go-sql-driver/mysql/pull/1742)). 위처럼 `VerifyPeerCertificate` 콜백으로 직접 구현하는 것이 표준적인 방법입니다.

---

## Quick Start

### 1. TLS 상태 및 CA 확인

```bash
export SPIDER_URL=http://localhost:1024
export SPIDER_AUTH=admin:change-your-password

curl -u $SPIDER_AUTH -s "$SPIDER_URL/spider/rdbms/cb-spider-mysql-test/secure-transport?ConnectionName=aws-config01" \
  -H "X-Master-User-Name: myadmin" \
  -H "X-Master-User-Password: Password123!" \
  | tee secure-transport.json | jq '{RequireSecureTransport, TLSInUse, TLSCipher, RecommendedSSLMode}'

jq -r '.CACertificate.PEM' secure-transport.json > rds-ca.pem
SSL_MODE=$(jq -r '.RecommendedSSLMode' secure-transport.json)
```

### 2. Endpoint 확인

```bash
curl -u $SPIDER_AUTH -s "$SPIDER_URL/spider/rdbms/cb-spider-mysql-test?ConnectionName=aws-config01" \
  | jq -r '.Endpoint'
```

### 3. mysql CLI로 접속 (RecommendedSSLMode 그대로 사용)

```bash
mysql -h <Endpoint 호스트> -P 3306 -u myadmin -p \
  --ssl-mode=$SSL_MODE --ssl-ca=rds-ca.pem
```

`RecommendedSSLMode`가 `VERIFY_CA`로 나왔다면 서버 인증서에 SAN이 없다는 뜻입니다(OpenStack/NHN 등) — `VERIFY_IDENTITY`로 접속을 시도하면 `x509: certificate is not valid for any names...` 에러로 항상 실패하니 `VERIFY_CA`를 그대로 사용하세요. 자세한 내용은 위 [클라이언트 연결 옵션](#클라이언트-연결-옵션) 표 참고.

---

## AdminWeb에서 확인하기

- RDBMS 인스턴스의 상세 패널을 열어 **User**와 **Password**(생성 시 설정한 `MasterUserName`/`MasterUserPassword`)를 입력하고 **Connect**를 클릭하세요. 연결에 성공하면 AdminWeb이 자동으로 secure-transport 점검을 실행해 `require_secure_transport` ON/OFF 배지를 보여주며, 배지에 마우스를 올리면 `RecommendedSSLMode`가 툴팁으로 표시됩니다.
- **상세 정보** 버튼을 클릭하면 오버레이 창에서 `TLSInUse`, `TLSCipher`, **Recommended SSL Mode**(색상으로 구분: 회색=`DISABLED`, 주황=`VERIFY_CA`, 녹색=`VERIFY_IDENTITY`), PostgreSQL의 `pg_hba` 규칙, 그리고 CA 인증서(PEM, Subject/Issuer, 자체 서명 여부)까지 확인 및 복사할 수 있습니다. `VERIFY_CA`인 경우 SAN 부재로 인해 `VERIFY_IDENTITY`가 항상 실패한다는 안내 문구도 함께 표시됩니다.

---

## CSP별 참고사항

| CSP | require_secure_transport 기본값(관측) | TLS 지원 | RecommendedSSLMode | 비고 |
|---|:---:|:---:|:---:|---|
| AWS, GCP, Azure, IBM | OFF(AWS/GCP) / ON(Azure/IBM) | 지원 | `VERIFY_IDENTITY` | 인증서에 SAN 있음 — 완전 검증 가능 |
| OpenStack, NHN | OFF | 지원 | `VERIFY_CA` | 인증서에 SAN 없음 — 체인 검증까지만 가능 |
| Alibaba, Tencent, NCP | OFF | **미지원** | `DISABLED` | 인스턴스 자체가 TLS를 켜지 않은 상태 (Alibaba/Tencent는 CSP 콘솔/API로 별도 활성화 가능) |

> NCP는 Public Domain 할당 API 자체가 없어 CB-Spider가 `PublicAccess=true` 생성 요청을 에러로 거부합니다. 외부 SQL 접속(이 Secure Transport 확인 API 포함)이 필요하면, 먼저 `NCPAutoOpenACG=true`로 생성해 인스턴스의 전용 ACG를 `0.0.0.0/0`으로 열고(세부 내용은 [RDBMS Management Guide](RDBMS‐Management‐Guide(KR)#107-ncp-ncpautoopenacg-옵션) 참고), 이어서 NCP 콘솔에서 Public Domain을 수동 설정해야 합니다 — 설정 후 접근 가능해지기까지 약 5분이 걸리며, 접근 가능해진 뒤에도 TLS 자체는 지원하지 않는 상태입니다.

- **OpenStack Trove / NHN Cloud RDS**: MySQL 자체 자동 생성 인증서를 사용하며, 이 인증서에는 SAN 확장이 없습니다. `VERIFY_IDENTITY`는 구조적으로 실패하지만(`x509: certificate is not valid for any names...`), `VERIFY_CA`는 정상 동작합니다 — `secure-transport` API가 이를 감지해 `RecommendedSSLMode: "VERIFY_CA"`로 바로 알려주므로, 직접 에러를 겪어보지 않아도 됩니다.
- **GCP Cloud SQL**: Endpoint가 IP 주소일 때 인증서에 IP SAN은 없지만 DNS SAN(`N-<uuid>.<region>.sql.goog`)은 있습니다 — `VERIFY_IDENTITY` 사용 시 호스트명 검증 대상을 IP 대신 이 DNS SAN으로 지정해야 합니다.
- **Alibaba/Tencent/NCP**: 인스턴스 자체가 TLS를 지원하지 않는 상태입니다. Alibaba는 `rds.ModifyDBInstanceSSL`, Tencent는 `cdb.OpenSSL` CSP 네이티브 API로 활성화할 수 있습니다(CB-Spider는 현재 이 기능을 사용하지 않음). NCP는 해당 기능의 CSP API 지원 여부가 아직 확인되지 않았습니다.

전체 9개 CSP에 대한 실측 검증 결과와 근거는 [tls-test README](https://github.com/cloud-barista/cb-spider/blob/master/test/rdbms-mysql-test/tls-test/README.md)의 Known Caveats 섹션을 참고하세요.

---

## Security Notes

- 운영 환경에서는 `--ssl-mode=REQUIRED`(암호화만, 검증 없음) 사용을 피하세요 — MITM 공격에 취약합니다.
- `CACertificate.PEM`은 매 호출마다 라이브 캡처되므로, 인스턴스의 인증서가 교체되면 값이 바뀔 수 있습니다 — 애플리케이션에서 CA를 캐시한다면 주기적으로 재확인하세요.
- `MasterUserName`/`MasterUserPassword`는 URL 쿼리 파라미터가 아니라 `X-Master-User-Name`/`X-Master-User-Password` 헤더로 전달되어 접근 로그에 평문으로 남지 않지만, 이 API는 여전히 CB-Spider 서버와의 신뢰된 네트워크 경로(TLS로 보호된 관리 채널 등)에서만 호출하세요.

---
