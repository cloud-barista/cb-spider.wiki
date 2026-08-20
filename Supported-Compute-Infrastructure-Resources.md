- ### Supported Computing Infrastructure Resources
  - **Meta Info**: Region/Zone Info, Quota Info, VM Price Info, VM Image Info, VM Spec Info, DB Spec Info
  - **Basic Resources**: VPC/Subnet, Security Group, VM KeyPair 
  - **VM Infrastructures**: VM, Disk(Block Storage), MyImage(Snapshot), NLB(Network Load Balancer)
  - **Container Infrastructures**: Cluster(Kubernetes Cluster)
  - **Storage Infrastructures**: Object Storage(S3 API Compatible)
  - **Database Infrastructures**: RDBMS(MySQL, MariaDB)
 
- ### Supported Resource Features
  - **Meta Info**

    | Resources \ Features| Create | List | Get | Delete |
    |:---------:|:---------:|:---------:|:---------:|:---------:|
    | Region/Zone Info| - | O | O | - |
    | Quota Info | - | O | O | - |
    | VM Price Info | - | O | O | - |
    | VM Image Info | - | O | O | - |
    | VM Spec Info| - | O | O | - |
    | DB Spec Info| - | O | O | - |

  - **Basic Resources**

    | Resources \ Features| Create | List | Get | Delete |
    |:---------:|:---------:|:---------:|:---------:|:---------:|
    | VPC/Subnet | O | O | O | O |
    | SecurityGroup | O | O | O | O |
    | VM KeyPair | O | O | O | O |

  - **VM Infrastructure**

    | Resources \ Features| Create | List | Get | Delete | Control |
    |:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|
    | VM | O | O | O | O | Suspend -> Resume / Reboot |
    | Disk(Block Storage) | O | O | O | O | Attach / Detach |
    | MyImage | O | O | O | O | Snapshot |
    | NLB | O | O | O | O | AddVMs / RemoveVMs |

    ```
    ※ VM Lifecycle and State Transitions:
      - Start(Create): Creating -> Running
      - Terminate(Delete): Terminating -> Terminated
      - Suspend: Suspending -> Suspended
      - Resume: Resuming -> Running
      - Reboot: Rebooting -> Running
    ```

  - **Container Infrastructure**

    | Resources \ Features| Create | List | Get | Delete | Control |
    |:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|
    | Kubernetes Cluster | O | O | O | O | AddNodeGroup / RemoveNodeGroup <br> SetNodeGroupAutoScaling / ChangeNodeGroupScaling <br> UpgradeCluster |

    ```
    ※ Kubernetes Cluster Lifecycle and State Transitions:
     [Cluster]
      - CreateCluster: Creating -> Active
      - DeleteCluster: Inactive -> Deleting
      - UpdateCluster: Updating

     [NodeGroup]
      - AddNodeGroup:    Creating -> Active
      - RemoveNodeGroup: Inactive -> Deleting
      - UpdateCluster:   Updating
    ```

  - **Storage Infrastructure**
    - Object Storage(S3 API Compatible)

      | Resources \ Features| Create | List | Get | Delete | Control |
      |:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|
      | Bucket | O | O | O | O |  |
      | Object | O(Upload) | O | O | O | Download, Multipart Upload, <br> Versioning, CORS, PreSigned URL(Download/Upload) |

  - **Database Infrastructure**
    - RDBMS(`DBEngine=mysql|mariadb`)

      | Resources \ Features| Create | List | Get | Delete |
      |:---------:|:---------:|:---------:|:---------:|:---------:|
      | RDBMS Instance | O | O | O | O |
      | Database(inside RDBMS Instance) | O | O | - | O |

      - For details, refer to the [RDBMS Management Guide](RDBMS‐Management‐Guide) and [DB Spec Info Guide](DB-Spec-Info-Guide).

<br> 

- ### Resource Diagram Example

<br>

<p align="center">
<img width=1100 src="https://user-images.githubusercontent.com/46367962/176803954-a5b30ae4-3bdb-41db-a0d6-a46f9cae00ce.png">
<br>
</p>

<br>

- ### Kubernetes Cluster Overview
  - (1) Request a new Kubernetes-Cluster of any Cloud via CB-Spider API
  - (2) CB-Spider creates a Kubernetes-Cluster on the target Cloud
  - (3) Deploy and manage workloads through your Kubernetes Tools after registering `Kubeconfig`
<br>

<p align="center">
<img width=750 src="https://user-images.githubusercontent.com/46367962/208338022-c3e13969-b037-437a-881d-847029e3e376.png">
<br>
</p>
