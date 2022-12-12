- ### Supported Computing Infrastructure Resources
  - **Basic Resources**: Public Image, VM Spec, VPC/Subnet, Security Group, VM KeyPair 
  - **VM Infrastructures**: VM, NLB(Network Load Balancer), Disk, MyImage
  - **Kubernetes Infrastructures**: PMKS(Provider-Managed K8S)
 
- ### Supported Resource Features
  - **Basic Resources**

    | Resources \ Features| Create | List | Get | Delete |
    |:---------:|:---------:|:---------:|:---------:|:---------:|
    | Public Image | - | O | O | - |
    | VM Spec | - | O | O | - |
    | VPC/Subnet | O | O | O | O |
    | SecurityGroup | O | O | O | O |
    | VM KeyPair | O | O | O | O |

  - **VM Infrastructure**

    | Resources \ Features| Create | List | Get | Delete | Control |
    |:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|
    | VM | O | O | O | O | Suspend -> Resume / Reboot |
    | Disk | O | O | O | O | Attach / Detach |
    | MyImage | O | O | O | O | Snapshot |
    | Network LB | O | O | O | O | AddVMs / RemoveVMs |

    ```
    ※ VM Lifecycle and State Transitions:
      - Start(Create): Creating -> Running
      - Terminate(Delete): Terminating -> Terminated
      - Suspend: Suspending -> Suspended
      - Resume: Resuming -> Running
      - Reboot: Rebooting -> Running
    ```

  - **Kubernetes Infrastructure**

    | Resources \ Features| Create | List | Get | Delete | Control |
    |:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|
    | PMKS | O | O | O | O | AddNodeGroup / RemoveNodeGroup <br> SetNodeGroupAutoScaling / ChangeNodeGroupScaling <br> UpgradeCluster |

    ```
    ※ PMKS Lifecycle and State Transitions:
     [Cluster]
      - CreateCluster: Creating -> Active
      - DeleteCluster: Inactive -> Deleting
      - UpdateCluster: Updating

     [NodeGroup]
      - AddNodeGroup:    Creating -> Active
      - RemoveNodeGroup: Inactive -> Deleting
      - UpdateCluster:   Updating
    ```

<br> 

- ### Resource Diagram Example

<br>

<p align="center">
<img src="https://user-images.githubusercontent.com/46367962/176803954-a5b30ae4-3bdb-41db-a0d6-a46f9cae00ce.png">
<br>
</p>
