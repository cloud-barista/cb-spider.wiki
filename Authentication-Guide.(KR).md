# CB-Spider Authentication Guide

> **Language**: [English](Authentication-Guide.md) | [한국어](#)

CB-Spider 서버 설정 및 spctl, curl을 이용한 인증 방법이 다음과 같습니다.

## 서버 환경변수 설정

CB-Spider 서버의 인증 정보는 `setup.env` 파일에서 설정합니다:

```bash
export SPIDER_USERNAME=admin
export SPIDER_PASSWORD=your-password
```

> **보안 주의**: 실제 운영 환경에서는 기본 비밀번호를 반드시 변경하세요.

> **중요**: 환경변수 변경 후 CB-Spider 서버를 재시작해야 적용됩니다.

---

## CLI (spctl) 인증 방법

| 방법 | 설명 | 사용 예시 |
|------|------|-----------|  
| 환경변수 설정 (권장) | 환경변수 설정 후 간단히 활용 | `export SPIDER_USERNAME=admin`<br/>`export SPIDER_PASSWORD=your-password`<br/>`./spctl connection list` |
| 명령어 Flag | 명령어 실행 시 직접 전달 | `./spctl -u admin -p your-password connection list` |

- 명령어 Flag이 환경변수보다 우선순위 높음

<br>

## curl 인증 방법

| 방법 | 설명 | 사용 예시 |
|------|------|-----------|  
| `-u` 옵션 직접 입력 | 인증 정보를 직접 입력 | `curl -u admin:your-password http://localhost:1024/spider/connectionconfig` |
| Authorization 헤더 | Base64 인코딩된 값을 헤더로 전달 | `curl -H 'Authorization: Basic YWRtaW46c2FtcGxl' http://localhost:1024/spider/connectionconfig` |

| 작업 | 명령어 | 예시 |
|------|--------|------|
| 인코딩 | `echo -n "username:password" \| base64` | `admin:sample` → `YWRtaW46c2FtcGxl` |
| 디코딩 | `echo "인코딩값" \| base64 -d` | `YWRtaW46c2FtcGxl` → `admin:sample` |

---
