# Guide to Using kubectl with CB-Spider Kubeconfig

## Overview
CB-Spider는 멀티 클라우드 Kubernetes 클러스터를 생성하고,
`kubectl`로 바로 사용할 수 있는 **kubeconfig**를 제공합니다.

CSP에 따라 두 가지 방식의 kubeconfig를 제공합니다:

| 방식 | 대상 CSP | 설명 |
|------|----------|------|
| **Dynamic Token** | AWS (EKS), GCP (GKE) | kubeconfig 내 `exec` 섹션에서 `curl`로 Spider Token API를 호출하여 토큰을 자동 갱신 |
| **Static Embedded** | Azure (AKS), Alibaba (ACK), Tencent (TKE), IBM (IKS), NCP (NKS), NHN Cloud | CSP가 제공하는 kubeconfig에 인증 정보(인증서, 토큰 등)가 직접 포함됨 |

---

## Supported CSPs

| CSP | Kubeconfig 방식 | 인증 메커니즘 | 비고 |
|-----|:---:|------|------|
| AWS (EKS) | Dynamic Token | STS presigned URL 토큰 | kubectl 실행 시 Spider가 CSP의 STS 토큰을 생성하여 자동 갱신 (15분 유효) |
| GCP (GKE) | Dynamic Token | OAuth2 access 토큰 | kubectl 실행 시 Spider가 CSP의 OAuth2 토큰을 생성하여 자동 갱신 (1시간 유효) |
| Azure (AKS) | Static Embedded | Client 인증서 + Key | CSP가 제공한 인증서 기반 kubeconfig (장기 유효) |
| Alibaba (ACK) | Static Embedded | Client 인증서 | CSP가 제공한 인증서 기반 kubeconfig (장기 유효) |
| Tencent (TKE) | Static Embedded | Client 인증서 | CSP가 제공한 인증서 기반 kubeconfig (장기 유효) |
| IBM (IKS) | Static Embedded | API Key 기반 | CSP가 제공한 admin kubeconfig |
| NCP (NKS) | Static Embedded | IAM HMAC 토큰 | IAM 토큰이 kubeconfig에 직접 내장됨 |
| NHN Cloud | Static Embedded | CSP kubeconfig | CSP가 제공한 kubeconfig 그대로 사용 |

---

## Architecture

### Dynamic Token 방식 (AWS, GCP)

```
┌──────────┐    kubeconfig exec    ┌───────────┐   GenerateClusterToken   ┌─────────┐
│  kubectl  │ ──────────────────▶  │ CB-Spider │ ──────────────────────▶  │ CSP API │
│           │   curl + Basic Auth  │  Server   │   (AWS STS / GCP IAM)   │(EKS/GKE)│
└──────────┘                       └───────────┘                          └─────────┘
     │                                                                         │
     │◀───────────────── K8s API call with token ─────────────────────────────▶│
```

1. `kubectl`이 kubeconfig의 `exec` 섹션을 실행 → `curl`로 Spider Token API 호출
2. CB-Spider가 CSP별 토큰을 생성하여 `ExecCredential` 형식으로 반환
3. `kubectl`이 받은 토큰으로 K8s API 서버에 인증
4. 토큰이 만료되면 kubectl이 자동으로 다시 호출하여 갱신

### Static Embedded 방식 (Azure, Alibaba, Tencent, IBM, NCP, NHN Cloud)

```
┌──────────┐                                            ┌─────────────────┐
│  kubectl  │ ── kubeconfig 내장 인증 정보로 직접 접근 ──▶  │ K8s API Server  │
│           │    (인증서, 토큰 등)                         │  (AKS/ACK/...)  │
└──────────┘                                            └─────────────────┘
```

1. kubeconfig에 K8s 접근을 위한 인증 정보(인증서, 토큰 등)가 직접 포함
2. `kubectl`이 내장된 인증 정보로 K8s API 서버에 직접 인증
3. Spider 서버 경유 없이 동작 (오프라인 사용 가능)

---

## Prerequisites

