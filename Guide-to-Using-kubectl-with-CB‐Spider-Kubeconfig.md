# Guide to Using kubectl with CB-Spider Kubeconfig

## Overview
- CB-Spider는 멀티 클라우드 Kubernetes 클러스터를 단일 API를 이용하여 생성 및 제어할수 있고,
- 클러스터 접근할 수 있는 **kubeconfig**를 제공합니다.
- 사용자는 **kubeconfig** 설정으로 `kubectl`, `OpenLens`, `HeadLamp` 등의 Kubernetes 통합 관리 도구를 활용할 수 있습니다. 
- 본 가이드는 Spider가 제공하는 `Kubeconfig`를 이용하여 `kubectl`를 활용하는 방법을 제공합니다. 

### Kubeconfig 타입
- Kubeconfig는 CSP별로 포함된 인증 토큰 방식에 따라 다음과 같은 2가지 타입으로 제공됩니다. 
  - `Dynamic Token 타입`: kubectl 실행 시 토큰을 자동 갱신하는 `exec` 기반 kubeconfig
    - kubectl 실행: Spider API 호출 => AWS 토큰 발급 요청 => 토큰 자동 갱신 => Kubernetes 접근
  - `Static Token 타입`: 인증 정보(인증서, 토큰)가 kubeconfig에 직접 포함
    - kubectl 실행: Kubernetes 접근
- Dynamic Token 타입(AWS, GCP)의 경우 Spider 사용자는 다음 두 가지 인증 옵션을 선택할 수 있습니다:

	| 옵션 | 처리 방법 | Spider 서버 필요 |
	|------|------|:---:|
	| **Spider Default** (default) | `~/.cb-spider/.spider-credential` 설정 필요 <br> + Spider Token API | O |
	| **CSP Native** (`KubeconfigType=native`) | CSP 인증 플러그인 활용 <br> (`aws-iam-authenticator`, `gke-gcloud-auth-plugin`) | X |

- CSP별 Kubeconfig 타입

	| CSP | Kubeconfig 방식 |
	|-----|:---:|
	| AWS (EKS) | Dynamic Token |
	| GCP (GKE) | Dynamic Token |
	| Azure (AKS) | Static Token |
	| Alibaba (ACK) | Static Token |
	| Tencent (TKE) | Static Token |
	| IBM (IKS) | Static Token |
	| NCP (NKS) | Static Token |
	| NHN Cloud | Static Token |

### 방식 비교

| 비교 항목 | Spider Default Dynamic Token | CSP Native Dynamic Token | Static Token |
|----------|:-:|:-:|:-:|
| **대상 CSP** | AWS, GCP | AWS, GCP | Azure, Alibaba, Tencent, IBM, NCP, NHN |
| **Spider 서버 필요** | O | X | X |
| **CSP 도구 설치 필요** | X | O | X |
| **로컬 CSP 자격증명 필요** | X | O | X |
| **토큰 자동 갱신** | O | O | X |

---

## Kubeconfig 구조

### Dynamic Token — Spider Default

```yaml
users:
- name: aws-dynamic-token
  user:
    exec:
      apiVersion: client.authentication.k8s.io/v1
      interactiveMode: Never
      command: sh
      args:
      - -c
      - ". ~/.cb-spider/.spider-credential && curl -s -u \"$SPIDER_USERNAME:$SPIDER_PASSWORD\" \"http://localhost:1024/spider/cluster/my-cluster/token?ConnectionName=aws-connection\""
```

- `sh -c`로 credential 파일(`~/.cb-spider/.spider-credential`)을 소싱한 후 `curl`로 Spider Token API 호출
- kubectl 실행 시마다 자동으로 새 토큰 획득
- **Spider 서버 접근 필수**

### Dynamic Token — CSP Native (AWS)

```yaml
users:
- name: aws-iam-user
  user:
    exec:
      apiVersion: client.authentication.k8s.io/v1beta1
      interactiveMode: Never
      command: aws-iam-authenticator
      args:
      - token
      - -i
      - my-cluster
```

- `aws-iam-authenticator`가 로컬 AWS 자격증명(`~/.aws/credentials`)으로 STS 토큰 생성
- **Spider 서버 불필요** — 독립 사용 가능

### Dynamic Token — CSP Native (GCP)

