<!--StartFragment-->
<div id="page" class="wide" style="color: #000000; font-family: 'Times New Roman'; font-size: medium; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;">
<div class="container">
<h1>CB-Spider Go API</h1>

<div id="nav">&nbsp;
<dl>
<dd><code>v0.4.12</code></dd>
<dd><code>import "github.com/cloud-barista/cb-spider/interface/api"</code></dd>
</dl>
</div>
<div id="pkg-overview" class="toggleVisible">&nbsp;</div>
<div id="pkg-index" class="toggleVisible">
<div class="collapsed">
<h2 class="toggleButton" title="Click to show Index section">&nbsp;</h2>
</div>
<div class="expanded">
<h2 class="toggleButton" title="Click to hide Index section">Index ▾</h2>
<div id="manual-nav">
<dl>
<dd><a href="#CCMApi">type CCMApi</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#NewCloudResourceHandler">func NewCloudResourceHandler() (ccm *CCMApi)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.AddSubnet">func (ccm *CCMApi) AddSubnet(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.AddSubnetByParam">func (ccm *CCMApi) AddSubnetByParam(req *SubnetReq) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.Close">func (ccm *CCMApi) Close()</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ControlVM">func (ccm *CCMApi) ControlVM(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ControlVMByParam">func (ccm *CCMApi) ControlVMByParam(connectionName string, name string, action string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.CreateImage">func (ccm *CCMApi) CreateImage(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.CreateImageByParam">func (ccm *CCMApi) CreateImageByParam(req *ImageReq) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.CreateKey">func (ccm *CCMApi) CreateKey(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.CreateKeyByParam">func (ccm *CCMApi) CreateKeyByParam(req *KeyReq) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.CreateSecurity">func (ccm *CCMApi) CreateSecurity(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.CreateSecurityByParam">func (ccm *CCMApi) CreateSecurityByParam(req *SecurityReq) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.CreateVPC">func (ccm *CCMApi) CreateVPC(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.CreateVPCByParam">func (ccm *CCMApi) CreateVPCByParam(req *VPCReq) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteCSPKey">func (ccm *CCMApi) DeleteCSPKey(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteCSPKeyByParam">func (ccm *CCMApi) DeleteCSPKeyByParam(connectionName string, id string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteCSPSecurity">func (ccm *CCMApi) DeleteCSPSecurity(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteCSPSecurityByParam">func (ccm *CCMApi) DeleteCSPSecurityByParam(connectionName string, id string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteCSPVPC">func (ccm *CCMApi) DeleteCSPVPC(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteCSPVPCByParam">func (ccm *CCMApi) DeleteCSPVPCByParam(connectionName string, id string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteImage">func (ccm *CCMApi) DeleteImage(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteImageByParam">func (ccm *CCMApi) DeleteImageByParam(connectionName string, name string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteKey">func (ccm *CCMApi) DeleteKey(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteKeyByParam">func (ccm *CCMApi) DeleteKeyByParam(connectionName string, name string, force string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteSecurity">func (ccm *CCMApi) DeleteSecurity(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteSecurityByParam">func (ccm *CCMApi) DeleteSecurityByParam(connectionName string, name string, force string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteVPC">func (ccm *CCMApi) DeleteVPC(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.DeleteVPCByParam">func (ccm *CCMApi) DeleteVPCByParam(connectionName string, name string, force string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetImage">func (ccm *CCMApi) GetImage(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetImageByParam">func (ccm *CCMApi) GetImageByParam(connectionName string, name string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetInType">func (ccm *CCMApi) GetInType() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetJWTToken">func (ccm *CCMApi) GetJWTToken() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetKey">func (ccm *CCMApi) GetKey(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetKeyByParam">func (ccm *CCMApi) GetKeyByParam(connectionName string, name string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetOrgVMSpec">func (ccm *CCMApi) GetOrgVMSpec(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetOrgVMSpecByParam">func (ccm *CCMApi) GetOrgVMSpecByParam(connectionName string, name string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetOutType">func (ccm *CCMApi) GetOutType() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetSecurity">func (ccm *CCMApi) GetSecurity(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetSecurityByParam">func (ccm *CCMApi) GetSecurityByParam(connectionName string, name string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetServerAddr">func (ccm *CCMApi) GetServerAddr() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetTLSCA">func (ccm *CCMApi) GetTLSCA() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetTimeout">func (ccm *CCMApi) GetTimeout() (time.Duration, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetVM">func (ccm *CCMApi) GetVM(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetVMByParam">func (ccm *CCMApi) GetVMByParam(connectionName string, name string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetVMSpec">func (ccm *CCMApi) GetVMSpec(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetVMSpecByParam">func (ccm *CCMApi) GetVMSpecByParam(connectionName string, name string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetVMStatus">func (ccm *CCMApi) GetVMStatus(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetVMStatusByParam">func (ccm *CCMApi) GetVMStatusByParam(connectionName string, name string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetVPC">func (ccm *CCMApi) GetVPC(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.GetVPCByParam">func (ccm *CCMApi) GetVPCByParam(connectionName string, name string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListAllKey">func (ccm *CCMApi) ListAllKey(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListAllKeyByParam">func (ccm *CCMApi) ListAllKeyByParam(connectionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListAllSecurity">func (ccm *CCMApi) ListAllSecurity(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListAllSecurityByParam">func (ccm *CCMApi) ListAllSecurityByParam(connectionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListAllVM">func (ccm *CCMApi) ListAllVM(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListAllVMByParam">func (ccm *CCMApi) ListAllVMByParam(connectionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListAllVPC">func (ccm *CCMApi) ListAllVPC(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListAllVPCByParam">func (ccm *CCMApi) ListAllVPCByParam(connectionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListImage">func (ccm *CCMApi) ListImage(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListImageByParam">func (ccm *CCMApi) ListImageByParam(connectionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListKey">func (ccm *CCMApi) ListKey(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListKeyByParam">func (ccm *CCMApi) ListKeyByParam(connectionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListOrgVMSpec">func (ccm *CCMApi) ListOrgVMSpec(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListOrgVMSpecByParam">func (ccm *CCMApi) ListOrgVMSpecByParam(connectionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListSecurity">func (ccm *CCMApi) ListSecurity(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListSecurityByParam">func (ccm *CCMApi) ListSecurityByParam(connectionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListVM">func (ccm *CCMApi) ListVM(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListVMByParam">func (ccm *CCMApi) ListVMByParam(connectionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListVMSpec">func (ccm *CCMApi) ListVMSpec(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListVMSpecByParam">func (ccm *CCMApi) ListVMSpecByParam(connectionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListVMStatus">func (ccm *CCMApi) ListVMStatus(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListVMStatusByParam">func (ccm *CCMApi) ListVMStatusByParam(connectionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListVPC">func (ccm *CCMApi) ListVPC(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.ListVPCByParam">func (ccm *CCMApi) ListVPCByParam(connectionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.Open">func (ccm *CCMApi) Open() error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.RemoveCSPSubnet">func (ccm *CCMApi) RemoveCSPSubnet(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.RemoveCSPSubnetByParam">func (ccm *CCMApi) RemoveCSPSubnetByParam(connectionName string, vpcName string, id string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.RemoveSubnet">func (ccm *CCMApi) RemoveSubnet(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.RemoveSubnetByParam">func (ccm *CCMApi) RemoveSubnetByParam(connectionName string, vpcName string, subnetName string, force string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.SSHRun">func (ccm *CCMApi) SSHRun(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.SSHRunByParam">func (ccm *CCMApi) SSHRunByParam(req *SSHRUNReq) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.SetConfigPath">func (ccm *CCMApi) SetConfigPath(configFile string) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.SetInType">func (ccm *CCMApi) SetInType(in string) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.SetJWTToken">func (ccm *CCMApi) SetJWTToken(token string) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.SetOutType">func (ccm *CCMApi) SetOutType(out string) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.SetServerAddr">func (ccm *CCMApi) SetServerAddr(addr string) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.SetTLSCA">func (ccm *CCMApi) SetTLSCA(tlsCAFile string) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.SetTimeout">func (ccm *CCMApi) SetTimeout(timeout time.Duration) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.StartVM">func (ccm *CCMApi) StartVM(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.StartVMByParam">func (ccm *CCMApi) StartVMByParam(req *VMReq) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.TerminateCSPVM">func (ccm *CCMApi) TerminateCSPVM(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.TerminateCSPVMByParam">func (ccm *CCMApi) TerminateCSPVMByParam(connectionName string, id string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.TerminateVM">func (ccm *CCMApi) TerminateVM(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CCMApi.TerminateVMByParam">func (ccm *CCMApi) TerminateVMByParam(connectionName string, name string, force string) (string, error)</a></dd>
<dd><a href="#CIMApi">type CIMApi</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#NewCloudInfoManager">func NewCloudInfoManager() (cim *CIMApi)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.Close">func (cim *CIMApi) Close()</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.CreateCloudDriver">func (cim *CIMApi) CreateCloudDriver(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.CreateCloudDriverByParam">func (cim *CIMApi) CreateCloudDriverByParam(req *CloudDriverReq) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.CreateConnectionConfig">func (cim *CIMApi) CreateConnectionConfig(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.CreateConnectionConfigByParam">func (cim *CIMApi) CreateConnectionConfigByParam(req *ConnectionConfigReq) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.CreateCredential">func (cim *CIMApi) CreateCredential(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.CreateCredentialByParam">func (cim *CIMApi) CreateCredentialByParam(req *CredentialReq) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.CreateRegion">func (cim *CIMApi) CreateRegion(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.CreateRegionByParam">func (cim *CIMApi) CreateRegionByParam(req *RegionReq) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.DeleteCloudDriver">func (cim *CIMApi) DeleteCloudDriver(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.DeleteCloudDriverByParam">func (cim *CIMApi) DeleteCloudDriverByParam(driverName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.DeleteConnectionConfig">func (cim *CIMApi) DeleteConnectionConfig(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.DeleteConnectionConfigByParam">func (cim *CIMApi) DeleteConnectionConfigByParam(configName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.DeleteCredential">func (cim *CIMApi) DeleteCredential(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.DeleteCredentialByParam">func (cim *CIMApi) DeleteCredentialByParam(credentialName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.DeleteRegion">func (cim *CIMApi) DeleteRegion(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.DeleteRegionByParam">func (cim *CIMApi) DeleteRegionByParam(regionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetCloudDriver">func (cim *CIMApi) GetCloudDriver(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetCloudDriverByParam">func (cim *CIMApi) GetCloudDriverByParam(driverName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetConnectionConfig">func (cim *CIMApi) GetConnectionConfig(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetConnectionConfigByParam">func (cim *CIMApi) GetConnectionConfigByParam(configName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetCredential">func (cim *CIMApi) GetCredential(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetCredentialByParam">func (cim *CIMApi) GetCredentialByParam(credentialName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetInType">func (cim *CIMApi) GetInType() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetJWTToken">func (cim *CIMApi) GetJWTToken() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetOutType">func (cim *CIMApi) GetOutType() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetRegion">func (cim *CIMApi) GetRegion(doc string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetRegionByParam">func (cim *CIMApi) GetRegionByParam(regionName string) (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetServerAddr">func (cim *CIMApi) GetServerAddr() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetTLSCA">func (cim *CIMApi) GetTLSCA() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.GetTimeout">func (cim *CIMApi) GetTimeout() (time.Duration, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.ListCloudDriver">func (cim *CIMApi) ListCloudDriver() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.ListCloudOS">func (cim *CIMApi) ListCloudOS() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.ListConnectionConfig">func (cim *CIMApi) ListConnectionConfig() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.ListCredential">func (cim *CIMApi) ListCredential() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.ListRegion">func (cim *CIMApi) ListRegion() (string, error)</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.Open">func (cim *CIMApi) Open() error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.SetConfigPath">func (cim *CIMApi) SetConfigPath(configFile string) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.SetInType">func (cim *CIMApi) SetInType(in string) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.SetJWTToken">func (cim *CIMApi) SetJWTToken(token string) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.SetOutType">func (cim *CIMApi) SetOutType(out string) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.SetServerAddr">func (cim *CIMApi) SetServerAddr(addr string) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.SetTLSCA">func (cim *CIMApi) SetTLSCA(tlsCAFile string) error</a></dd>
<dd>&nbsp; &nbsp;&nbsp;<a href="#CIMApi.SetTimeout">func (cim *CIMApi) SetTimeout(timeout time.Duration) error</a></dd>
<dd><a href="#CloudDriverReq">type CloudDriverReq</a></dd>
<dd><a href="#ConnectionConfigReq">type ConnectionConfigReq</a></dd>
<dd><a href="#CredentialReq">type CredentialReq</a></dd>
<dd><a href="#ImageInfo">type ImageInfo</a></dd>
<dd><a href="#ImageReq">type ImageReq</a></dd>
<dd><a href="#KeyInfo">type KeyInfo</a></dd>
<dd><a href="#KeyReq">type KeyReq</a></dd>
<dd><a href="#KeyValue">type KeyValue</a></dd>
<dd><a href="#RegionReq">type RegionReq</a></dd>
<dd><a href="#SSHRUNReq">type SSHRUNReq</a></dd>
<dd><a href="#SecurityInfo">type SecurityInfo</a></dd>
<dd><a href="#SecurityReq">type SecurityReq</a></dd>
<dd><a href="#SecurityRuleInfo">type SecurityRuleInfo</a></dd>
<dd><a href="#SubnetInfo">type SubnetInfo</a></dd>
<dd><a href="#SubnetReq">type SubnetReq</a></dd>
<dd><a href="#VMInfo">type VMInfo</a></dd>
<dd><a href="#VMReq">type VMReq</a></dd>
<dd><a href="#VPCInfo">type VPCInfo</a></dd>
<dd><a href="#VPCReq">type VPCReq</a></dd>
</dl>
</div>
<h3>Package files</h3>
<p><span style="font-size: 14.4px;"><a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go">ccm.go</a>&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go">cim.go</a></span></p>
</div>
</div>
<h2 id="CCMApi">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=834:1108#L21">CCMApi</a>&nbsp;<a class="permalink" href="#CCMApi">&para;</a></h2>
<p>CCMApi - CCM API 구조 정의</p>
<pre>type CCMApi struct {
    <span class="comment">// contains filtered or unexported fields</span>
}</pre>
<h3 id="NewCloudResourceHandler">func&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=38403:38447#L1372">NewCloudResourceHandler</a>&nbsp;<a class="permalink" href="#NewCloudResourceHandler">&para;</a></h3>
<pre>func NewCloudResourceHandler() (ccm *<a href="#CCMApi">CCMApi</a>)</pre>
<p>NewCloudResourceHandler - CCM API 객체 생성</p>
<h3 id="CCMApi.AddSubnet">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=20284:20340#L723">AddSubnet</a>&nbsp;<a class="permalink" href="#CCMApi.AddSubnet">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) AddSubnet(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>AddSubnet - Subnet 추가</p>
<h3 id="CCMApi.AddSubnetByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=20540:20607#L733">AddSubnetByParam</a>&nbsp;<a class="permalink" href="#CCMApi.AddSubnetByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) AddSubnetByParam(req *<a href="#SubnetReq">SubnetReq</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>AddSubnetByParam - Subnet 추가</p>
<h3 id="CCMApi.Close">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=9158:9184#L304">Close</a>&nbsp;<a class="permalink" href="#CCMApi.Close">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) Close()</pre>
<p>Close - 연결 종료</p>
<h3 id="CCMApi.ControlVM">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=31960:32016#L1139">ControlVM</a>&nbsp;<a class="permalink" href="#CCMApi.ControlVM">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ControlVM(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ControlVM - VM 제어</p>
<h3 id="CCMApi.ControlVMByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=32212:32314#L1149">ControlVMByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ControlVMByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ControlVMByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>, action <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ControlVMByParam - VM 제어</p>
<h3 id="CCMApi.CreateImage">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=10378:10436#L365">CreateImage</a>&nbsp;<a class="permalink" href="#CCMApi.CreateImage">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) CreateImage(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateImage - Image 생성</p>
<h3 id="CCMApi.CreateImageByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=10639:10707#L375">CreateImageByParam</a>&nbsp;<a class="permalink" href="#CCMApi.CreateImageByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) CreateImageByParam(req *<a href="#ImageReq">ImageReq</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateImageByParam - Image 생성</p>
<h3 id="CCMApi.CreateKey">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=27042:27098#L956">CreateKey</a>&nbsp;<a class="permalink" href="#CCMApi.CreateKey">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) CreateKey(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateKey - Key Pair 생성</p>
<h3 id="CCMApi.CreateKeyByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=27300:27364#L966">CreateKeyByParam</a>&nbsp;<a class="permalink" href="#CCMApi.CreateKeyByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) CreateKeyByParam(req *<a href="#KeyReq">KeyReq</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateKeyByParam - Key Pair 생성</p>
<h3 id="CCMApi.CreateSecurity">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=22611:22672#L802">CreateSecurity</a>&nbsp;<a class="permalink" href="#CCMApi.CreateSecurity">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) CreateSecurity(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateSecurity - Security 생성</p>
<h3 id="CCMApi.CreateSecurityByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=22884:22958#L812">CreateSecurityByParam</a>&nbsp;<a class="permalink" href="#CCMApi.CreateSecurityByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) CreateSecurityByParam(req *<a href="#SecurityReq">SecurityReq</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateSecurityByParam - Security 생성</p>
<h3 id="CCMApi.CreateVPC">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=16090:16146#L569">CreateVPC</a>&nbsp;<a class="permalink" href="#CCMApi.CreateVPC">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) CreateVPC(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateVPC - VPC 생성</p>
<h3 id="CCMApi.CreateVPCByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=16343:16407#L579">CreateVPCByParam</a>&nbsp;<a class="permalink" href="#CCMApi.CreateVPCByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) CreateVPCByParam(req *<a href="#VPCReq">VPCReq</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateVPCByParam - VPC 생성</p>
<h3 id="CCMApi.DeleteCSPKey">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=30563:30622#L1085">DeleteCSPKey</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteCSPKey">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteCSPKey(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteCSPKey - 관리 Key Pair 삭제</p>
<h3 id="CCMApi.DeleteCSPKeyByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=30837:30925#L1095">DeleteCSPKeyByParam</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteCSPKeyByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteCSPKeyByParam(connectionName <a href="/pkg/builtin/#string">string</a>, id <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteCSPKeyByParam - 관리 Key Pair 삭제</p>
<h3 id="CCMApi.DeleteCSPSecurity">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=26287:26351#L931">DeleteCSPSecurity</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteCSPSecurity">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteCSPSecurity(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteCSPSecurity - 관리 Security 삭제</p>
<h3 id="CCMApi.DeleteCSPSecurityByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=26576:26669#L941">DeleteCSPSecurityByParam</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteCSPSecurityByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteCSPSecurityByParam(connectionName <a href="/pkg/builtin/#string">string</a>, id <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteCSPSecurityByParam - 관리 Security 삭제</p>
<h3 id="CCMApi.DeleteCSPVPC">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=19561:19620#L698">DeleteCSPVPC</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteCSPVPC">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteCSPVPC(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteCSPVPC - 관리 VPC 삭제</p>
<h3 id="CCMApi.DeleteCSPVPCByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=19830:19918#L708">DeleteCSPVPCByParam</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteCSPVPCByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteCSPVPCByParam(connectionName <a href="/pkg/builtin/#string">string</a>, id <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteCSPVPCByParam - 관리 VPC 삭제</p>
<h3 id="CCMApi.DeleteImage">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=12458:12516#L444">DeleteImage</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteImage">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteImage(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteImage - Image 삭제</p>
<h3 id="CCMApi.DeleteImageByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=12719:12808#L454">DeleteImageByParam</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteImageByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteImageByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteImageByParam - Image 삭제</p>
<h3 id="CCMApi.DeleteKey">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=29102:29158#L1035">DeleteKey</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteKey">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteKey(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteKey - Key Pair 삭제</p>
<h3 id="CCMApi.DeleteKeyByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=29360:29461#L1045">DeleteKeyByParam</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteKeyByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteKeyByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>, force <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteKeyByParam - Key Pair 삭제</p>
<h3 id="CCMApi.DeleteSecurity">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=24766:24827#L881">DeleteSecurity</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteSecurity">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteSecurity(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteSecurity - Security 삭제</p>
<h3 id="CCMApi.DeleteSecurityByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=25039:25145#L891">DeleteSecurityByParam</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteSecurityByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteSecurityByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>, force <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteSecurityByParam - Security 삭제</p>
<h3 id="CCMApi.DeleteVPC">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=18120:18176#L648">DeleteVPC</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteVPC">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteVPC(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteVPC - VPC 삭제</p>
<h3 id="CCMApi.DeleteVPCByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=18373:18474#L658">DeleteVPCByParam</a>&nbsp;<a class="permalink" href="#CCMApi.DeleteVPCByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) DeleteVPCByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>, force <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteVPCByParam - VPC 삭제</p>
<h3 id="CCMApi.GetImage">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=11753:11808#L419">GetImage</a>&nbsp;<a class="permalink" href="#CCMApi.GetImage">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetImage(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetImage - Image 조회</p>
<h3 id="CCMApi.GetImageByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=12005:12091#L429">GetImageByParam</a>&nbsp;<a class="permalink" href="#CCMApi.GetImageByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetImageByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetImageByParam - Image 조회</p>
<h3 id="CCMApi.GetInType">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=9801:9847#L338">GetInType</a>&nbsp;<a class="permalink" href="#CCMApi.GetInType">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetInType() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetInType - 입력 문서 타입 값 조회</p>
<h3 id="CCMApi.GetJWTToken">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=6478:6526#L201">GetJWTToken</a>&nbsp;<a class="permalink" href="#CCMApi.GetJWTToken">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetJWTToken() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetJWTToken - JWT 인증 토큰 값 조회</p>
<h3 id="CCMApi.GetKey">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=28403:28456#L1010">GetKey</a>&nbsp;<a class="permalink" href="#CCMApi.GetKey">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetKey(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetKey - Key Pair 조회</p>
<h3 id="CCMApi.GetKeyByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=28652:28736#L1020">GetKeyByParam</a>&nbsp;<a class="permalink" href="#CCMApi.GetKeyByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetKeyByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetKeyByParam - Key Pair 조회</p>
<h3 id="CCMApi.GetOrgVMSpec">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=15344:15403#L544">GetOrgVMSpec</a>&nbsp;<a class="permalink" href="#CCMApi.GetOrgVMSpec">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetOrgVMSpec(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetOrgVMSpec - 클라우드의 원래 VM Spec 조회</p>
<h3 id="CCMApi.GetOrgVMSpecByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=15633:15723#L554">GetOrgVMSpecByParam</a>&nbsp;<a class="permalink" href="#CCMApi.GetOrgVMSpecByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetOrgVMSpecByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetOrgVMSpecByParam - 클라우드의 원래 VM Spec 조회</p>
<h3 id="CCMApi.GetOutType">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=10270:10317#L360">GetOutType</a>&nbsp;<a class="permalink" href="#CCMApi.GetOutType">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetOutType() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetOutType - 출력 문서 타입 값 조회</p>
<h3 id="CCMApi.GetSecurity">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=24037:24095#L856">GetSecurity</a>&nbsp;<a class="permalink" href="#CCMApi.GetSecurity">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetSecurity(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetSecurity - Security 조회</p>
<h3 id="CCMApi.GetSecurityByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=24301:24390#L866">GetSecurityByParam</a>&nbsp;<a class="permalink" href="#CCMApi.GetSecurityByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetSecurityByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetSecurityByParam - Security 조회</p>
<h3 id="CCMApi.GetServerAddr">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=4969:5019#L144">GetServerAddr</a>&nbsp;<a class="permalink" href="#CCMApi.GetServerAddr">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetServerAddr() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetServerAddr - Spider 서버 주소 값 조회</p>
<h3 id="CCMApi.GetTLSCA">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=5414:5459#L163">GetTLSCA</a>&nbsp;<a class="permalink" href="#CCMApi.GetTLSCA">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetTLSCA() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetTLSCA - TLS CA 값 조회</p>
<h3 id="CCMApi.GetTimeout">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=5759:5813#L178">GetTimeout</a>&nbsp;<a class="permalink" href="#CCMApi.GetTimeout">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetTimeout() (<a href="/pkg/time/">time</a>.<a href="/pkg/time/#Duration">Duration</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetTimeout - Timeout 값 조회</p>
<h3 id="CCMApi.GetVM">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=34774:34826#L1239">GetVM</a>&nbsp;<a class="permalink" href="#CCMApi.GetVM">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetVM(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetVM - VM 조회</p>
<h3 id="CCMApi.GetVMByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=35014:35097#L1249">GetVMByParam</a>&nbsp;<a class="permalink" href="#CCMApi.GetVMByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetVMByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetVMByParam - VM 조회</p>
<h3 id="CCMApi.GetVMSpec">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=13860:13916#L494">GetVMSpec</a>&nbsp;<a class="permalink" href="#CCMApi.GetVMSpec">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetVMSpec(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetVMSpec - VM Spec 조회</p>
<h3 id="CCMApi.GetVMSpecByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=14117:14204#L504">GetVMSpecByParam</a>&nbsp;<a class="permalink" href="#CCMApi.GetVMSpecByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetVMSpecByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetVMSpecByParam - VM Spec 조회</p>
<h3 id="CCMApi.GetVMStatus">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=33411:33469#L1189">GetVMStatus</a>&nbsp;<a class="permalink" href="#CCMApi.GetVMStatus">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetVMStatus(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetVMStatus - VM 상태 조회</p>
<h3 id="CCMApi.GetVMStatusByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=33676:33765#L1199">GetVMStatusByParam</a>&nbsp;<a class="permalink" href="#CCMApi.GetVMStatusByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetVMStatusByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetVMStatusByParam - VM 상태 조회</p>
<h3 id="CCMApi.GetVPC">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=17431:17484#L623">GetVPC</a>&nbsp;<a class="permalink" href="#CCMApi.GetVPC">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetVPC(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetVPC - VPC 조회</p>
<h3 id="CCMApi.GetVPCByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=17675:17759#L633">GetVPCByParam</a>&nbsp;<a class="permalink" href="#CCMApi.GetVPCByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) GetVPCByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetVPCByParam - VPC 조회</p>
<h3 id="CCMApi.ListAllKey">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=29863:29920#L1060">ListAllKey</a>&nbsp;<a class="permalink" href="#CCMApi.ListAllKey">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListAllKey(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListAllKey - 관리 Key Pair 목록</p>
<h3 id="CCMApi.ListAllKeyByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=30131:30206#L1070">ListAllKeyByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ListAllKeyByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListAllKeyByParam(connectionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListAllKeyByParam - 관리 Key Pair 목록</p>
<h3 id="CCMApi.ListAllSecurity">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=25557:25619#L906">ListAllSecurity</a>&nbsp;<a class="permalink" href="#CCMApi.ListAllSecurity">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListAllSecurity(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListAllSecurity - 관리 Security 목록</p>
<h3 id="CCMApi.ListAllSecurityByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=25840:25920#L916">ListAllSecurityByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ListAllSecurityByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListAllSecurityByParam(connectionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListAllSecurityByParam - 관리 Security 목록</p>
<h3 id="CCMApi.ListAllVM">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=36216:36272#L1289">ListAllVM</a>&nbsp;<a class="permalink" href="#CCMApi.ListAllVM">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListAllVM(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListAllVM - 관리 VM 목록</p>
<h3 id="CCMApi.ListAllVMByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=36475:36549#L1299">ListAllVMByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ListAllVMByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListAllVMByParam(connectionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListAllVMByParam - 관리 VM 목록</p>
<h3 id="CCMApi.ListAllVPC">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=18871:18928#L673">ListAllVPC</a>&nbsp;<a class="permalink" href="#CCMApi.ListAllVPC">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListAllVPC(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListAllVPC - 관리 VPC 목록</p>
<h3 id="CCMApi.ListAllVPCByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=19134:19209#L683">ListAllVPCByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ListAllVPCByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListAllVPCByParam(connectionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListAllVPCByParam - 관리 VPC 목록</p>
<h3 id="CCMApi.ListImage">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=11082:11138#L394">ListImage</a>&nbsp;<a class="permalink" href="#CCMApi.ListImage">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListImage(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListImage - Image 목록</p>
<h3 id="CCMApi.ListImageByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=11337:11411#L404">ListImageByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ListImageByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListImageByParam(connectionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListImageByParam - Image 목록</p>
<h3 id="CCMApi.ListKey">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=27738:27792#L985">ListKey</a>&nbsp;<a class="permalink" href="#CCMApi.ListKey">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListKey(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListKey - Key Pair 목록</p>
<h3 id="CCMApi.ListKeyByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=27990:28062#L995">ListKeyByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ListKeyByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListKeyByParam(connectionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListKeyByParam - Key Pair 목록</p>
<h3 id="CCMApi.ListOrgVMSpec">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=14599:14659#L519">ListOrgVMSpec</a>&nbsp;<a class="permalink" href="#CCMApi.ListOrgVMSpec">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListOrgVMSpec(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListOrgVMSpec - 클라우드의 원래 VM Spec 목록</p>
<h3 id="CCMApi.ListOrgVMSpecByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=14891:14969#L529">ListOrgVMSpecByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ListOrgVMSpecByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListOrgVMSpecByParam(connectionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListOrgVMSpecByParam - 클라우드의 원래 VM Spec 목록</p>
<h3 id="CCMApi.ListSecurity">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=23342:23401#L831">ListSecurity</a>&nbsp;<a class="permalink" href="#CCMApi.ListSecurity">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListSecurity(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListSecurity - Security 목록</p>
<h3 id="CCMApi.ListSecurityByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=23609:23686#L841">ListSecurityByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ListSecurityByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListSecurityByParam(connectionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListSecurityByParam - Security 목록</p>
<h3 id="CCMApi.ListVM">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=34127:34180#L1214">ListVM</a>&nbsp;<a class="permalink" href="#CCMApi.ListVM">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListVM(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListVM - VM 목록</p>
<h3 id="CCMApi.ListVMByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=34370:34441#L1224">ListVMByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ListVMByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListVMByParam(connectionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListVMByParam - VM 목록</p>
<h3 id="CCMApi.ListVMSpec">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=13179:13236#L469">ListVMSpec</a>&nbsp;<a class="permalink" href="#CCMApi.ListVMSpec">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListVMSpec(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListVMSpec - VM Spec 목록</p>
<h3 id="CCMApi.ListVMSpecByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=13439:13514#L479">ListVMSpecByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ListVMSpecByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListVMSpecByParam(connectionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListVMSpecByParam - VM Spec 목록</p>
<h3 id="CCMApi.ListVMStatus">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=32714:32773#L1164">ListVMStatus</a>&nbsp;<a class="permalink" href="#CCMApi.ListVMStatus">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListVMStatus(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListVMStatus - VM 상태 목록</p>
<h3 id="CCMApi.ListVMStatusByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=32982:33059#L1174">ListVMStatusByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ListVMStatusByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListVMStatusByParam(connectionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListVMStatusByParam - VM 상태 목록</p>
<h3 id="CCMApi.ListVPC">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=16776:16830#L598">ListVPC</a>&nbsp;<a class="permalink" href="#CCMApi.ListVPC">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListVPC(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListVPC - VPC 목록</p>
<h3 id="CCMApi.ListVPCByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=17023:17095#L608">ListVPCByParam</a>&nbsp;<a class="permalink" href="#CCMApi.ListVPCByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) ListVPCByParam(connectionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListVPCByParam - VPC 목록</p>
<h3 id="CCMApi.Open">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=8447:8478#L276">Open</a>&nbsp;<a class="permalink" href="#CCMApi.Open">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) Open() <a href="/pkg/builtin/#error">error</a></pre>
<p>Open - 연결 설정</p>
<h3 id="CCMApi.RemoveCSPSubnet">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=21821:21883#L777">RemoveCSPSubnet</a>&nbsp;<a class="permalink" href="#CCMApi.RemoveCSPSubnet">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) RemoveCSPSubnet(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>RemoveCSPSubnet - CSP Subnet 삭제</p>
<h3 id="CCMApi.RemoveCSPSubnetByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=22099:22206#L787">RemoveCSPSubnetByParam</a>&nbsp;<a class="permalink" href="#CCMApi.RemoveCSPSubnetByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) RemoveCSPSubnetByParam(connectionName <a href="/pkg/builtin/#string">string</a>, vpcName <a href="/pkg/builtin/#string">string</a>, id <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>RemoveCSPSubnetByParam - CSP Subnet 삭제</p>
<h3 id="CCMApi.RemoveSubnet">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=20984:21043#L752">RemoveSubnet</a>&nbsp;<a class="permalink" href="#CCMApi.RemoveSubnet">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) RemoveSubnet(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>RemoveSubnet - Subnet 삭제</p>
<h3 id="CCMApi.RemoveSubnetByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=21249:21375#L762">RemoveSubnetByParam</a>&nbsp;<a class="permalink" href="#CCMApi.RemoveSubnetByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) RemoveSubnetByParam(connectionName <a href="/pkg/builtin/#string">string</a>, vpcName <a href="/pkg/builtin/#string">string</a>, subnetName <a href="/pkg/builtin/#string">string</a>, force <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>RemoveSubnetByParam - Subnet 삭제</p>
<h3 id="CCMApi.SSHRun">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=37627:37680#L1339">SSHRun</a>&nbsp;<a class="permalink" href="#CCMApi.SSHRun">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) SSHRun(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>SSHRun - SSH 실행</p>
<h3 id="CCMApi.SSHRunByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=37871:37935#L1349">SSHRunByParam</a>&nbsp;<a class="permalink" href="#CCMApi.SSHRunByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) SSHRunByParam(req *<a href="#SSHRUNReq">SSHRUNReq</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>SSHRunByParam - SSH 실행</p>
<h3 id="CCMApi.SetConfigPath">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=6794:6851#L213">SetConfigPath</a>&nbsp;<a class="permalink" href="#CCMApi.SetConfigPath">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) SetConfigPath(configFile <a href="/pkg/builtin/#string">string</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetConfigPath - 환경설정 파일 설정</p>
<h3 id="CCMApi.SetInType">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=9476:9521#L321">SetInType</a>&nbsp;<a class="permalink" href="#CCMApi.SetInType">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) SetInType(in <a href="/pkg/builtin/#string">string</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetInType - 입력 문서 타입 설정 (json/yaml)</p>
<h3 id="CCMApi.SetJWTToken">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=5906:5956#L183">SetJWTToken</a>&nbsp;<a class="permalink" href="#CCMApi.SetJWTToken">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) SetJWTToken(token <a href="/pkg/builtin/#string">string</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetJWTToken - JWT 인증 토큰 설정</p>
<h3 id="CCMApi.SetOutType">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=9933:9980#L343">SetOutType</a>&nbsp;<a class="permalink" href="#CCMApi.SetOutType">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) SetOutType(out <a href="/pkg/builtin/#string">string</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetOutType - 출력 문서 타입 설정 (json/yaml)</p>
<h3 id="CCMApi.SetServerAddr">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=4743:4794#L134">SetServerAddr</a>&nbsp;<a class="permalink" href="#CCMApi.SetServerAddr">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) SetServerAddr(addr <a href="/pkg/builtin/#string">string</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetServerAddr - Spider 서버 주소 설정</p>
<h3 id="CCMApi.SetTLSCA">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=5101:5152#L149">SetTLSCA</a>&nbsp;<a class="permalink" href="#CCMApi.SetTLSCA">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) SetTLSCA(tlsCAFile <a href="/pkg/builtin/#string">string</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetTLSCA - TLS CA 설정</p>
<h3 id="CCMApi.SetTimeout">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=5605:5663#L172">SetTimeout</a>&nbsp;<a class="permalink" href="#CCMApi.SetTimeout">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) SetTimeout(timeout <a href="/pkg/time/">time</a>.<a href="/pkg/time/#Duration">Duration</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetTimeout - Timeout 설정</p>
<h3 id="CCMApi.StartVM">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=31285:31339#L1110">StartVM</a>&nbsp;<a class="permalink" href="#CCMApi.StartVM">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) StartVM(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>StartVM - VM 시작</p>
<h3 id="CCMApi.StartVMByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=31531:31592#L1120">StartVMByParam</a>&nbsp;<a class="permalink" href="#CCMApi.StartVMByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) StartVMByParam(req *<a href="#VMReq">VMReq</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>StartVMByParam - VM 시작</p>
<h3 id="CCMApi.TerminateCSPVM">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=36901:36962#L1314">TerminateCSPVM</a>&nbsp;<a class="permalink" href="#CCMApi.TerminateCSPVM">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) TerminateCSPVM(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>TerminateCSPVM - 관리 VM 삭제</p>
<h3 id="CCMApi.TerminateCSPVMByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=37175:37265#L1324">TerminateCSPVMByParam</a>&nbsp;<a class="permalink" href="#CCMApi.TerminateCSPVMByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) TerminateCSPVMByParam(connectionName <a href="/pkg/builtin/#string">string</a>, id <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>TerminateCSPVMByParam - 관리 VM 삭제</p>
<h3 id="CCMApi.TerminateVM">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=35458:35516#L1264">TerminateVM</a>&nbsp;<a class="permalink" href="#CCMApi.TerminateVM">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) TerminateVM(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>TerminateVM - VM 삭제</p>
<h3 id="CCMApi.TerminateVMByParam">func (*CCMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=35716:35819#L1274">TerminateVMByParam</a>&nbsp;<a class="permalink" href="#CCMApi.TerminateVMByParam">&para;</a></h3>
<pre>func (ccm *<a href="#CCMApi">CCMApi</a>) TerminateVMByParam(connectionName <a href="/pkg/builtin/#string">string</a>, name <a href="/pkg/builtin/#string">string</a>, force <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>TerminateVMByParam - VM 삭제</p>
<h2 id="CIMApi">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=834:1047#L21">CIMApi</a>&nbsp;<a class="permalink" href="#CIMApi">&para;</a></h2>
<p>CIMApi - CIM API 구조 정의</p>
<pre>type CIMApi struct {
    <span class="comment">// contains filtered or unexported fields</span>
}</pre>
<h3 id="NewCloudInfoManager">func&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=18036:18076#L662">NewCloudInfoManager</a>&nbsp;<a class="permalink" href="#NewCloudInfoManager">&para;</a></h3>
<pre>func NewCloudInfoManager() (cim *<a href="#CIMApi">CIMApi</a>)</pre>
<p>NewCloudInfoManager - CIM API 객체 생성</p>
<h3 id="CIMApi.Close">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=6883:6909#L238">Close</a>&nbsp;<a class="permalink" href="#CIMApi.Close">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) Close()</pre>
<p>Close - 연결 종료</p>
<h3 id="CIMApi.CreateCloudDriver">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=8290:8354#L306">CreateCloudDriver</a>&nbsp;<a class="permalink" href="#CIMApi.CreateCloudDriver">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) CreateCloudDriver(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateCloudDriver - Cloud Driver 생성</p>
<h3 id="CIMApi.CreateCloudDriverByParam">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=8576:8656#L316">CreateCloudDriverByParam</a>&nbsp;<a class="permalink" href="#CIMApi.CreateCloudDriverByParam">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) CreateCloudDriverByParam(req *<a href="#CloudDriverReq">CloudDriverReq</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateCloudDriverByParam - Cloud Driver 생성</p>
<h3 id="CIMApi.CreateConnectionConfig">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=15400:15469#L570">CreateConnectionConfig</a>&nbsp;<a class="permalink" href="#CIMApi.CreateConnectionConfig">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) CreateConnectionConfig(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateConnectionConfig - Connection Config 생성</p>
<h3 id="CIMApi.CreateConnectionConfigByParam">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=15706:15796#L580">CreateConnectionConfigByParam</a>&nbsp;<a class="permalink" href="#CIMApi.CreateConnectionConfigByParam">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) CreateConnectionConfigByParam(req *<a href="#ConnectionConfigReq">ConnectionConfigReq</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateConnectionConfigByParam - Connection Config 생성</p>
<h3 id="CIMApi.CreateCredential">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=10708:10771#L394">CreateCredential</a>&nbsp;<a class="permalink" href="#CIMApi.CreateCredential">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) CreateCredential(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateCredential - Credential 생성</p>
<h3 id="CIMApi.CreateCredentialByParam">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=10989:11067#L404">CreateCredentialByParam</a>&nbsp;<a class="permalink" href="#CIMApi.CreateCredentialByParam">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) CreateCredentialByParam(req *<a href="#CredentialReq">CredentialReq</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateCredentialByParam - Credential 생성</p>
<h3 id="CIMApi.CreateRegion">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=13109:13168#L482">CreateRegion</a>&nbsp;<a class="permalink" href="#CIMApi.CreateRegion">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) CreateRegion(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateRegion - Region 생성</p>
<h3 id="CIMApi.CreateRegionByParam">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=13374:13444#L492">CreateRegionByParam</a>&nbsp;<a class="permalink" href="#CIMApi.CreateRegionByParam">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) CreateRegionByParam(req *<a href="#RegionReq">RegionReq</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>CreateRegionByParam - Region 생성</p>
<h3 id="CIMApi.DeleteCloudDriver">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=9989:10053#L369">DeleteCloudDriver</a>&nbsp;<a class="permalink" href="#CIMApi.DeleteCloudDriver">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) DeleteCloudDriver(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteCloudDriver - Cloud Driver 삭제</p>
<h3 id="CIMApi.DeleteCloudDriverByParam">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=10275:10353#L379">DeleteCloudDriverByParam</a>&nbsp;<a class="permalink" href="#CIMApi.DeleteCloudDriverByParam">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) DeleteCloudDriverByParam(driverName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteCloudDriverByParam - Cloud Driver 삭제</p>
<h3 id="CIMApi.DeleteConnectionConfig">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=17205:17274#L633">DeleteConnectionConfig</a>&nbsp;<a class="permalink" href="#CIMApi.DeleteConnectionConfig">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) DeleteConnectionConfig(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteConnectionConfig - Connection Config 삭제</p>
<h3 id="CIMApi.DeleteConnectionConfigByParam">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=17511:17594#L643">DeleteConnectionConfigByParam</a>&nbsp;<a class="permalink" href="#CIMApi.DeleteConnectionConfigByParam">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) DeleteConnectionConfigByParam(configName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteConnectionConfigByParam - Connection Config 삭제</p>
<h3 id="CIMApi.DeleteCredential">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=12393:12456#L457">DeleteCredential</a>&nbsp;<a class="permalink" href="#CIMApi.DeleteCredential">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) DeleteCredential(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteCredential - Credential 삭제</p>
<h3 id="CIMApi.DeleteCredentialByParam">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=12674:12755#L467">DeleteCredentialByParam</a>&nbsp;<a class="permalink" href="#CIMApi.DeleteCredentialByParam">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) DeleteCredentialByParam(credentialName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteCredentialByParam - Credential 삭제</p>
<h3 id="CIMApi.DeleteRegion">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=14699:14758#L545">DeleteRegion</a>&nbsp;<a class="permalink" href="#CIMApi.DeleteRegion">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) DeleteRegion(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteRegion - Region 삭제</p>
<h3 id="CIMApi.DeleteRegionByParam">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=14964:15037#L555">DeleteRegionByParam</a>&nbsp;<a class="permalink" href="#CIMApi.DeleteRegionByParam">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) DeleteRegionByParam(regionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>DeleteRegionByParam - Region 삭제</p>
<h3 id="CIMApi.GetCloudDriver">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=9282:9343#L344">GetCloudDriver</a>&nbsp;<a class="permalink" href="#CIMApi.GetCloudDriver">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetCloudDriver(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetCloudDriver - Cloud Driver 조회</p>
<h3 id="CIMApi.GetCloudDriverByParam">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=9559:9634#L354">GetCloudDriverByParam</a>&nbsp;<a class="permalink" href="#CIMApi.GetCloudDriverByParam">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetCloudDriverByParam(driverName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetCloudDriverByParam - Cloud Driver 조회</p>
<h3 id="CIMApi.GetConnectionConfig">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=16458:16524#L608">GetConnectionConfig</a>&nbsp;<a class="permalink" href="#CIMApi.GetConnectionConfig">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetConnectionConfig(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetConnectionConfig - Connection Config 조회</p>
<h3 id="CIMApi.GetConnectionConfigByParam">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=16755:16835#L618">GetConnectionConfigByParam</a>&nbsp;<a class="permalink" href="#CIMApi.GetConnectionConfigByParam">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetConnectionConfigByParam(configName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetConnectionConfigByParam - Connection Config 조회</p>
<h3 id="CIMApi.GetCredential">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=11684:11744#L432">GetCredential</a>&nbsp;<a class="permalink" href="#CIMApi.GetCredential">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetCredential(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetCredential - Credential 조회</p>
<h3 id="CIMApi.GetCredentialByParam">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=11956:12034#L442">GetCredentialByParam</a>&nbsp;<a class="permalink" href="#CIMApi.GetCredentialByParam">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetCredentialByParam(credentialName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetCredentialByParam - Credential 조회</p>
<h3 id="CIMApi.GetInType">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=7483:7529#L270">GetInType</a>&nbsp;<a class="permalink" href="#CIMApi.GetInType">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetInType() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetInType - 입력 문서 타입 값 조회</p>
<h3 id="CIMApi.GetJWTToken">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=4377:4425#L137">GetJWTToken</a>&nbsp;<a class="permalink" href="#CIMApi.GetJWTToken">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetJWTToken() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetJWTToken - JWT 인증 토큰 값 조회</p>
<h3 id="CIMApi.GetOutType">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=7952:7999#L292">GetOutType</a>&nbsp;<a class="permalink" href="#CIMApi.GetOutType">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetOutType() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetOutType - 출력 문서 타입 값 조회</p>
<h3 id="CIMApi.GetRegion">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=14034:14090#L520">GetRegion</a>&nbsp;<a class="permalink" href="#CIMApi.GetRegion">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetRegion(doc <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetRegion - Region 조회</p>
<h3 id="CIMApi.GetRegionByParam">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=14290:14360#L530">GetRegionByParam</a>&nbsp;<a class="permalink" href="#CIMApi.GetRegionByParam">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetRegionByParam(regionName <a href="/pkg/builtin/#string">string</a>) (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetRegionByParam - Region 조회</p>
<h3 id="CIMApi.GetServerAddr">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=2868:2918#L80">GetServerAddr</a>&nbsp;<a class="permalink" href="#CIMApi.GetServerAddr">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetServerAddr() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetServerAddr - Spider 서버 주소 값 조회</p>
<h3 id="CIMApi.GetTLSCA">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=3313:3358#L99">GetTLSCA</a>&nbsp;<a class="permalink" href="#CIMApi.GetTLSCA">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetTLSCA() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetTLSCA - TLS CA 값 조회</p>
<h3 id="CIMApi.GetTimeout">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=3658:3712#L114">GetTimeout</a>&nbsp;<a class="permalink" href="#CIMApi.GetTimeout">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) GetTimeout() (<a href="/pkg/time/">time</a>.<a href="/pkg/time/#Duration">Duration</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>GetTimeout - Timeout 값 조회</p>
<h3 id="CIMApi.ListCloudDriver">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=9049:9101#L335">ListCloudDriver</a>&nbsp;<a class="permalink" href="#CIMApi.ListCloudDriver">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) ListCloudDriver() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListCloudDriver -Cloud Driver 목록</p>
<h3 id="CIMApi.ListCloudOS">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=8062:8110#L297">ListCloudOS</a>&nbsp;<a class="permalink" href="#CIMApi.ListCloudOS">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) ListCloudOS() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListCloudOS -Cloud OS 목록</p>
<h3 id="CIMApi.ListConnectionConfig">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=16205:16262#L599">ListConnectionConfig</a>&nbsp;<a class="permalink" href="#CIMApi.ListConnectionConfig">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) ListConnectionConfig() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListConnectionConfig - Connection Config 목록</p>
<h3 id="CIMApi.ListCredential">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=11456:11507#L423">ListCredential</a>&nbsp;<a class="permalink" href="#CIMApi.ListCredential">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) ListCredential() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListCredential -Credential 목록</p>
<h3 id="CIMApi.ListRegion">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=13822:13869#L511">ListRegion</a>&nbsp;<a class="permalink" href="#CIMApi.ListRegion">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) ListRegion() (<a href="/pkg/builtin/#string">string</a>, <a href="/pkg/builtin/#error">error</a>)</pre>
<p>ListRegion - Region 목록</p>
<h3 id="CIMApi.Open">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=6346:6377#L212">Open</a>&nbsp;<a class="permalink" href="#CIMApi.Open">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) Open() <a href="/pkg/builtin/#error">error</a></pre>
<p>Open - 연결 설정</p>
<h3 id="CIMApi.SetConfigPath">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=4693:4750#L149">SetConfigPath</a>&nbsp;<a class="permalink" href="#CIMApi.SetConfigPath">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) SetConfigPath(configFile <a href="/pkg/builtin/#string">string</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetConfigPath - 환경설정 파일 설정</p>
<h3 id="CIMApi.SetInType">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=7158:7203#L253">SetInType</a>&nbsp;<a class="permalink" href="#CIMApi.SetInType">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) SetInType(in <a href="/pkg/builtin/#string">string</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetInType - 입력 문서 타입 설정 (json/yaml)</p>
<h3 id="CIMApi.SetJWTToken">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=3805:3855#L119">SetJWTToken</a>&nbsp;<a class="permalink" href="#CIMApi.SetJWTToken">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) SetJWTToken(token <a href="/pkg/builtin/#string">string</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetJWTToken - JWT 인증 토큰 설정</p>
<h3 id="CIMApi.SetOutType">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=7615:7662#L275">SetOutType</a>&nbsp;<a class="permalink" href="#CIMApi.SetOutType">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) SetOutType(out <a href="/pkg/builtin/#string">string</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetOutType - 출력 문서 타입 설정 (json/yaml)</p>
<h3 id="CIMApi.SetServerAddr">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=2642:2693#L70">SetServerAddr</a>&nbsp;<a class="permalink" href="#CIMApi.SetServerAddr">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) SetServerAddr(addr <a href="/pkg/builtin/#string">string</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetServerAddr - Spider 서버 주소 설정</p>
<h3 id="CIMApi.SetTLSCA">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=3000:3051#L85">SetTLSCA</a>&nbsp;<a class="permalink" href="#CIMApi.SetTLSCA">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) SetTLSCA(tlsCAFile <a href="/pkg/builtin/#string">string</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetTLSCA - TLS CA 설정</p>
<h3 id="CIMApi.SetTimeout">func (*CIMApi)&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=3504:3562#L108">SetTimeout</a>&nbsp;<a class="permalink" href="#CIMApi.SetTimeout">&para;</a></h3>
<pre>func (cim *<a href="#CIMApi">CIMApi</a>) SetTimeout(timeout <a href="/pkg/time/">time</a>.<a href="/pkg/time/#Duration">Duration</a>) <a href="/pkg/builtin/#error">error</a></pre>
<p>SetTimeout - Timeout 설정</p>
<h2 id="CloudDriverReq">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=1263:1503#L38">CloudDriverReq</a>&nbsp;<a class="permalink" href="#CloudDriverReq">&para;</a></h2>
<p>CloudDriverReq - Cloud Driver 정보 생성 요청 구조 정의</p>
<pre>type CloudDriverReq struct {
<span id="CloudDriverReq.DriverName"></span>    DriverName        <a href="/pkg/builtin/#string">string</a> `yaml:"DriverName" json:"DriverName"`
<span id="CloudDriverReq.ProviderName"></span>    ProviderName      <a href="/pkg/builtin/#string">string</a> `yaml:"ProviderName" json:"ProviderName"`
<span id="CloudDriverReq.DriverLibFileName"></span>    DriverLibFileName <a href="/pkg/builtin/#string">string</a> `yaml:"DriverLibFileName" json:"DriverLibFileName"`
}</pre>
<h2 id="ConnectionConfigReq">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=2205:2557#L59">ConnectionConfigReq</a>&nbsp;<a class="permalink" href="#ConnectionConfigReq">&para;</a></h2>
<p>ConnectionConfigReq - Connection Config 정보 생성 요청 구조 정의</p>
<pre>type ConnectionConfigReq struct {
<span id="ConnectionConfigReq.ConfigName"></span>    ConfigName     <a href="/pkg/builtin/#string">string</a> `yaml:"ConfigName" json:"ConfigName"`
<span id="ConnectionConfigReq.ProviderName"></span>    ProviderName   <a href="/pkg/builtin/#string">string</a> `yaml:"ProviderName" json:"ProviderName"`
<span id="ConnectionConfigReq.DriverName"></span>    DriverName     <a href="/pkg/builtin/#string">string</a> `yaml:"DriverName" json:"DriverName"`
<span id="ConnectionConfigReq.CredentialName"></span>    CredentialName <a href="/pkg/builtin/#string">string</a> `yaml:"CredentialName" json:"CredentialName"`
<span id="ConnectionConfigReq.RegionName"></span>    RegionName     <a href="/pkg/builtin/#string">string</a> `yaml:"RegionName" json:"RegionName"`
}</pre>
<h2 id="CredentialReq">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=1570:1824#L45">CredentialReq</a>&nbsp;<a class="permalink" href="#CredentialReq">&para;</a></h2>
<p>CredentialReq - Credential 정보 생성 요청 구조 정의</p>
<pre>type CredentialReq struct {
<span id="CredentialReq.CredentialName"></span>    CredentialName   <a href="/pkg/builtin/#string">string</a>     `yaml:"CredentialName" json:"CredentialName"`
<span id="CredentialReq.ProviderName"></span>    ProviderName     <a href="/pkg/builtin/#string">string</a>     `yaml:"ProviderName" json:"ProviderName"`
<span id="CredentialReq.KeyValueInfoList"></span>    KeyValueInfoList []<a href="#KeyValue">KeyValue</a> `yaml:"KeyValueInfoList" json:"KeyValueInfoList"`
}</pre>
<h2 id="ImageInfo">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=1363:1427#L40">ImageInfo</a>&nbsp;<a class="permalink" href="#ImageInfo">&para;</a></h2>
<p>ImageInfo - Image 정보 구조 정의</p>
<pre>type ImageInfo struct {
<span id="ImageInfo.Name"></span>    Name <a href="/pkg/builtin/#string">string</a> `yaml:"Name" json:"Name"`
}</pre>
<h2 id="ImageReq">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=1165:1319#L34">ImageReq</a>&nbsp;<a class="permalink" href="#ImageReq">&para;</a></h2>
<p>ImageReq - Image 정보 생성 요청 구조 정의</p>
<pre>type ImageReq struct {
<span id="ImageReq.ConnectionName"></span>    ConnectionName <a href="/pkg/builtin/#string">string</a>    `yaml:"ConnectionName" json:"ConnectionName"`
<span id="ImageReq.ReqInfo"></span>    ReqInfo        <a href="#ImageInfo">ImageInfo</a> `yaml:"ReqInfo" json:"ReqInfo"`
}</pre>
<h2 id="KeyInfo">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=3455:3517#L99">KeyInfo</a>&nbsp;<a class="permalink" href="#KeyInfo">&para;</a></h2>
<p>KeyInfo - Key 정보 구조 정의</p>
<pre>type KeyInfo struct {
<span id="KeyInfo.Name"></span>    Name <a href="/pkg/builtin/#string">string</a> `yaml:"Name" json:"Name"`
}</pre>
<h2 id="KeyReq">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=3267:3415#L93">KeyReq</a>&nbsp;<a class="permalink" href="#KeyReq">&para;</a></h2>
<p>KeyReq - Key Pair 정보 생성 요청 구조 정의</p>
<pre>type KeyReq struct {
<span id="KeyReq.ConnectionName"></span>    ConnectionName <a href="/pkg/builtin/#string">string</a>  `yaml:"ConnectionName" json:"ConnectionName"`
<span id="KeyReq.ReqInfo"></span>    ReqInfo        <a href="#KeyInfo">KeyInfo</a> `yaml:"ReqInfo" json:"ReqInfo"`
}</pre>
<h2 id="KeyValue">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=1089:1193#L32">KeyValue</a>&nbsp;<a class="permalink" href="#KeyValue">&para;</a></h2>
<p>KeyValue - Key / Value 구조 정의</p>
<pre>type KeyValue struct {
<span id="KeyValue.Key"></span>    Key   <a href="/pkg/builtin/#string">string</a> `yaml:"Key" json:"Key"`
<span id="KeyValue.Value"></span>    Value <a href="/pkg/builtin/#string">string</a> `yaml:"Value" json:"Value"`
}</pre>
<h2 id="RegionReq">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/cim.go?s=1883:2125#L52">RegionReq</a>&nbsp;<a class="permalink" href="#RegionReq">&para;</a></h2>
<p>RegionReq - Region 정보 생성 요청 구조 정의</p>
<pre>type RegionReq struct {
<span id="RegionReq.RegionName"></span>    RegionName       <a href="/pkg/builtin/#string">string</a>     `yaml:"RegionName" json:"RegionName"`
<span id="RegionReq.ProviderName"></span>    ProviderName     <a href="/pkg/builtin/#string">string</a>     `yaml:"ProviderName" json:"ProviderName"`
<span id="RegionReq.KeyValueInfoList"></span>    KeyValueInfoList []<a href="#KeyValue">KeyValue</a> `yaml:"KeyValueInfoList" json:"KeyValueInfoList"`
}</pre>
<h2 id="SSHRUNReq">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=4407:4658#L124">SSHRUNReq</a>&nbsp;<a class="permalink" href="#SSHRUNReq">&para;</a></h2>
<p>SSHRUNReq - SSH 실행 요청 구조 정의</p>
<pre>type SSHRUNReq struct {
<span id="SSHRUNReq.UserName"></span>    UserName   <a href="/pkg/builtin/#string">string</a>   `yaml:"UserName" json:"UserName"`
<span id="SSHRUNReq.PrivateKey"></span>    PrivateKey []<a href="/pkg/builtin/#string">string</a> `yaml:"PrivateKey" json:"PrivateKey"`
<span id="SSHRUNReq.ServerPort"></span>    ServerPort <a href="/pkg/builtin/#string">string</a>   `yaml:"ServerPort" json:"ServerPort"`
<span id="SSHRUNReq.Command"></span>    Command    <a href="/pkg/builtin/#string">string</a>   `yaml:"Command" json:"Command"`
}</pre>
<h2 id="SecurityInfo">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=2553:2859#L76">SecurityInfo</a>&nbsp;<a class="permalink" href="#SecurityInfo">&para;</a></h2>
<p>SecurityInfo - Security 정보 구조 정의</p>
<pre>type SecurityInfo struct {
<span id="SecurityInfo.Name"></span>    Name          <a href="/pkg/builtin/#string">string</a>              `yaml:"Name" json:"Name"`
<span id="SecurityInfo.VPCName"></span>    VPCName       <a href="/pkg/builtin/#string">string</a>              `yaml:"VPCName" json:"VPCName"`
<span id="SecurityInfo.Direction"></span>    Direction     <a href="/pkg/builtin/#string">string</a>              `yaml:"Direction" json:"Direction"`
<span id="SecurityInfo.SecurityRules"></span>    SecurityRules *[]<a href="#SecurityRuleInfo">SecurityRuleInfo</a> `yaml:"SecurityRules" json:"SecurityRules"`
}</pre>
<h2 id="SecurityReq">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=2340:2503#L70">SecurityReq</a>&nbsp;<a class="permalink" href="#SecurityReq">&para;</a></h2>
<p>SecurityReq - Security 정보 생성 요청 구조 정의</p>
<pre>type SecurityReq struct {
<span id="SecurityReq.ConnectionName"></span>    ConnectionName <a href="/pkg/builtin/#string">string</a>       `yaml:"ConnectionName" json:"ConnectionName"`
<span id="SecurityReq.ReqInfo"></span>    ReqInfo        <a href="#SecurityInfo">SecurityInfo</a> `yaml:"ReqInfo" json:"ReqInfo"`
}</pre>
<h2 id="SecurityRuleInfo">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=2918:3209#L84">SecurityRuleInfo</a>&nbsp;<a class="permalink" href="#SecurityRuleInfo">&para;</a></h2>
<p>SecurityRuleInfo - Security Rule 정보 구조 정의</p>
<pre>type SecurityRuleInfo struct {
<span id="SecurityRuleInfo.FromPort"></span>    FromPort   <a href="/pkg/builtin/#string">string</a> `yaml:"FromPort" json:"FromPort"`
<span id="SecurityRuleInfo.ToPort"></span>    ToPort     <a href="/pkg/builtin/#string">string</a> `yaml:"ToPort" json:"ToPort"`
<span id="SecurityRuleInfo.IPProtocol"></span>    IPProtocol <a href="/pkg/builtin/#string">string</a> `yaml:"IPProtocol" json:"IPProtocol"`
<span id="SecurityRuleInfo.Direction"></span>    Direction  <a href="/pkg/builtin/#string">string</a> `yaml:"Direction" json:"Direction"`
<span id="SecurityRuleInfo.CIDR"></span>    CIDR       <a href="/pkg/builtin/#string">string</a> `yaml:"CIDR" json:"CIDR"`
}</pre>
<h2 id="SubnetInfo">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=1935:2059#L58">SubnetInfo</a>&nbsp;<a class="permalink" href="#SubnetInfo">&para;</a></h2>
<p>SubnetInfo - Subnet 정보 구조 정의</p>
<pre>type SubnetInfo struct {
<span id="SubnetInfo.Name"></span>    Name      <a href="/pkg/builtin/#string">string</a> `yaml:"Name" json:"Name"`
<span id="SubnetInfo.IPv4_CIDR"></span>    IPv4_CIDR <a href="/pkg/builtin/#string">string</a> `yaml:"IPv4_CIDR" json:"IPv4_CIDR"`
}</pre>
<h2 id="SubnetReq">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=2061:2277#L63">SubnetReq</a>&nbsp;<a class="permalink" href="#SubnetReq">&para;</a></h2>
<pre>type SubnetReq struct {
<span id="SubnetReq.ConnectionName"></span>    ConnectionName <a href="/pkg/builtin/#string">string</a>     `yaml:"ConnectionName" json:"ConnectionName"`
<span id="SubnetReq.VPCName"></span>    VPCName        <a href="/pkg/builtin/#string">string</a>     `yaml:"VPCName" json:"VPCName"`
<span id="SubnetReq.ReqInfo"></span>    ReqInfo        <a href="#SubnetInfo">SubnetInfo</a> `yaml:"ReqInfo" json:"ReqInfo"`
}</pre>
<h2 id="VMInfo">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=3750:4358#L110">VMInfo</a>&nbsp;<a class="permalink" href="#VMInfo">&para;</a></h2>
<p>VMInfo - VM 정보 구조 정의</p>
<pre>type VMInfo struct {
<span id="VMInfo.Name"></span>    Name               <a href="/pkg/builtin/#string">string</a>   `yaml:"Name" json:"Name"`
<span id="VMInfo.ImageName"></span>    ImageName          <a href="/pkg/builtin/#string">string</a>   `yaml:"ImageName" json:"ImageName"`
<span id="VMInfo.VPCName"></span>    VPCName            <a href="/pkg/builtin/#string">string</a>   `yaml:"VPCName" json:"VPCName"`
<span id="VMInfo.SubnetName"></span>    SubnetName         <a href="/pkg/builtin/#string">string</a>   `yaml:"SubnetName" json:"SubnetName"`
<span id="VMInfo.SecurityGroupNames"></span>    SecurityGroupNames []<a href="/pkg/builtin/#string">string</a> `yaml:"SecurityGroupNames" json:"SecurityGroupNames"`
<span id="VMInfo.VMSpecName"></span>    VMSpecName         <a href="/pkg/builtin/#string">string</a>   `yaml:"VMSpecName" json:"VMSpecName"`
<span id="VMInfo.KeyPairName"></span>    KeyPairName        <a href="/pkg/builtin/#string">string</a>   `yaml:"KeyPairName" json:"KeyPairName"`

<span id="VMInfo.VMUserId"></span>    VMUserId     <a href="/pkg/builtin/#string">string</a> `yaml:"VMUserId" json:"VMUserId"`
<span id="VMInfo.VMUserPasswd"></span>    VMUserPasswd <a href="/pkg/builtin/#string">string</a> `yaml:"VMUserPasswd" json:"VMUserPasswd"`
}</pre>
<h2 id="VMReq">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=3568:3713#L104">VMReq</a>&nbsp;<a class="permalink" href="#VMReq">&para;</a></h2>
<p>VMReq - VM 정보 생성 요청 구조 정의</p>
<pre>type VMReq struct {
<span id="VMReq.ConnectionName"></span>    ConnectionName <a href="/pkg/builtin/#string">string</a> `yaml:"ConnectionName" json:"ConnectionName"`
<span id="VMReq.ReqInfo"></span>    ReqInfo        <a href="#VMInfo">VMInfo</a> `yaml:"ReqInfo" json:"ReqInfo"`
}</pre>
<h2 id="VPCInfo">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=1668:1889#L51">VPCInfo</a>&nbsp;<a class="permalink" href="#VPCInfo">&para;</a></h2>
<p>VPCInfo - VPC 정보 구조 정의</p>
<pre>type VPCInfo struct {
<span id="VPCInfo.Name"></span>    Name           <a href="/pkg/builtin/#string">string</a>        `yaml:"Name" json:"Name"`
<span id="VPCInfo.IPv4_CIDR"></span>    IPv4_CIDR      <a href="/pkg/builtin/#string">string</a>        `yaml:"IPv4_CIDR" json:"IPv4_CIDR"`
<span id="VPCInfo.SubnetInfoList"></span>    SubnetInfoList *[]<a href="#SubnetInfo">SubnetInfo</a> `yaml:"SubnetInfoList" json:"SubnetInfoList"`
}</pre>
<h2 id="VPCReq">type&nbsp;<a href="/src/github.com/cloud-barista/cb-spider/interface/api/ccm.go?s=1480:1628#L45">VPCReq</a>&nbsp;<a class="permalink" href="#VPCReq">&para;</a></h2>
<p>VPCReq - VPC 정보 생성 요청 구조 정의</p>
<pre>type VPCReq struct {
<span id="VPCReq.ConnectionName"></span>    ConnectionName <a href="/pkg/builtin/#string">string</a>  `yaml:"ConnectionName" json:"ConnectionName"`
<span id="VPCReq.ReqInfo"></span>    ReqInfo        <a href="#VPCInfo">VPCInfo</a> `yaml:"ReqInfo" json:"ReqInfo"`
}</pre>
<div class="pkg-dir">&nbsp;</div>
<div id="footer">Build version go1.10.<br />Except as&nbsp;<a href="https://developers.google.com/site-policies#restrictions">noted</a>, the content of this page is licensed under the Creative Commons Attribution 3.0 License, and code is licensed under a&nbsp;<a href="/LICENSE">BSD license</a>.<br /><a href="/doc/tos.html">Terms of Service</a>&nbsp;|&nbsp;<a href="http://www.google.com/intl/en/policies/privacy/">Privacy Policy</a></div>
</div>
</div>
<!--EndFragment-->