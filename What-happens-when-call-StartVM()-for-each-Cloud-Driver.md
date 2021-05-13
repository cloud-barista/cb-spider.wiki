### WIP
---

### [StartVM main flow]

- Focusing on CallLog and Waiting Loop
- Waiting Loop: VM 정보 제공을 위해서 VM 정보가 생성될 때까지(=running status) 기다리는 작업
  - StartVM 규격 참고: StartVM(vmReqInfo VMReqInfo) (VMInfo, error)
- 함수 이름은 실제 이름과 다를 수 있음

<br>

  | Driver Names   | StartVM Flow  | Etc |
  |:-------------:|:-------------|:-------------|
  | ALIBABA | StartTime <br> &nbsp; RunInstances() <br> EndTime <br> &nbsp; Loop-30sec(getStatus('Running') <br> return GetVMInfo() | CallLog 추가 필요 |
  | AWS | StartTime <br> &nbsp; RunInstances() <br> EndTime <br> &nbsp; WaitUntilInstanceRunning() <br> return GetVMInfo() |
  | AZURE| StartTime <br> &nbsp; CreateOrUpdate() <br> &nbsp; WaitForCompletionRef() <br> EndTime <br> return GetVMInfo()|  WaitForCompletionRef(): running 상태까지 기다림, <br> WaitForCompletionRef() 호출 직후 Get(vmID) 호출 <br> EndTime을 CreateOrUpdate() 다음으로 이동 필요 |
  | CLOUDIT| StartTime <br> &nbsp; Rest.Post(ACE, servers) <br> EndTime <br> &nbsp; Loop(get(PrivateIP) <br> &nbsp; Loop(echo)) <br> return GetVMInfo() | 
  | GCP| StartTime <br> &nbsp; Instances.Insert.Do() <br> EndTime <br> &nbsp; Loop-30sec(getStatus('Running') <br> return GetVMInfo() | 
  | OPENSTACK | StartTime <br> &nbsp; Instances.Insert.Do() <br> EndTime <br> &nbsp; Loop(getStatus('active') <br> &nbsp; AssociatePublicIP() <br> return GetVMInfo() | 
