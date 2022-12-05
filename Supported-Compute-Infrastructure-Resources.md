- ### Supported Compute Infrastructure Resources
  - VM Image, VM Spec, VPC/Subnet, Security Group, VM KeyPair 
  - VM, NLB(Network Load Balancer), Disk, MyImage
  - Kubernetes(Provider-Managed K8S;PMKS)

<br> 

- ### Supported Resource Features

  | Resources \ Features| Create | List | Get | Delete | Suspend | Resume | Reboot | List Status | Get Status |
  |:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|:---------:|
  | VM Image | - | O | O | - | - | - | - | - | - |
  | VM Spec | - | O | O | - | - | - | - | - | - |
  | VPC/Subnet | O | O | O | O | - | - | - | - | - |
  | SecurityGroup | O | O | O | O | - | - | - | - | - |
  | VM KeyPair | O | O | O | O | - | - | - | - | - |
  | VM | O | O | O | O | O | O | O | O | O |
  | VM Status | Creating / Running | {Status} | {Status} | Terminating / Terminated | Suspending / Suspended | Resuming / Running | Rebooting / Running | {Status} | {Status} |
  | Disk | O | O | O | O | - | - | - | - | - |
  | MyImage | O | O | O | O | - | - | - | - | - |
  | Network LB | O | O | O | O | - | - | - | - | - |
<br> 

- ### Resource Diagram Example

<br>

<p align="center">
<img src="https://user-images.githubusercontent.com/46367962/176803954-a5b30ae4-3bdb-41db-a0d6-a46f9cae00ce.png">
<br>
</p>
