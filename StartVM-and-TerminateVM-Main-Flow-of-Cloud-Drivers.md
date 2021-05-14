### WIP
---

### [StartVM main flow]

- Focusing on CallLog and Waiting Loop
- Waiting Loop: VM 정보 제공을 위해서 VM 정보가 생성될 때까지(=running status) 기다리는 작업
  - StartVM 규격 참고: StartVM(vmReqInfo VMReqInfo) (VMInfo, error)
- Flow에서 함수 이름은 실제 이름과 다를 수 있음
  - SetUser('cb-user'): cloud-init 데이터 설정
  - CreateUser('cb-user'): runSSH into VM

<br>

  | Driver Names   | StartVM Flow  | Etc |
  |:-------------:|:-------------|:-------------|
  | ALIBABA | GetKey() <br> SetUser('cb-user') <br> StartTime <br> &nbsp; RunInstances() <br> EndTime <br> &nbsp; Loop-30sec(getStatus('Running'): sleep 1s) <br> return GetVMInfo() | CallLog 추가 필요 |
  | AWS | GetKey() <br> SetUser('cb-user') <br> StartTime <br> &nbsp; RunInstances() <br> EndTime <br> &nbsp; WaitUntilInstanceRunning() <br> return GetVMInfo() |
  | AZURE| CheckVM() <br> CreatePublicIP() <br> CreateVNic() <br> GetPublicKey() <br> StartTime <br> &nbsp; CreateOrUpdate() <br> EndTime <br> &nbsp; WaitForCompletionRef() <br> return GetVMInfo()| |
  | CLOUDIT| StartTime <br> &nbsp; Rest.Post(ACE, servers) <br> EndTime <br> &nbsp; Loop(get(PrivateIP): sleep 1s) <br> &nbsp; Loop(echo: sleep 2s) <br> CreateUser('cb-user') <br> Restart(sshd) <br> return GetVMInfo() | Loop 일치 필요 <br> Get()을 통한 SystemID 얻는 방법 확인 필요, 입력 인자 활용 가능성 확인 |
  | GCP| GetKey() <br> StartTime <br> &nbsp; Instances.Insert.Do() <br> EndTime <br> &nbsp; Loop-30sec(getStatus('Running'): sleep 1s) <br> return GetVMInfo() | 
  | OPENSTACK | CheckVM() <br> setUser('cb-user') <br> StartTime <br> &nbsp; servers.Create() <br> EndTime <br> &nbsp; Loop(getStatus('active'): sleep 5s) <br> &nbsp; AssociatePublicIP() <br> return GetVMInfo() | Loop 일치 필요 |


---

### [TerminateVM main flow]

- Focusing on CallLog and Waiting Loop
- Waiting Loop: VM이 원하는 상태로 될 때까지 기다리는 작업
  - TerminateVM 규격 참고: TerminateVM(vmIID IID) (VMStatus, error)
- Flow에서 함수 이름은 실제 이름과 다를 수 있음

<br>

  | Driver Names   | TerminateVM Flow  | Etc |
  |:-------------:|:-------------|:-------------|
  | ALIBABA | SuspendVM() <br> &nbsp; Loop-10sec(getStatus('Suspended'): sleep 1s) <br> Starttime <br> &nbsp; DeleteInstance() <br> EndTime <br> return 'Terminating' <br> | CallLog 추가 필요 |
  | AWS | StartTime <br> &nbsp; TerminateInstances() <br> EndTime <br> return 'Terminating' |
  | AZURE| GetVM() <br> StartTime <br> &nbsp; Delete() <br> EndTime <br> &nbsp; WaitForCompletionRef() <br> DeleteVNic() <br> DeletePublicIP() <br> DeleteVMDisk() <br> return irs.NotExist| |
  | CLOUDIT| GetVM() <br> DisassociatePublicIP() <br> StartTime <br> &nbsp; Terminate() <br> EndTime <br> return irs.Terminating | 
  | GCP| StartTime <br> &nbsp; Delete() <br> EndTime <br> return 'Terminating' | 
  | OPENSTACK | GetVM() <br> floatingip.Delete() <br> StartTime <br> &nbsp; Delete() <br> EndTime <br> return irs.Terminating | 
