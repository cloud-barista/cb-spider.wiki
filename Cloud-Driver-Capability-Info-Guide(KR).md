# Cloud Driver Capability Info Guide

> **Language**: [English](Cloud-Driver-Capability-Info-Guide) | [한국어](#)

<br>

### 1. CB-Spider Cloud Driver Capability Info 개요
- 사용자는 Driver Capability 정보를 활용하여 현재 Connection의 Driver가 제공 가능한 자원 및 기능에 대한 지원 여부를 확인할 수 있다.
- CB-Spider를 활용하는 코드 내에서 현재 Connection의 특정 자원 제공 여부를 조건으로 제공하지 않는 CSP에 대한 대응 처리가 가능하다.

  <img width="750" alt="image" src="https://github.com/user-attachments/assets/9590b938-9ebf-451f-aa8a-0afa072617da">

<br>

### 2. CB-Spider Cloud Driver Capability Info API 및 제공 정보 규격
- 사용자는 다음과 같은 [CB-Spider REST API](https://cloud-barista.github.io/api/?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/master/api/swagger.yaml#/%5BCloud%20Driver%5D%20Capability/get-driver-capability)를 이용하여 Public Image 정보를 JSON 규격으로 제공 받는다. 
  ```
  GET /driver/capability     - Get Driver Capability Information
  ```
- 제공 되는 JSON 결과에 포함된 정보는 다음과 같다.

	속성 명칭 | 제공 정보 | 제공 값 예시
	-- | -- | --
	RegionZoneHandler | Driver가 RegionZone 정보 목록을 제공하는 핸들러 제공 여부 | `true`   or `false`
	PriceInfoHandler | Driver가 Price 정보 목록을 제공하는 핸들러 제공 여부 | `true`   or `false`
	QuotaInfoHandler | Driver가 Quota 정보 목록을 제공하는 핸들러 제공 여부 | `true`   or `false`
	ImageHandler | Driver가 Image 정보 목록을 제공하는 핸들러 제공 여부 | `true`   or `false`
	VMSpecHandler | Driver가 VM Spec 정보 목록을 제공하는 핸들러 제공 여부 | `true`   or `false`
	DBSpecHandler | Driver가 DB Spec 정보 목록을 제공하는 핸들러 제공 여부 | `true`   or `false`
	ZoneBasedControl | Driver가 자원들의 Zone-based Control 기능 제공 여부 | `true`   or `false`
	VPCHandler<br>   VPC_CIDR<br>   SINGLE_VPC<br>   EMULATED_VPC | Driver가 VPC 제어를 제공하는 핸들러 제공 여부<br>	 Driver가 VPC의 CIDR 정보를 제공하는 지 여부<br>   Driver가 단일 VPC를 제공하는 지 여부<br>   Driver가 Classic CSP 호환성을 위한 VPC Emulation 여부 | `true`   or `false`<br>   `true`   or `false`<br>   `true`   or `false`<br>   `true`   or `false`
	SecurityHandler | Driver가 Security Group 제어를 제공하는 핸들러 제공 여부 | `true`   or `false`
	KeyPairHandler | Driver가 KeyPair 제어를 제공하는 핸들러 제공 여부 | `true`   or `false`
	VMHandler | Driver가 VM 제어를 제공하는 핸들러 제공 여부 | `true`   or `false`
	DiskHandler | Driver가 Disk 제어를 제공하는 핸들러 제공 여부 | `true`   or `false`
	MyImageHandler | Driver가 MyImage 제어를 제공하는 핸들러 제공 여부 | `true`   or `false`
	PublicIPHandler | Driver가 PublicIP 제어를 제공하는 핸들러 제공 여부 | `true`   or `false`
	NICHandler | Driver가 NIC 제어를 제공하는 핸들러 제공 여부 | `true`   or `false`
	NLBHandler | Driver가 NLB 제어를 제공하는 핸들러 제공 여부 | `true`   or `false`
	ClusterHandler | Driver가 Cluster 제어를 제공하는 핸들러 제공 여부 | `true`   or `false`
	FileSystemHandler | Driver가 FileSystem 제어를 제공하는 핸들러 제공 여부 | `true`   or `false`
	RDBMSHandler<br>   RDBMSMySQLHandler<br>   RDBMSMariaDBHandler<br>   RDBMSPostgreSQLHandler | Driver가 RDBMS 제어를 제공하는 핸들러 제공 여부<br>   Driver가 MySQL DB 엔진(`DBEngine=mysql`)을 지원하는 지 여부<br>   Driver가 MariaDB DB 엔진(`DBEngine=mariadb`)을 지원하는 지 여부<br>   Driver가 PostgreSQL DB 엔진(`DBEngine=postgresql`)을 지원하는 지 여부 | `true`   or `false`<br>   `true`   or `false`<br>   `true`   or `false`<br>   `true`   or `false`
	TagHandler | Driver가 Tag 제어를 제공하는 핸들러 제공 여부 | `true`   or `false`
	TagSupportResourceType | Driver가 제공하는 Tag 자원 타입 목록 | `["vpc", "subnet", "vm"]`

<br>

### 3. CB-Spider Cloud Driver Capability Info API 및 제공 정보 예시
- AWS `aws-config01` Connection에 설정된 Driver의 Capability 정보 호출 API 및 제공 정보 예시가 다음과 같다.
  ```
  curl -sX 'GET' 'http://localhost:1024/spider/driver/capability?ConnectionName=aws-config01' | json_pp
  ```
	```
	{
	      "RegionZoneHandler" : true,
	      "PriceInfoHandler" : true,
	      "QuotaInfoHandler" : true,
	      "ImageHandler" : true,
	      "VMSpecHandler" : true,
	      "DBSpecHandler" : true,

	      "ZoneBasedControl" : true,

	      "VPCHandler" : true,
	      "VPC_CIDR" : true,
	      "SINGLE_VPC" : false,
	      "EMULATED_VPC" : false,

	      "SecurityHandler" : true,
	      "KeyPairHandler" : true,
	      "VMHandler" : true,
	      "DiskHandler" : true,
	      "MyImageHandler" : true,
	      "PublicIPHandler" : true,
	      "NICHandler" : false,
	      "NLBHandler" : true,

	      "ClusterHandler" : true,

	      "FileSystemHandler" : true,

	      "RDBMSHandler" : true,
	      "RDBMSMySQLHandler" : true,
	      "RDBMSMariaDBHandler" : true,
	      "RDBMSPostgreSQLHandler" : false,

	      "TagHandler" : true,
	      "TagSupportResourceType" : [
	         "vpc",
	         "subnet",
	         "sg",
	         "keypair",
	         "vm",
	         "nlb",
	         "disk",
	         "myimage",
	         "cluster",
	         "filesystem",
	         "rdbms"
	      ]
	}
	```
