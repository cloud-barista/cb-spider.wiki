# RDBMS Management Guide

> **Language**: [English](#) | [한국어](RDBMS‐Management‐Guide(KR))

### 1. CB-Spider RDBMS Overview
- CB-Spider provides a unified interface for controlling managed RDBMS services across multiple CSPs.
- This guide currently focuses on the MySQL engine examples and covers the following features:
  - Create, get, list, and delete RDBMS instances
  - Retrieve RDBMS meta information such as supported versions, storage options, and capabilities
  - Create, list, and delete databases inside an RDBMS instance
  - Register, unregister, and directly delete existing CSP RDBMS instances
- Because standard SQL-based internal database management is provided differently across CSPs and is difficult to handle consistently, CB-Spider provides an abstracted internal database management API.

#### 1.1 Terminology
- RDBMS instance: A managed database server unit provisioned on a CSP.
- RDBMS meta information: CSP-specific capability data used before creating an RDBMS instance, such as supported versions, specs, storage options, and network requirements.
- Database: A logical database unit created and managed inside an RDBMS instance.

<br>

### 2. RDBMS Configuration Components
- The main input fields for creating a MySQL RDBMS instance are:
  - Basic identity: Name, ConnectionName
  - Engine: DBEngine=mysql, DBEngineVersion
  - Spec and storage: DBInstanceSpec, StorageSize, StorageType (optional)
  - Network: VPCName, SubnetNames (required by some CSPs), SecurityGroupNames (required by some CSPs)
  - Authentication: MasterUserName, MasterUserPassword
  - Access and operation options: PublicAccess, HighAvailability, DeletionProtection, BackupRetentionDays

- RDBMS status values (RDBMSStatus):
  - Creating, Available, Deleting, Stopped, Error

<br>

### 3. MySQL Coverage and Validation Status
- The MySQL create/get/delete workflow is validated through the multi-CSP test scripts in `test/rdbms-mysql-test`.
- Default test instance name: `cb-spider-mysql-test`
- For detailed test procedures and environment setup, see: [rdbms-mysql-test README](https://github.com/cloud-barista/cb-spider/blob/master/test/rdbms-mysql-test/README.md)

| CSP | MySQL Version | Example Spec | Example Storage | Network Note |
|:---:|:--------------|:-------------|:----------------|:-------------|
| AWS | 8.0 | db.t3.medium | 100GB | Requires 2 subnets in different AZs |
| Azure | 8.0.21 | Standard_B1ms | 20GB | Subnet not used |
| GCP | 8.0 | db-custom-2-8192 | 20GB | Subnet not used |
| Alibaba | 8.0 | mysql.n4.large.1 | 20GB | Subnet required |
| Tencent | 8.0 | 8000 (MB) | 50GB | Subnet required |
| IBM | 8.4 | multitenant | 30GB | Subnet not used |
| OpenStack | 5.7.29 | m1.small | 20GB | Subnet not used |
| NCP | 8.0.36 | SVR.VDBAS... | CSP-managed | Subnet required |
| NHN | MYSQL_V8408 | m2.c2m4 | 20GB | Subnet required |

<br>

### 4. CB-Spider RDBMS Instance Management API (MySQL examples)
- The following APIs are used under the `/spider` base path.
- Reference: Swagger guide ([Swagger-Guide](https://github.com/cloud-barista/cb-spider/wiki/Swagger-Guide))

#### 4.1 Basic RDBMS Instance Management

```
POST   /spider/rdbms                              - Create RDBMS
GET    /spider/rdbms?ConnectionName={conn}        - List RDBMS
GET    /spider/rdbms/{Name}?ConnectionName={conn} - Get RDBMS
DELETE /spider/rdbms/{Name}                       - Delete RDBMS (requires ConnectionName in body)
```

#### 4.2 Database Management Inside an RDBMS Instance

```
GET    /spider/rdbms/{Name}/databases             - List Databases
POST   /spider/rdbms/{Name}/databases             - Create Database
DELETE /spider/rdbms/{Name}/databases/{DBName}    - Delete Database
```

#### 4.3 Meta, Registration, and Extended Management

```
GET    /spider/rdbmsmetainfo                   - Get RDBMS MetaInfo (ConnectionName, DBEngine)
POST   /spider/regrdbms                        - Register existing CSP RDBMS
DELETE /spider/regrdbms/{Name}                 - Unregister RDBMS
DELETE /spider/csprdbms/{Id}                   - Delete CSP RDBMS directly
GET    /spider/getrdbmsowner                   - Get owner VPC by CSP RDBMS ID
GET    /spider/allrdbms                        - List all RDBMS (CB-Spider/CSP/mapped)
GET    /spider/allrdbmsinfo                    - List all RDBMS info
GET    /spider/countrdbms                      - Count all RDBMS
GET    /spider/countrdbms/{ConnectionName}     - Count RDBMS by connection
```

- Request format notes (based on current `swagger.yaml`)
  - `DELETE /spider/rdbms/{Name}`: `ConnectionName` is required in body, and query `force` is supported as optional.
  - `GET/POST /spider/rdbms/{Name}/databases`, `DELETE /spider/rdbms/{Name}/databases/{DBName}`: use body `RDBMSDatabaseRequest` (minimum required field: `ConnectionName`).

<br>

### 5. Key Request and Response Fields

#### 5.1 Main Fields in RDBMS Instance Create Request (RDBMSCreateRequest.ReqInfo)

| Field | Description | Example |
|------|------|------|
| Name | RDBMS instance name | cb-spider-mysql-test |
| VPCName | Target VPC name | vpc-01 |
| DBEngine | DB engine | mysql |
| DBEngineVersion | Engine version | 8.0 |
| DBInstanceSpec | Instance spec | db.t3.medium |
| StorageSize | Storage size (GB) | 100 |
| StorageType | Storage type (optional) | gp2 |
| SubnetNames | List of subnets (required by some CSPs) | [subnet-01, subnet-02] |
| SecurityGroupNames | List of security groups (required by some CSPs) | [sg-01] |
| MasterUserName | Admin username | myadmin |
| MasterUserPassword | Admin password | Password123! |
| PublicAccess | Whether public access is enabled | true |
| HighAvailability | Whether HA is enabled | false |
| DeletionProtection | Whether deletion protection is enabled | false |
| BackupRetentionDays | Backup retention days (optional) | 7 |
| Iops | Provisioned IOPS (used by some storage types) | 3000 |

#### 5.2 Main Fields in RDBMS Instance Get Response (RDBMSInfo)

| Field | Description |
|------|------|
| IId (NameId, SystemId) | User-defined name and CSP system ID |
| Status | Creating/Available/Deleting/Stopped/Error |
| Endpoint, Port | DB connection endpoint and port |
| DBEngine, DBEngineVersion | Engine and version |
| DBInstanceSpec | Instance spec |
| StorageSize, StorageType | Storage size and type |
| PublicAccess | Public access setting |
| VpcIID, SubnetIIDs, SecurityGroupIIDs | Network identity information |
| KeyValueList | CSP-specific extended information |

<br>

### 6. Recommended RDBMS Instance Operation Flow (MySQL examples)
1. Retrieve RDBMS Meta Information
- Use `/spider/rdbmsmetainfo` to check supported versions, `StorageTypeOptions`, `RequiresSubnet`, and `RequiresSecurityGroup` for the target CSP.

2. Build the Create Request
- Set the required fields in `ReqInfo`: `Name`, `DBEngine`, `DBEngineVersion`, `DBInstanceSpec`, `MasterUserName`, `MasterUserPassword`, `StorageSize`, and `VPCName`.
- Add `SubnetNames` and `SecurityGroupNames` if required by the CSP.

3. Create and Poll Status
- Call `POST /spider/rdbms`, then repeatedly call `GET /spider/rdbms/{Name}?ConnectionName=...`.
- Wait until the instance reaches the abstracted CB-Spider status `Available`.

4. Get or List Instances
- Get one: `GET /spider/rdbms/{Name}?ConnectionName=...`
- List all in a connection: `GET /spider/rdbms?ConnectionName=...`

5. Manage Databases Inside the RDBMS
- Use the database list/create/delete APIs.
- Depending on the CSP/driver implementation path, `MasterUserPassword` may additionally be required in the request body.

6. Delete the Instance
- Call `DELETE /spider/rdbms/{Name}` with `ConnectionName` in the request body.
- Poll until the instance is fully removed.

<br>

### 7. API Examples (MySQL, RDBMS instance)

#### 7.1 Get MetaInfo

```bash
curl -u admin:your-secure-password -sX GET \
  "http://localhost:1024/spider/rdbmsmetainfo?ConnectionName=aws-config01&DBEngine=mysql" | jq
```

#### 7.2 Create MySQL (AWS example)

```bash
curl -u admin:your-secure-password -sX POST http://localhost:1024/spider/rdbms \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "ReqInfo": {
      "Name": "cb-spider-mysql-test",
      "VPCName": "vpc-01",
      "DBEngine": "mysql",
      "DBEngineVersion": "8.0",
      "DBInstanceSpec": "db.t3.medium",
      "StorageSize": "100",
      "SubnetNames": ["subnet-01", "subnet-02"],
      "SecurityGroupNames": ["sg-01"],
      "MasterUserName": "myadmin",
      "MasterUserPassword": "Password123!",
      "PublicAccess": true
    }
  }' | jq
```

#### 7.3 Get RDBMS Instance

```bash
curl -u admin:your-secure-password -sX GET \
  "http://localhost:1024/spider/rdbms/cb-spider-mysql-test?ConnectionName=aws-config01" | jq
```

#### 7.4 Create, List, and Delete a Database

```bash
# Create Database
curl -u admin:your-secure-password -sX POST \
  http://localhost:1024/spider/rdbms/cb-spider-mysql-test/databases \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "DatabaseName": "mydb",
    "MasterUserPassword": "Password123!"
  }' | jq

# List Databases
curl -u admin:your-secure-password -sX GET \
  http://localhost:1024/spider/rdbms/cb-spider-mysql-test/databases \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "MasterUserPassword": "Password123!"
  }' | jq

# Delete Database
curl -u admin:your-secure-password -sX DELETE \
  http://localhost:1024/spider/rdbms/cb-spider-mysql-test/databases/mydb \
  -H 'Content-Type: application/json' \
  -d '{
    "ConnectionName": "aws-config01",
    "MasterUserPassword": "Password123!"
  }' | jq
```

#### 7.5 Delete RDBMS Instance

```bash
curl -u admin:your-secure-password -sX DELETE \
  http://localhost:1024/spider/rdbms/cb-spider-mysql-test \
  -H 'Content-Type: application/json' \
  -d '{"ConnectionName": "aws-config01"}' | jq
```

---