```yaml
users:
- name: gcp-gke-user
  user:
    exec:
      apiVersion: client.authentication.k8s.io/v1beta1
      command: gke-gcloud-auth-plugin
      installHint: Install gke-gcloud-auth-plugin for use with kubectl by following
        https://cloud.google.com/kubernetes-engine/docs/how-to/cluster-access-for-kubectl#install_plugin
      provideClusterInfo: true
```

- `gke-gcloud-auth-plugin`이 로컬 GCP 자격증명(`gcloud auth login`)으로 OAuth2 토큰 생성
- **Spider 서버 불필요** — 독립 사용 가능

### Static Token (예: Azure AKS)

```yaml
users:
- name: clusterAdmin_myResourceGroup_my-aks-cluster
  user:
    client-certificate-data: <Base64-encoded-client-cert>
    client-key-data: <Base64-encoded-client-key>
```

- CSP가 제공한 인증서/토큰이 kubeconfig에 직접 포함
- **Spider 서버 불필요** — 독립 사용 가능
- 인증 정보 만료 시 Cluster를 다시 조회하여 재추출

---

## kubectl 실행 구조

### Dynamic Token — Spider Default (AWS, GCP)

```
┌───────────┐   kubeconfig exec    ┌───────────┐  GenerateClusterToken   ┌─────────┐
│  kubectl  │ ──────────────────▶  │ CB-Spider │ ──────────────────────▶ │ CSP API │
│           │  curl + Basic Auth   │  Server   │  (AWS STS / GCP IAM)    │(EKS/GKE)│
└───────────┘                      └───────────┘                         └─────────┘
     │                                                                        │
     │◀───────────────── K8s API call with token ────────────────────────────▶│
```

kubectl → `sh -c` → Spider credential 파일 소싱 → `curl`로 Spider Token API 호출 → 토큰 획득 → K8s 인증

### Dynamic Token — CSP Native (AWS, GCP)

```
┌───────────┐  kubeconfig exec   ┌────────────────────────┐              ┌─────────┐
│  kubectl  │ ────────────────▶  │ aws-iam-authenticator  │ ───────────▶ │ CSP API │
│           │                    │ gke-gcloud-auth-plugin │              │(EKS/GKE)│
└───────────┘                    └────────────────────────┘              └─────────┘
     │                                                                        │
     │◀───────────────── K8s API call with token ────────────────────────────▶│
```

kubectl → CSP 인증 플러그인 → 로컬 CSP 자격증명으로 토큰 생성 → K8s 인증 (**Spider 서버 경유 불필요**)

### Static Token (Azure, Alibaba, Tencent, IBM, NCP, NHN Cloud)

```
┌──────────┐                                        ┌─────────────────┐
│  kubectl │ ── kubeconfig 내장 인증 정보로 직접 접근 ──▶ │ K8s API Server  │
└──────────┘                                        └─────────────────┘
```

kubeconfig에 인증 정보가 직접 포함 → kubectl이 바로 K8s API 인증 (**Spider 서버 경유 불필요**)

---

## Quick Start

### 1. 사전 준비

```bash
# Spider 접속 정보 설정
export SPIDER_USERNAME=${SPIDER_USERNAME:-admin}
export SPIDER_PASSWORD=${SPIDER_PASSWORD:-your-password}
export SPIDER_URL="http://localhost:1024/spider"
```

**Spider Default 사용 시**, credential 파일을 생성합니다:

```bash
mkdir -p ~/.cb-spider
cat > ~/.cb-spider/.spider-credential << 'EOF'
SPIDER_USERNAME=admin
SPIDER_PASSWORD=your-password
EOF
chmod 600 ~/.cb-spider/.spider-credential
```

**CSP Native 사용 시**, CSP 인증 플러그인을 설치합니다:

```bash
# AWS (Ubuntu/Linux)
curl -Lo aws-iam-authenticator https://github.com/kubernetes-sigs/aws-iam-authenticator/releases/download/v0.6.27/aws-iam-authenticator_0.6.27_linux_amd64
chmod +x aws-iam-authenticator && sudo mv aws-iam-authenticator /usr/local/bin/

# GCP (Ubuntu/Linux)
sudo apt-get install -y google-cloud-sdk-gke-gcloud-auth-plugin
```

### 2. Kubeconfig 추출

