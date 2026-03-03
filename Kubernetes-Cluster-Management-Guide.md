# Kubernetes Cluster Management Guide

> **Language**: [English](#) | [한국어](Kubernetes-Cluster-Management-Guide(KR))

### 1. CB-Spider Kubernetes Cluster Overview
- CB-Spider provides Cluster (Kubernetes Cluster) management functionality
  - Allows unified control of managed Kubernetes services provided by connected Cloud Service Providers (CSPs).
- CB-Spider users (infrastructure administrators or service developers) who need Kubernetes can, as shown in the diagram:
  - ① Request Kubernetes instance creation on the desired cloud using the same CB-Spider interface
  - ② User requests are processed through Spider's target driver
    - Calling the target cloud's API to create a managed Kubernetes instance in the target cloud.
  - ③ Users can deploy and manage workloads using rich Kubernetes interfaces such as K8S CLI (kubectl) or APIs
    - Users can also conveniently utilize the created Kubernetes features by integrating with Kubernetes IDEs such as [OpenLens](https://github.com/MuhammedKalkan/OpenLens), [Headlamp](https://headlamp.dev/), and [Kubesphere](https://kubesphere.io/).

<p align="center">
<img width=700 src="https://user-images.githubusercontent.com/46367962/182148915-9fb924eb-182d-4b8f-be0c-9fa5a115435a.png">
<br>
<br>
<b>[CB-Spider Kubernetes Cluster Overview]</b>
</p>

<br>

### 2. CB-Spider Kubernetes Cluster Components

<br>

- A Kubernetes instance created by a user is called a Cluster, as shown in the diagram.
- A Cluster consists mainly of Control Plane, Node Group, Addons, and Endpoint.


<p align="center">
<img width=650 src="https://user-images.githubusercontent.com/46367962/182173976-f92e3e80-ffe1-4264-afde-af133e7eecc3.png">
<br>
<br>
<b>[CB-Spider Kubernetes Cluster Components]</b>
</p>

<br>

- Details of each component are as follows: 
    #### (1) Control Plane
      - The control plane is a collection of components that serve as the master responsible for the overall operation and execution of the Cluster.
      - In the case of managed Kubernetes, the control plane is managed by the CSP's Cloud platform (CloudOS),
      - CSP users (= CB-Spider users) cannot check the status or control it.
      - For reference, the Control Plane consists of kube-apiserver, etcd, kube-scheduler, kube-controller-manager, Cloud Controller Manager, etc.

    #### (2) Node Group
      - One node group consists of VMs created with the same image and specifications.
      - One Cluster can contain multiple node groups of different types.
      - This heterogeneous node group configuration enables execution settings for various types of workloads in one Cluster.
      - For reference, a Node (= VM) includes kubelet, kube-proxy, and Container runtime for collaboration with the control plane and actual Pod execution processing.

    #### (3) Addons
      - Addons are components such as CNI, DNS, and Container Resource Monitoring
      - That provide cluster-level functionality.
      - Various addons exist and can be selectively configured and utilized.


    #### (4) Endpoint
      - Provides a URL for external access to the Cluster.

<br>

### 3. CB-Spider Kubernetes Cluster Types
- There are two types based on the order of Cluster creation and NodeGroup addition:
- #### (1) Type-I: Add/Remove NodeGroup separately after Cluster creation
  - **Target CSPs: AWS, Alibaba, Tencent, etc.**
- #### (2) Type-II: Create Cluster with at least 1 NodeGroup initially, then add/remove NodeGroups
  - **Target CSPs: Azure, GCP, IBM, NHN, NCP, etc.**

<br>

- Reference: CSP-specific characteristics and constraints
  - https://docs.google.com/spreadsheets/d/1mPmfnfmyszYimVzplZMzsqO3WsBmOdes/edit#gid=1299745060
  - Reference: List of images selectable as Node Group OS
    - ###### AWS: `Temporary` guide for setting Image when creating NodeGroup (Ref: [PR 1651](https://github.com/cloud-barista/cb-spider/pull/1651#issuecomment-3882778756))
      - (1) Not set: Automatically set to Default AMI Type(`AL2023_x86_64_STANDARD`) ------- Recommended for non-GPU
      - (2) Set Image mappable to AMI Type from Public AMI (temporary) ------------------------- Temporarily recommended for GPU environments
        - Automatically changed/deployed to EKS-optimized AMI after outputting warn log
        - Current mappable AMI Type list (static list)

			<details>
			<summary>AMI Type List</summary>

			- AL2023_x86_64_STANDARD  
			- AL2023_ARM_64_STANDARD  
			- BOTTLEROCKET_ARM_64  
			- BOTTLEROCKET_x86_64  
			- BOTTLEROCKET_ARM_64_NVIDIA  
			- BOTTLEROCKET_x86_64_NVIDIA  
			- WINDOWS_CORE_2019_x86_64  
			- WINDOWS_FULL_2019_x86_64  
			- WINDOWS_CORE_2022_x86_64  
			- WINDOWS_FULL_2022_x86_64  

			</details>

    - Tencent: Set ImageId from `OS Name` in the following list
      - https://www.tencentcloud.com/document/product/457/46750

<br>

### 4. CB-Spider Kubernetes Cluster Availability

- Provided features: Cluster creation/deletion, NodeGroup addition/removal, Kubeconfig provision (kubectl available)
- Features requiring verification: AutoScaling configuration change, Upgrade (supported by all or some CSPs, full verification required)
- Future consideration: Addons (not implemented)

#### [Supported CSPs and Notes]

| CSP | Notes |
|:---:|:----------|
| **AWS** | • Type-I Cluster (add NodeGroup separately) <br> • 2 or more Subnets in different Zones required <br> • Cluster Role, NodeGroup Role automatically created |
| **Azure** | • Type-II Cluster (at least 1 NodeGroup required) <br> • Subnet CIDR 333 Addresses or more (e.g., `/23` or higher recommended) <br> • Related Role configuration required |
| **GCP** | • Type-II Cluster (at least 1 NodeGroup required) <br> • gcloud and gke-gcloud-auth-plugin required (for external access) <br> • Provided version varies by Region |
| **Alibaba** | • Type-I Cluster (add NodeGroup separately) |
| **Tencent** | • Type-I Cluster (add NodeGroup separately) <br> • Related Role configuration required <br> • Select image from specified OS Name list |
| **NHN** | • Type-II Cluster (at least 1 NodeGroup required) |
| **NCP** | • Type-II Cluster (at least 1 NodeGroup required) |
| **IBM** | • Type-II Cluster (at least 1 NodeGroup required) |

<br>

### 5. CB-Spider Kubernetes Cluster API and Information Specification

- Users receive Cluster information in JSON format using the following [CB-Spider REST API](https://cloud-barista.github.io/api/?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/master/api/swagger.yaml#/%5BCluster%20Management%5D).

#### 5.1 Kubernetes Cluster Management API

```
# Cluster creation and retrieval
POST   /spider/cluster                      - Create Cluster
GET    /spider/cluster                      - List Clusters
GET    /spider/cluster/{Name}               - Get Cluster
DELETE /spider/cluster/{Name}               - Delete Cluster

# Cluster registration/unregistration (existing CSP Cluster integration)
POST   /spider/regcluster                   - Register Cluster
DELETE /spider/regcluster/{Name}            - Unregister Cluster
POST   /spider/getclusterowner              - Get Cluster Owner VPC

# NodeGroup management
POST   /spider/cluster/{Name}/nodegroup     - Add NodeGroup
DELETE /spider/cluster/{Name}/nodegroup/{NodeGroupName} - Remove NodeGroup

# NodeGroup AutoScaling management
PUT    /spider/cluster/{Name}/nodegroup/{NodeGroupName}/onautoscaling   - Set NodeGroup AutoScaling
PUT    /spider/cluster/{Name}/nodegroup/{NodeGroupName}/autoscalesize   - Change NodeGroup Scaling

# Cluster Upgrade
PUT    /spider/cluster/{Name}/upgrade       - Upgrade Cluster

# Cluster list retrieval (all)
GET    /spider/allcluster                   - List All Clusters (CB-Spider + CSP)
GET    /spider/allclusterinfo               - List All Cluster Info

# Cluster statistics
GET    /spider/countcluster                 - Count All Clusters
GET    /spider/countcluster/{ConnectionName} - Count Clusters by Connection

# Cluster Token (for kubectl authentication)
GET    /spider/cluster/{Name}/token         - Get Cluster Token

# Direct CSP Cluster deletion
DELETE /spider/cspcluster/{Id}              - Delete CSP Cluster
```

#### 5.2 Information Specification

- **Cluster Information (ClusterInfo)**

| Field | Description | Example |
|------|------|------|
| IId | Cluster identifier information (NameId, SystemId) | ● {Name: "cluster-01", SystemId: "cluster-1234abcd"} |
| Version | Kubernetes version | ● "1.30", "1.29", "1.28" |
| Network | Network information | ● See NetworkInfo below |
| NodeGroupList | NodeGroup list | ● See NodeGroupInfo array below |
| AccessInfo | Cluster access information | ● See AccessInfo below |
| Addons | Addon information | ● See AddonsInfo below |
| Status | Cluster status | ● "Creating", "Active", "Inactive", "Updating", "Deleting" |
| CreatedTime | Cluster creation time | ● "2024-03-03T12:34:56Z" |
| KeyValueList | Additional information provided by CSP | ● [{Key: "Platform", Value: "eks"}] |

- **Network Information (NetworkInfo)**

| Field | Description | Example |
|------|------|------|
| VpcIID | VPC identifier where Cluster belongs | ● {Name: "vpc-01", SystemId: "vpc-5678efgh"} |
| SubnetIIDs | Subnet identifier list | ● [{Name: "subnet-01", SystemId: "subnet-1234"}] |
| SecurityGroupIIDs | Security Group identifier list | ● [{Name: "sg-01", SystemId: "sg-5678"}] |
| KeyValueList | Additional network information provided by CSP | ● [{Key: "NetworkType", Value: "VPC-Native"}] |

- **NodeGroup Information (NodeGroupInfo)**

| Field | Description | Example |
|------|------|------|
| IId | NodeGroup identifier information | ● {Name: "ng-01", SystemId: "ng-1234abcd"} |
| ImageIID | Node VM image identifier | ● {Name: "ubuntu-22.04", SystemId: "ami-1234"} |
| VMSpecName | Node VM specification | ● "t3.medium", "Standard_D2s_v3" |
| RootDiskType | Root Disk type | ● "SSD(gp2)", "Premium SSD" |
| RootDiskSize | Root Disk size (GB) | ● "50", "100" |
| KeyPairIID | SSH KeyPair identifier | ● {Name: "keypair-01", SystemId: "key-1234"} |
| OnAutoScaling | AutoScaling enabled | ● true, false |
| DesiredNodeSize | Desired node count | ● 2, 3, 5 |
| MinNodeSize | Minimum node count | ● 1, 2 |
| MaxNodeSize | Maximum node count | ● 3, 5, 10 |
| Status | NodeGroup status | ● "Creating", "Active", "Inactive", "Updating", "Deleting" |
| Nodes | Node(VM) identifier list | ● [{SystemId: "i-1234"}, {SystemId: "i-5678"}] |
| KeyValueList | Additional information provided by CSP | ● [{Key: "ScalingConfig", Value: "Enabled"}] |

- **AccessInfo Information**

| Field | Description | Example |
|------|------|------|
| Endpoint | Cluster API Server Endpoint URL | ● "https://1234.gr7.us-east-1.eks.amazonaws.com" |
| Kubeconfig | Kubeconfig content for kubectl access | ● "apiVersion: v1\nclusters:\n..." |

- **AddonsInfo Information**

| Field | Description | Example |
|------|------|------|
| KeyValueList | Addon information list | ● [{Key: "CNI", Value: "aws-vpc-cni"}] |

<br>

### 6. CB-Spider Kubernetes Cluster API and Information Examples

#### 6.1 Cluster Creation Example - Type-I (Excluding NodeGroup)

- API call example for creating a Cluster without NodeGroup on Type-I CSPs such as AWS, Alibaba, Tencent:

```bash
curl -sX POST http://localhost:1024/spider/cluster \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "IDTransformMode": "ON",
    "ReqInfo": {
      "Name": "cluster-01",
      "Version": "1.30",
      "VPCName": "vpc-01",
      "SubnetNames": ["subnet-01", "subnet-02"],
      "SecurityGroupNames": ["sg-01"]
    }
  }' | jq
```

**Response Example:**

```json
{
  "IId": {
    "NameId": "cluster-01",
    "SystemId": "arn:aws:eks:us-east-1:123456789012:cluster/cluster-01"
  },
  "Version": "1.30",
  "Network": {
    "VpcIID": {
      "NameId": "vpc-01",
      "SystemId": "vpc-0a1b2c3d4e5f67890"
    },
    "SubnetIIDs": [
      {
        "NameId": "subnet-01",
        "SystemId": "subnet-1234567890abcdef0"
      },
      {
        "NameId": "subnet-02",
        "SystemId": "subnet-0fedcba9876543210"
      }
    ],
    "SecurityGroupIIDs": [
      {
        "NameId": "sg-01",
        "SystemId": "sg-0a1b2c3d4e5f67890"
      }
    ],
    "KeyValueList": []
  },
  "NodeGroupList": [],
  "AccessInfo": {
    "Endpoint": "https://1234ABCD5678EFGH.gr7.us-east-1.eks.amazonaws.com",
    "Kubeconfig": "apiVersion: v1\nclusters:\n- cluster:\n    certificate-authority-data: LS0tLS1CRU...\n    server: https://1234ABCD5678EFGH.gr7.us-east-1.eks.amazonaws.com\n  name: cluster-01\ncontexts:\n- context:\n    cluster: cluster-01\n    user: cluster-01-user\n  name: cluster-01-context\ncurrent-context: cluster-01-context\nkind: Config\npreferences: {}\nusers:\n- name: cluster-01-user\n  user:\n    exec:\n      apiVersion: client.authentication.k8s.io/v1\n      command: /spider/cluster/cluster-01/token\n      args:\n      - --ConnectionName=aws-config01\n"
  },
  "Addons": {
    "KeyValueList": []
  },
  "Status": "Creating",
  "CreatedTime": "2024-03-03T12:34:56Z",
  "KeyValueList": []
}
```

#### 6.2 Cluster Creation Example - Type-II (Including NodeGroup)

- API call example for creating a Cluster with NodeGroup on Type-II CSPs such as Azure, GCP, IBM, NHN:

```bash
curl -sX POST http://localhost:1024/spider/cluster \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "azure-config01",
    "IDTransformMode": "ON",
    "ReqInfo": {
      "Name": "cluster-01",
      "Version": "1.29",
      "VPCName": "vpc-01",
      "SubnetNames": ["subnet-01"],
      "SecurityGroupNames": ["sg-01"],
      "NodeGroupList": [
        {
          "Name": "nodegroup-01",
          "ImageName": "ubuntu-22.04",
          "VMSpecName": "Standard_D2s_v3",
          "RootDiskType": "Premium_LRS",
          "RootDiskSize": "50",
          "KeyPairName": "keypair-01",
          "OnAutoScaling": "true",
          "DesiredNodeSize": "2",
          "MinNodeSize": "1",
          "MaxNodeSize": "3"
        }
      ]
    }
  }' | jq
```

**Response Example:**

```json
{
  "IId": {
    "NameId": "cluster-01",
    "SystemId": "/subscriptions/12345678-1234-1234-1234-123456789012/resourceGroups/rg-01/providers/Microsoft.ContainerService/managedClusters/cluster-01"
  },
  "Version": "1.29",
  "Network": {
    "VpcIID": {
      "NameId": "vpc-01",
      "SystemId": "/subscriptions/12345678-1234-1234-1234-123456789012/resourceGroups/rg-01/providers/Microsoft.Network/virtualNetworks/vpc-01"
    },
    "SubnetIIDs": [
      {
        "NameId": "subnet-01",
        "SystemId": "/subscriptions/12345678-1234-1234-1234-123456789012/resourceGroups/rg-01/providers/Microsoft.Network/virtualNetworks/vpc-01/subnets/subnet-01"
      }
    ],
    "SecurityGroupIIDs": [
      {
        "NameId": "sg-01",
        "SystemId": "/subscriptions/12345678-1234-1234-1234-123456789012/resourceGroups/rg-01/providers/Microsoft.Network/networkSecurityGroups/sg-01"
      }
    ],
    "KeyValueList": []
  },
  "NodeGroupList": [
    {
      "IId": {
        "NameId": "nodegroup-01",
        "SystemId": "nodegroup-01"
      },
      "ImageIID": {
        "NameId": "ubuntu-22.04",
        "SystemId": "Canonical:0001-com-ubuntu-server-jammy:22_04-lts:latest"
      },
      "VMSpecName": "Standard_D2s_v3",
      "RootDiskType": "Premium_LRS",
      "RootDiskSize": "50",
      "KeyPairIID": {
        "NameId": "keypair-01",
        "SystemId": "keypair-01"
      },
      "OnAutoScaling": true,
      "DesiredNodeSize": 2,
      "MinNodeSize": 1,
      "MaxNodeSize": 3,
      "Status": "Creating",
      "Nodes": [],
      "KeyValueList": []
    }
  ],
  "AccessInfo": {
    "Endpoint": "https://cluster-01-rg-01-12345-abcdef12.hcp.koreacentral.azmk8s.io:443",
    "Kubeconfig": "apiVersion: v1\nclusters:\n- cluster:\n    certificate-authority-data: LS0tLS1CRU...\n    server: https://cluster-01-rg-01-12345-abcdef12.hcp.koreacentral.azmk8s.io:443\n  name: cluster-01\n..."
  },
  "Addons": {
    "KeyValueList": []
  },
  "Status": "Creating",
  "CreatedTime": "2024-03-03T12:34:56Z",
  "KeyValueList": []
}
```

#### 6.3 Cluster List Retrieval Example

- API call example for retrieving a list of registered Clusters:

```bash
curl -sX GET 'http://localhost:1024/spider/cluster?ConnectionName=aws-config01' | jq
```

**Response Example:**

```json
{
  "cluster": [
    {
      "IId": {
        "NameId": "cluster-01",
        "SystemId": "arn:aws:eks:us-east-1:123456789012:cluster/cluster-01"
      },
      "Version": "1.30",
      "Network": {
        "VpcIID": {
          "NameId": "vpc-01",
          "SystemId": "vpc-0a1b2c3d4e5f67890"
        },
        "SubnetIIDs": [
          {
            "NameId": "subnet-01",
            "SystemId": "subnet-1234567890abcdef0"
          },
          {
            "NameId": "subnet-02",
            "SystemId": "subnet-0fedcba9876543210"
          }
        ],
        "SecurityGroupIIDs": [
          {
            "NameId": "sg-01",
            "SystemId": "sg-0a1b2c3d4e5f67890"
          }
        ],
        "KeyValueList": []
      },
      "NodeGroupList": [
        {
          "IId": {
            "NameId": "nodegroup-01",
            "SystemId": "arn:aws:eks:us-east-1:123456789012:nodegroup/cluster-01/nodegroup-01/abc12345-6789-0123-4567-89abcdef0123"
          },
          "ImageIID": {
            "NameId": "",
            "SystemId": "AL2023_x86_64_STANDARD"
          },
          "VMSpecName": "t3.medium",
          "RootDiskType": "gp3",
          "RootDiskSize": "50",
          "KeyPairIID": {
            "NameId": "keypair-01",
            "SystemId": "keypair-01"
          },
          "OnAutoScaling": true,
          "DesiredNodeSize": 2,
          "MinNodeSize": 1,
          "MaxNodeSize": 3,
          "Status": "Active",
          "Nodes": [
            {
              "NameId": "",
              "SystemId": "i-0a1b2c3d4e5f67890"
            },
            {
              "NameId": "",
              "SystemId": "i-1b2c3d4e5f6789012"
            }
          ],
          "KeyValueList": []
        }
      ],
      "AccessInfo": {
        "Endpoint": "https://1234ABCD5678EFGH.gr7.us-east-1.eks.amazonaws.com",
        "Kubeconfig": "apiVersion: v1\nclusters:\n..."
      },
      "Addons": {
        "KeyValueList": []
      },
      "Status": "Active",
      "CreatedTime": "2024-03-03T12:34:56Z",
      "KeyValueList": []
    }
  ]
}
```

#### 6.4 Cluster Detail Retrieval Example

- API call example for retrieving detailed information of a specific Cluster:

```bash
curl -sX GET 'http://localhost:1024/spider/cluster/cluster-01?ConnectionName=aws-config01' | jq
```

**Response result is the same as individual Cluster information in 6.3**

#### 6.5 kubectl Integration Using Kubeconfig

- After creating a Cluster, you can access it using kubectl with the Kubeconfig.
- CB-Spider provides CB-Spider credential-based Kubeconfig by default and also supports Native Kubeconfig using CSP native plugins.
- For detailed instructions on using Kubeconfig, please refer to [CB-Spider Kubeconfig Usage Guide](https://github.com/cloud-barista/cb-spider/wiki/Guide-to-Using-kubectl-with-CB%E2%80%90Spider-Kubeconfig).

**Native Kubeconfig Retrieval Example:**

```bash
curl -sX GET 'http://localhost:1024/spider/cluster/cluster-01?ConnectionName=aws-config01&KubeconfigType=native' | jq
```

#### 6.6 NodeGroup Addition Example

- API call example for adding a new NodeGroup to an existing Cluster:

```bash
curl -sX POST http://localhost:1024/spider/cluster/cluster-01/nodegroup \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "IDTransformMode": "ON",
    "ReqInfo": {
      "Name": "nodegroup-02",
      "ImageName": "",
      "VMSpecName": "t3.large",
      "RootDiskType": "gp3",
      "RootDiskSize": "100",
      "KeyPairName": "keypair-01",
      "OnAutoScaling": "true",
      "DesiredNodeSize": "3",
      "MinNodeSize": "2",
      "MaxNodeSize": "5"
    }
  }' | jq
```

**Response Example:**

```json
{
  "IId": {
    "NameId": "cluster-01",
    "SystemId": "arn:aws:eks:us-east-1:123456789012:cluster/cluster-01"
  },
  "Version": "1.30",
  "NodeGroupList": [
    {
      "IId": {
        "NameId": "nodegroup-01",
        "SystemId": "arn:aws:eks:us-east-1:123456789012:nodegroup/cluster-01/nodegroup-01/abc12345-6789-0123-4567-89abcdef0123"
      },
      "VMSpecName": "t3.medium",
      "OnAutoScaling": true,
      "DesiredNodeSize": 2,
      "MinNodeSize": 1,
      "MaxNodeSize": 3,
      "Status": "Active",
      "Nodes": [
        {
          "NameId": "",
          "SystemId": "i-0a1b2c3d4e5f67890"
        },
        {
          "NameId": "",
          "SystemId": "i-1b2c3d4e5f6789012"
        }
      ],
      "KeyValueList": []
    },
    {
      "IId": {
        "NameId": "nodegroup-02",
        "SystemId": "arn:aws:eks:us-east-1:123456789012:nodegroup/cluster-01/nodegroup-02/def45678-9012-3456-7890-12345678abcd"
      },
      "VMSpecName": "t3.large",
      "RootDiskType": "gp3",
      "RootDiskSize": "100",
      "OnAutoScaling": true,
      "DesiredNodeSize": 3,
      "MinNodeSize": 2,
      "MaxNodeSize": 5,
      "Status": "Creating",
      "Nodes": [],
      "KeyValueList": []
    }
  ],
  ...
}
```

#### 6.7 NodeGroup AutoScaling Configuration Change Example

- API call example for enabling/disabling AutoScaling of a NodeGroup:

```bash
curl -sX PUT http://localhost:1024/spider/cluster/cluster-01/nodegroup/nodegroup-01/onautoscaling \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "ReqInfo": {
      "OnAutoScaling": "false"
    }
  }' | jq
```

**Response Example:**

```json
{
  "Result": "true"
}
```

#### 6.8 NodeGroup Scaling Change Example

- API call example for changing the node size of a NodeGroup:

```bash
curl -sX PUT http://localhost:1024/spider/cluster/cluster-01/nodegroup/nodegroup-01/autoscalesize \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "ReqInfo": {
      "DesiredNodeSize": "4",
      "MinNodeSize": "2",
      "MaxNodeSize": "6"
    }
  }' | jq
```

**Response Example:**

```json
{
  "IId": {
    "NameId": "nodegroup-01",
    "SystemId": "arn:aws:eks:us-east-1:123456789012:nodegroup/cluster-01/nodegroup-01/abc12345-6789-0123-4567-89abcdef0123"
  },
  "VMSpecName": "t3.medium",
  "OnAutoScaling": true,
  "DesiredNodeSize": 4,
  "MinNodeSize": 2,
  "MaxNodeSize": 6,
  "Status": "Updating",
  "Nodes": [
    {
      "NameId": "",
      "SystemId": "i-0a1b2c3d4e5f67890"
    },
    {
      "NameId": "",
      "SystemId": "i-1b2c3d4e5f6789012"
    }
  ],
  "KeyValueList": []
}
```

#### 6.9 NodeGroup Removal Example

- API call example for removing a NodeGroup from a Cluster:

```bash
curl -sX DELETE 'http://localhost:1024/spider/cluster/cluster-01/nodegroup/nodegroup-02' \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01"
  }' | jq
```

**Response Example:**

```json
{
  "Result": "true"
}
```

#### 6.10 Cluster Version Upgrade Example

- API call example for upgrading the Kubernetes version of a Cluster:

```bash
curl -sX PUT http://localhost:1024/spider/cluster/cluster-01/upgrade \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "ReqInfo": {
      "Version": "1.31"
    }
  }' | jq
```

**Response Example:**

```json
{
  "IId": {
    "NameId": "cluster-01",
    "SystemId": "arn:aws:eks:us-east-1:123456789012:cluster/cluster-01"
  },
  "Version": "1.31",
  "Status": "Updating",
  ...
}
```

#### 6.11 Cluster Deletion Example

- API call example for deleting a Cluster:

```bash
curl -sX DELETE 'http://localhost:1024/spider/cluster/cluster-01' \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01"
  }' | jq
```

**Response Example:**

```json
{
  "Result": "true"
}
```

#### 6.12 Force Deletion Example

- API call example for forcibly deleting a Cluster (deletes even with NodeGroups):

```bash
curl -sX DELETE 'http://localhost:1024/spider/cluster/cluster-01?force=true' \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01"
  }' | jq
```

#### 6.13 Cluster Token Retrieval Example

- API call example for retrieving a Token for kubectl exec credential:

```bash
curl -sX GET 'http://localhost:1024/spider/cluster/cluster-01/token?ConnectionName=aws-config01' | jq
```

**Response Example:**

```json
{
  "apiVersion": "client.authentication.k8s.io/v1",
  "kind": "ExecCredential",
  "status": {
    "token": "k8s-aws-v1.aHR0cHM6Ly9zdHMuYXAtbm9ydGhlYXN0LTIuYW1hem9uYXdzLmNvbS8_QWN0aW9uPUdldENhbGxlcklkZW50aXR5JlZlcnNpb249MjAxMS0wNi0xNSZYLUFtei1B..."
  }
}
```

<br>

### 7. Precautions and Constraints

#### 7.1 Precautions for Cluster Creation

- **Prerequisite Resources**: VPC, Subnet, Security Group must be pre-created
- **Cluster Type Classification**:
  - **Type-I (AWS, Alibaba, Tencent)**: Add NodeGroup separately after Cluster creation
  - **Type-II (Azure, GCP, IBM, NHN, NCP)**: At least 1 NodeGroup required when creating Cluster
- **Subnet Requirements**:
  - **AWS**: 2 or more Subnets in different Zones required
  - **Azure**: Subnet CIDR must have 333 or more Addresses (e.g., `/24`=256, `/23`=510)
- **Role Configuration**:
  - **AWS**: Cluster Role, NodeGroup Role automatically created
  - **Azure, Tencent**: Related Role configuration required

#### 7.2 Precautions for NodeGroup Management

- **Image Selection**:
  - Some CSPs have limited or no support for image selection
  - AWS: Default AMI Type(`AL2023_x86_64_STANDARD`) automatically set when ImageName is not set
  - Tencent: Selection required from specified OS Name list
- **VMSpec Selection**: Supported VMSpec varies by CSP
- **Disk Configuration**: Supported Disk Type and Size vary by CSP

#### 7.3 Precautions for Cluster Deletion

- **NodeGroup Check**: All NodeGroups must be deleted before Cluster deletion (when force=false)
- **Force Deletion**: Forcibly deletes even with NodeGroups when using force=true option (Caution!)
- **Workload Check**: Check and backup running Pods and workloads before Cluster deletion

#### 7.4 Precautions for Kubeconfig Usage

- CB-Spider provides CB-Spider credential-based Kubeconfig by default and also supports Native Kubeconfig using CSP native plugins.
- For detailed instructions and precautions on using Kubeconfig, please refer to [CB-Spider Kubeconfig Usage Guide](https://github.com/cloud-barista/cb-spider/wiki/Guide-to-Using-kubectl-with-CB%E2%80%90Spider-Kubeconfig).
- **Key Precautions**:
  - CB-Spider server must be running when using CB-Spider credential-based Kubeconfig
  - CSP-specific CLI tools (aws CLI, gcloud, etc.) must be installed and authenticated when using Native Kubeconfig

#### 7.5 Precautions for Version Management

- **Version Format**: Version format varies by CSP
  - AWS: "1.30", "1.29", etc.
  - GCP: "1.29.1-gke.1234567", etc.
  - NHN: "v1.29.3", etc.
- **Version Upgrade**:
  - Upgrade API supported by some CSPs only (full verification required)
  - Major version upgrades may not be supported
  - Separate upgrade may be required for each NodeGroup

#### 7.6 AutoScaling Precautions

- **AutoScaling Configuration**:
  - OnAutoScaling=true: Automatically adjusts node count
  - OnAutoScaling=false: Manually adjusts node count
- **Node Count Condition**: DesiredNodeSize must be between MinNodeSize and MaxNodeSize

#### 7.7 Dynamic Volume Provisioning

You can dynamically provision volumes by creating PersistentVolumeClaim (PVC) in Kubernetes.
The following settings are required for each CSP:

- **GCP, Azure**: Default StorageClass provided, PVC can be created immediately
- **AWS**: No appropriate StorageClass provided, possible by registering default StorageClass ([ebs-sc.yaml](https://github.com/cloud-barista/cb-tumblebug/blob/main/src/testclient/scripts/sequentialFullTest/ebs-sc.yaml))
- **NHN**: No appropriate StorageClass provided, possible by registering default StorageClass ([cinder-sc.yaml](https://github.com/cloud-barista/cb-tumblebug/blob/main/src/testclient/scripts/sequentialFullTest/cinder-sc.yaml))
- **Alibaba**: StorageClass provided, must specify when creating PVC and specify 20GB or more
- **Tencent**: Default StorageClass provided, PVC can be created immediately but must specify 10GB or more

<br>

### 8. References

- [CB-Spider User Guide](https://github.com/cloud-barista/cb-spider/wiki/features-and-usages)
- [CB-Spider REST API Documentation - Cluster Management](https://cloud-barista.github.io/api/?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/master/api/swagger.yaml#/%5BCluster%20Management%5D)
- [CB-Spider AdminWeb Guide](https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-AdminWeb-Guide)
- [CB-Spider Cluster Development and Issue Status](https://docs.google.com/spreadsheets/d/1mPmfnfmyszYimVzplZMzsqO3WsBmOdes/edit#gid=1299745060)
