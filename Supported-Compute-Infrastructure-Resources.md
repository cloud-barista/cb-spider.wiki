- ### Supported Compute Infrastructure Resources
  - VM Image, VM Spec, VPC/Subnet, SecurityGroup, VM KeyPair, VM
  - NLB(Network Load Balancer), etc.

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
  | Network LB | O | O | O | O | - | - | - | - | - |
<br> 

- ### Resource Diagram Example

<br>

<p align="center">
<img src="https://user-images.githubusercontent.com/46367962/176803713-6689dea9-a1be-4eb4-9d28-ba0cff90bc36.png">
<br>
</p>