```bash
# Spider Default kubeconfig (기본)
curl -s -X GET "$SPIDER_URL/cluster/my-cluster?ConnectionName=aws-connection" \
  -u $SPIDER_USERNAME:$SPIDER_PASSWORD \
  | jq -r '.AccessInfo.Kubeconfig' > ~/.kube/spider-my-cluster.yaml

# CSP Native kubeconfig (AWS/GCP만 해당)
curl -s -X GET "$SPIDER_URL/cluster/my-cluster?ConnectionName=aws-connection&KubeconfigType=native" \
  -u $SPIDER_USERNAME:$SPIDER_PASSWORD \
  | jq -r '.AccessInfo.Kubeconfig' > ~/.kube/spider-my-cluster.yaml
```

> **참고**: `KubeconfigType=native`는 AWS(EKS)와 GCP(GKE)에서만 유효
> 다른 CSP에서는 무시

### 3. kubectl 사용

```bash
# 방법 A: --kubeconfig 플래그
kubectl --kubeconfig ~/.kube/spider-my-cluster.yaml get nodes

# 방법 B: KUBECONFIG 환경변수
export KUBECONFIG=~/.kube/spider-my-cluster.yaml
kubectl get nodes
kubectl get pods -A

# 방법 C: 기본 kubeconfig에 병합
cp ~/.kube/config ~/.kube/config.bak
KUBECONFIG=~/.kube/config:~/.kube/spider-my-cluster.yaml kubectl config view --flatten > ~/.kube/config.merged
mv ~/.kube/config.merged ~/.kube/config
kubectl config use-context my-cluster
```

---

## 서버 환경변수 (Dynamic Token 전용)

CB-Spider 서버에서 kubeconfig 생성 시 참조하는 환경변수입니다.

| 환경변수 | 설명 | 기본값 |
|----------|------|--------|
| `SERVER_ADDRESS` | kubeconfig Token API URL에 반영되는 Spider 서버 주소 | `localhost:1024` |

> ⚠️ Spider 서버가 외부에서 접근되는 환경이라면 `SERVER_ADDRESS`를 외부 주소로 설정해야
> kubeconfig의 Token API URL이 올바르게 생성됩니다.
>
> ```bash
> export SERVER_ADDRESS="10.0.1.50:1024"
> ```

---

## Troubleshooting

### 공통

| 증상 | 원인 및 해결 |
|------|------------|
| `Unable to connect to the server` | K8s API 서버 네트워크 접근 확인, Security Group 443 포트 확인 |
| `Kubeconfig is not ready yet!` | 클러스터 생성 직후 발생 가능, 잠시 후 재조회 |

### Spider Default

| 증상 | 원인 및 해결 |
|------|------------|
| `Unauthorized` | Token API 수동 확인: `curl -s -u admin:password "http://localhost:1024/spider/cluster/my-cluster/token?ConnectionName=..."` |
| `401 Unauthorized` (Spider API) | `~/.cb-spider/.spider-credential` 파일의 인증 정보가 서버와 일치하는지 확인 |
| credential 파일 오류 | `ls -la ~/.cb-spider/.spider-credential` 확인 후 없으면 생성 |
| 원격에서 `localhost:1024` 접근 불가 | `SERVER_ADDRESS`를 외부 IP로 설정 후 Spider 재시작 |
| `invalid apiVersion` | kubectl v1.24+ 이상 사용 |

### CSP Native

| 증상 | 원인 및 해결 |
|------|------------|
| `exec plugin is not found` | `aws-iam-authenticator` 또는 `gke-gcloud-auth-plugin` 설치 확인 |
| `Unauthorized` (AWS) | `aws sts get-caller-identity`로 자격증명 확인. CB-Spider와 동일한 IAM 사용자/역할 필요 |
| `Unauthorized` (GCP) | `gcloud auth list`로 인증 확인. 적절한 GKE IAM 권한 필요 |

> ⚠️ CSP Native 방식은 로컬 CSP 자격증명이 해당 클러스터에 접근 권한을 가져야 합니다. <br>
> CB-Spider 서버 자격증명과 다른 경우 K8s RBAC에서 별도 권한 부여가 필요할 수 있습니다.

### Static Token

| 증상 | 원인 및 해결 |
|------|------------|
| 인증 정보 만료 | Spider에서 Cluster 재조회하여 kubeconfig 재추출 |

---

## Security Notes

- kubeconfig 및 credential 파일 권한을 제한하세요:
  ```bash
  chmod 600 ~/.kube/spider-my-cluster.yaml
  chmod 600 ~/.cb-spider/.spider-credential
  ```
- kubeconfig 파일을 Git에 커밋하지 마세요.
- CSP Native 사용 시 로컬 CSP 자격증명의 IAM 권한을 최소 권한 원칙으로 설정하세요.
