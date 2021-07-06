- ### Supported Compute Infrastructure Resources
  - VM Image, VM Spec, VPC/Subnet, SecurityGroup, VM KeyPair, VM, etc.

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

<br> 

- ### Resource Diagram Example

<br>

<p align="center">
<img src="https://user-images.githubusercontent.com/46367962/118134572-08e28600-b43d-11eb-869f-b93182b857b3.png">
<br>
</p>