- **CB-Spider 서버** 실행 중 (기본 `localhost:1024`)
- **kubectl** 설치 ([Install kubectl](https://kubernetes.io/docs/tasks/tools/))
- **curl** 설치 (Dynamic Token 방식에서 사용)
- **Connection Config** 설정 완료 (CSP credential, region 등)
- CB-Spider **인증 정보** 확인 (`SPIDER_USERNAME`, `SPIDER_PASSWORD`)

---

## Step 1: Cluster 생성

### REST API (curl)

```bash
# Spider 인증 정보
export SPIDER_USERNAME=${SPIDER_USERNAME:-admin}
export SPIDER_PASSWORD=${SPIDER_PASSWORD:-your-password}
export SPIDER_URL="http://localhost:1024/spider"

# Cluster 생성 (AWS EKS 예시)
curl -s -X POST "$SPIDER_URL/cluster" \
  -u $SPIDER_USERNAME:$SPIDER_PASSWORD \
  -H "Content-Type: application/json" \
  -d '{
    "ConnectionName": "aws-connection",
    "ReqInfo": {
      "Name": "my-cluster",
      "Version": "1.31",
      "Network": {
        "VpcIID": {"NameId": "my-vpc"},
        "SubnetIIDs": [{"NameId": "my-subnet"}],
        "SecurityGroupIIDs": [{"NameId": "my-sg"}]
      },
      "NodeGroupList": [{
        "Name": "my-nodegroup",
        "VMSpecName": "t3.medium",
        "RootDiskType": "gp3",
        "RootDiskSize": "20",
        "ImageIID": {"NameId": "ami-xxxxxxxxx"},
        "KeyPairIID": {"NameId": "my-keypair"},
        "DesiredNodeSize": "2",
        "MinNodeSize": "1",
        "MaxNodeSize": "3"
      }]
    }
  }' | jq .
```

### spctl

```bash
export SPIDER_USERNAME=${SPIDER_USERNAME:-admin}
export SPIDER_PASSWORD=${SPIDER_PASSWORD:-your-password}

spctl -u "$SPIDER_USERNAME" -p "$SPIDER_PASSWORD" cluster create -i json -d '{
  "ConnectionName": "aws-connection",
  "ReqInfo": {
    "Name": "my-cluster",
    ...
  }
}'
```

---

## Step 2: Kubeconfig 추출

클러스터 정보를 조회하면 `AccessInfo.Kubeconfig` 필드에 kubeconfig가 포함되어 있습니다.

### REST API (curl)

```bash
# Cluster 조회
curl -s -X GET "$SPIDER_URL/cluster/my-cluster?ConnectionName=aws-connection" \
  -u $SPIDER_USERNAME:$SPIDER_PASSWORD | jq -r '.AccessInfo.Kubeconfig'
```

### kubeconfig 파일로 저장

```bash
# kubeconfig 추출 후 파일로 저장
curl -s -X GET "$SPIDER_URL/cluster/my-cluster?ConnectionName=aws-connection" \
  -u $SPIDER_USERNAME:$SPIDER_PASSWORD \
  | jq -r '.AccessInfo.Kubeconfig' > ~/.kube/spider-my-cluster.yaml
```

---

## Step 3: Kubeconfig 구조 이해

CSP에 따라 두 가지 구조의 kubeconfig가 제공됩니다.

### 3-A. Dynamic Token 방식 (AWS EKS, GCP GKE)

kubeconfig의 `users` 섹션에 `exec` 블록이 포함되어 있으며,
`kubectl` 실행 시 `curl`로 Spider Token API를 호출하여 토큰을 자동 갱신합니다.

```yaml
apiVersion: v1
kind: Config
clusters:
- cluster:
    server: https://<K8s-API-Server-Endpoint>
    certificate-authority-data: <Base64-encoded-CA-cert>
  name: my-cluster
contexts:
- context:
    cluster: my-cluster
    user: aws-dynamic-token     # 또는 gcp-dynamic-token
  name: my-cluster
current-context: my-cluster
users:
- name: aws-dynamic-token
  user:
    exec:
      apiVersion: client.authentication.k8s.io/v1
      interactiveMode: Never
      command: curl
      args:
      - -s
      - -u
      - "admin:your-password"                    # Spider Basic Auth 인증
      - "http://localhost:1024/spider/cluster/my-cluster/token?ConnectionName=aws-connection"
```

| 항목 | 설명 |
|------|------|
| `exec.command` | `curl`을 사용하여 Spider Token API 호출 |
| `-u` 옵션 | Spider REST API Basic Auth 인증 (`SPIDER_USERNAME:SPIDER_PASSWORD`) |
| Token API URL | `http://<SPIDER_SERVER>/spider/cluster/{Name}/token?ConnectionName={ConnectionName}` |
| 응답 형식 | `ExecCredential` (kubectl이 이해하는 표준 형식) |
| 토큰 갱신 | kubectl이 실행할 때마다 자동으로 새 토큰 획득 |

> ⚠️ **주의**: Dynamic Token 방식은 kubectl 실행 시 Spider 서버에 접근 가능해야 합니다.
> Spider 서버가 중단되면 kubectl 인증이 실패합니다.

### 3-B. Static Embedded 방식 (Azure, Alibaba, Tencent, IBM, NCP, NHN Cloud)

CSP가 제공하는 kubeconfig에 인증 정보(인증서, 토큰 등)가 직접 포함되어 있어
Spider 서버 없이도 kubectl을 사용할 수 있습니다.

```yaml
# Azure AKS 예시 (client-certificate 방식)
apiVersion: v1
kind: Config
clusters:
- cluster:
    server: https://<AKS-API-Server-Endpoint>
    certificate-authority-data: <Base64-encoded-CA-cert>
  name: my-aks-cluster
contexts:
- context:
    cluster: my-aks-cluster
    user: clusterAdmin_myResourceGroup_my-aks-cluster
  name: my-aks-cluster
current-context: my-aks-cluster
users:
- name: clusterAdmin_myResourceGroup_my-aks-cluster
  user:
    client-certificate-data: <Base64-encoded-client-cert>   # 인증서 직접 포함
    client-key-data: <Base64-encoded-client-key>             # 인증 키 직접 포함
```

| 항목 | 설명 |
|------|------|
| 인증 방식 | CSP별로 다름 (인증서, 토큰, API Key 등이 직접 내장) |
| Spider 의존성 | 없음 — kubeconfig 추출 후 Spider 서버 없이 독립 사용 가능 |
| 토큰 갱신 | 자동 갱신 없음 — CSP별 인증 정보의 유효기간에 따름 |
| 재발급 | 인증 정보가 만료되면 Spider에서 Cluster를 다시 조회하여 kubeconfig 재추출 필요 |

---

## Step 4: kubectl 사용

### 방법 1: `--kubeconfig` 플래그

```bash
kubectl --kubeconfig ~/.kube/spider-my-cluster.yaml get nodes
kubectl --kubeconfig ~/.kube/spider-my-cluster.yaml get pods -A
kubectl --kubeconfig ~/.kube/spider-my-cluster.yaml get namespaces
```

### 방법 2: `KUBECONFIG` 환경변수

```bash
export KUBECONFIG=~/.kube/spider-my-cluster.yaml

kubectl get nodes
kubectl get pods -A
kubectl get services -A
kubectl cluster-info
```

### 방법 3: 기본 kubeconfig에 병합

```bash
# 기존 kubeconfig 백업
cp ~/.kube/config ~/.kube/config.bak

# 병합
KUBECONFIG=~/.kube/config:~/.kube/spider-my-cluster.yaml kubectl config view --flatten > ~/.kube/config.merged
mv ~/.kube/config.merged ~/.kube/config

# context 전환
kubectl config get-contexts
kubectl config use-context my-cluster
kubectl get nodes
```

---

## Step 5: 사용 예시

```bash
export KUBECONFIG=~/.kube/spider-my-cluster.yaml

# 노드 확인
$ kubectl get nodes
NAME                              STATUS   ROLES    AGE   VERSION
ip-10-0-1-100.ec2.internal       Ready    <none>   10m   v1.31.2
ip-10-0-1-101.ec2.internal       Ready    <none>   10m   v1.31.2

# Pod 배포
$ kubectl create deployment nginx --image=nginx --replicas=2
deployment.apps/nginx created

$ kubectl get pods
NAME                     READY   STATUS    RESTARTS   AGE
nginx-7c5ddbdf54-abc12   1/1     Running   0          30s
nginx-7c5ddbdf54-def34   1/1     Running   0          30s

# Service 노출
$ kubectl expose deployment nginx --port=80 --type=LoadBalancer
service/nginx exposed

$ kubectl get svc nginx
NAME    TYPE           CLUSTER-IP    EXTERNAL-IP     PORT(S)        AGE
nginx   LoadBalancer   172.20.1.10   a1b2c3d4e5...   80:31234/TCP   60s
```

---

## Environment Variables

### Dynamic Token 방식 전용 (AWS, GCP)

CB-Spider 서버에서 Dynamic Token kubeconfig 생성 시 사용하는 환경변수입니다.
Static Embedded 방식의 CSP에는 해당하지 않습니다.

| 환경변수 | 설명 | 기본값 |
|----------|------|--------|
| `SERVER_ADDRESS` | Spider 서버 주소 (kubeconfig의 Token API URL에 반영) | `localhost:1024` |
| `SPIDER_USERNAME` | Spider REST API 인증 사용자명 (kubeconfig의 curl `-u`에 반영) | `admin` |
| `SPIDER_PASSWORD` | Spider REST API 인증 비밀번호 (kubeconfig의 curl `-u`에 반영) | `your-password` |

### SERVER_ADDRESS 설정 예시

```bash
# 기본값 (로컬 환경)
# unset SERVER_ADDRESS → localhost:1024

# 외부 IP 지정
export SERVER_ADDRESS="10.0.1.50:1024"

# 다른 포트 사용
export SERVER_ADDRESS=":3000"        # → localhost:3000

# K8s 환경 (NodePort)
export SERVER_ADDRESS="1.2.3.4:31024"
```

> ⚠️ **중요**: Spider 서버가 외부에서 접근 가능한 환경이라면, 반드시 `SERVER_ADDRESS`를
> 외부에서 접근 가능한 주소로 설정해야 합니다. 그래야 kubeconfig의 Token API URL이
> 올바르게 생성됩니다.

---

## Troubleshooting

### 공통

#### 1. `Unable to connect to the server`
- K8s API 서버 엔드포인트에 네트워크 접근이 가능한지 확인
- Security Group에서 443 포트가 열려 있는지 확인

### Dynamic Token 방식 (AWS, GCP)

#### 2. `error: You must be logged in to the server (Unauthorized)`
- Token API 호출이 정상인지 수동 확인:
  ```bash
  curl -s -u admin:your-password \
    "http://localhost:1024/spider/cluster/my-cluster/token?ConnectionName=aws-connection"
  ```
- 응답에 `token` 필드가 포함되어야 합니다:
  ```json
  {
    "apiVersion": "client.authentication.k8s.io/v1",
    "kind": "ExecCredential",
    "status": { "token": "k8s-aws-v1.aHR0cHM6Ly9zdHMuYXA..." }
  }
  ```

#### 3. `error: exec plugin: invalid apiVersion "client.authentication.k8s.io/v1"`
- kubectl 버전이 너무 낮을 수 있습니다. v1.24+ 이상을 사용하세요.

#### 4. Spider 서버 주소가 `localhost:1024`인데 원격에서 접근 불가
- Spider 서버의 `SERVER_ADDRESS` 환경변수를 외부 접근 가능한 주소로 설정 후 재시작:
  ```bash
  export SERVER_ADDRESS="<외부IP>:1024"
  ```

#### 5. `401 Unauthorized` (Spider API)
- kubeconfig 내 `-u` 옵션의 인증 정보가 Spider 서버의 `SPIDER_USERNAME`/`SPIDER_PASSWORD`와 일치하는지 확인
- Spider 서버에서 비밀번호를 변경한 경우, kubeconfig를 다시 추출해야 합니다:
  ```bash
  curl -s -X GET "$SPIDER_URL/cluster/my-cluster?ConnectionName=aws-connection" \
    -u $SPIDER_USERNAME:$SPIDER_PASSWORD \
    | jq -r '.AccessInfo.Kubeconfig' > ~/.kube/spider-my-cluster.yaml
  ```

#### 6. kubeconfig 인증 정보 수동 변경
- Spider 서버 비밀번호 변경 후, 기존 kubeconfig를 재발급 없이 수정하려면:
  ```bash
  # kubeconfig 파일 내 -u 옵션의 인증 정보를 직접 수정
  sed -i '' 's/-u "old_user:old_pass"/-u "new_user:new_pass"/g' ~/.kube/spider-my-cluster.yaml
  ```

### Static Embedded 방식 (Azure, Alibaba, Tencent, IBM, NCP, NHN Cloud)

#### 7. 인증 정보 만료
- Static Embedded kubeconfig에 포함된 인증서 또는 토큰이 만료될 수 있습니다.
- Spider에서 Cluster를 다시 조회하여 kubeconfig를 재추출하면 새로운 인증 정보를 받을 수 있습니다:
  ```bash
  curl -s -X GET "$SPIDER_URL/cluster/my-cluster?ConnectionName=azure-connection" \
    -u $SPIDER_USERNAME:$SPIDER_PASSWORD \
    | jq -r '.AccessInfo.Kubeconfig' > ~/.kube/spider-my-cluster.yaml
  ```

#### 8. `Kubeconfig is not ready yet!`
- 일부 CSP(NHN Cloud 등)에서 클러스터 생성 직후 kubeconfig가 준비되지 않을 수 있습니다.
- 잠시 후 다시 Cluster를 조회하면 kubeconfig가 생성됩니다.

---

## Security Notes

- ⚠️ kubeconfig 파일에는 민감한 인증 정보가 포함됩니다:
  - **Dynamic Token 방식**: Spider 인증 정보(`-u "username:password"`)
  - **Static Embedded 방식**: K8s 접근 인증서, 토큰, API Key 등
- 파일 권한을 적절히 설정하세요:
  ```bash
  chmod 600 ~/.kube/spider-my-cluster.yaml
  ```
- kubeconfig 파일을 Git 등 버전 관리 시스템에 커밋하지 마세요.
