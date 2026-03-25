### Related Links

- [CB-Spider Object Storage and S3 API Guide](Object-Storage-and-S3-API-Guide)
- [CB-Spider Object Storage S3 API Swagger UI](https://cloud-barista.github.io/api/?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/master/api/swagger.yaml#/%5BS3%20Object%20Storage%20Management%5D)

---

# CB-Spider Object Storage API Guide (SigV4 / awscurl)

CB-Spider provides AWS S3-compatible Object Storage API that enables unified management of Object Storage across various Cloud Service Providers (CSPs).

This guide uses **awscurl** (AWS Signature Version 4) for authentication. For the CB-Spider standard method using `curl` with `ConnectionName`, see [Object-Storage-API-Guide.md](Object-Storage-API-Guide.md).

## Authentication

CB-Spider SigV4 authentication encodes the spider username and connection name in the `--access_key` parameter:

```
--access_key "{username}@{ConnectionName}"
--secret_key "{password}"
```

**Example:**
```
--access_key "admin@aws-config01"
--secret_key "your-secure-password"
```

> **Install awscurl:** `pip install awscurl`

> **Note:** The `ConnectionName` is embedded in `--access_key`, so URLs do **not** need `?ConnectionName=...` query parameter.

> **Note on form uploads:** `awscurl` does not support `multipart/form-data` (`-F` flag). The [Upload Object (Form Data)](#upload-object-form-data) API is not available with awscurl.

> **Note on CORS preflight:** The [Test CORS with OPTIONS](#test-cors-with-options-request) example uses plain `curl` (no auth), as browsers send CORS preflight requests without credentials.

## Key Features

- **Multi-Cloud Support**: Unified management of Object Storage across AWS, IBM Cloud, GCP, and other CSPs
- **AWS S3 Compatibility**: Provides compatibility with existing AWS S3 tools and SDKs
- **PreSigned URL REST API**: Provides PreSigned URL generation REST API
- **Simple Authentication**: Easy authentication with ConnectionName parameter

## API List

### 1. Bucket Management
| Function | HTTP Method | Endpoint | Example |
|----------|:-----------:|----------|:-------:|
| List Buckets | GET | `/spider/s3` | [Example](#list-buckets) |
| Create Bucket | PUT | `/spider/s3/{bucket-name}` | [Example](#create-bucket) |
| Get Bucket Info | GET | `/spider/s3/{bucket-name}` | [Example](#get-bucket-info) |
| Check Bucket Exists | HEAD | `/spider/s3/{bucket-name}` | [Example](#check-bucket-exists-head) |
| Get Bucket Location | GET | `/spider/s3/{bucket-name}?location` | [Example](#get-bucket-location) |
| Delete Bucket | DELETE | `/spider/s3/{bucket-name}` | [Example](#delete-bucket) |

### 2. Object Management
| Function | HTTP Method | Endpoint | Example |
|----------|:-----------:|----------|:-------:|
| Upload Object (File) | PUT | `/spider/s3/{bucket-name}/{object-key}` | [Example](#upload-object-from-file) |
| Upload Object (Form) | POST | `/spider/s3/{bucket-name}` | [Example](#upload-object-form-data) |
| Download Object | GET | `/spider/s3/{bucket-name}/{object-key}` | [Example](#download-object) |
| Get Object Info | HEAD | `/spider/s3/{bucket-name}/{object-key}` | [Example](#get-object-info-head) |
| Delete Object | DELETE | `/spider/s3/{bucket-name}/{object-key}` | [Example](#delete-object) |
| Delete Multiple Objects | POST | `/spider/s3/{bucket-name}?delete` | [Example](#delete-multiple-objects) |

### 3. Multipart Upload
| Function | HTTP Method | Endpoint | Example |
|----------|:-----------:|----------|:-------:|
| Initiate Multipart Upload | POST | `/spider/s3/{bucket-name}/{object-key}?uploads` | [Example](#initiate-multipart-upload) |
| Upload Part | PUT | `/spider/s3/{bucket-name}/{object-key}?uploadId={id}&partNumber={num}` | [Example](#upload-part) |
| Complete Multipart Upload | POST | `/spider/s3/{bucket-name}/{object-key}?uploadId={id}` | [Example](#complete-multipart-upload) |
| Abort Multipart Upload | DELETE | `/spider/s3/{bucket-name}/{object-key}?uploadId={id}` | [Example](#abort-multipart-upload) |
| List Parts | GET | `/spider/s3/{bucket-name}/{object-key}?uploadId={id}&list-type=parts` | [Example](#list-parts) |
| List Multipart Uploads | GET | `/spider/s3/{bucket-name}?uploads` | [Example](#list-multipart-uploads) |

### 4. Versioning Management
| Function | HTTP Method | Endpoint | Example |
|----------|:-----------:|----------|:-------:|
| Get Bucket Versioning | GET | `/spider/s3/{bucket-name}?versioning` | [Example](#get-bucket-versioning) |
| Set Bucket Versioning | PUT | `/spider/s3/{bucket-name}?versioning` | [Example](#set-bucket-versioning) |
| List Object Versions | GET | `/spider/s3/{bucket-name}?versions` | [Example](#list-object-versions) |
| Delete Versioned Object | DELETE | `/spider/s3/{bucket-name}/{object-key}[?versionId=version-id]` | [Example](#delete-versioned-object) |

### 5. CORS Management
| Function | HTTP Method | Endpoint | Example |
|----------|:-----------:|----------|:-------:|
| Get Bucket CORS | GET | `/spider/s3/{bucket-name}?cors` | [Example](#get-cors-configuration) |
| Set Bucket CORS | PUT | `/spider/s3/{bucket-name}?cors` | [Example](#set-cors-configuration) |
| Delete Bucket CORS | DELETE | `/spider/s3/{bucket-name}?cors` | [Example](#delete-cors-configuration) |

### 6. CB-Spider Special Features
| Function | HTTP Method | Endpoint | Example |
|----------|:-----------:|----------|:-------:|
| Generate PreSigned URL (Download) | GET | `/spider/s3/presigned/download/{bucket-name}/{object-key}` | [Example](#generate-presigned-url-download) |
| Generate PreSigned URL (Upload) | GET | `/spider/s3/presigned/upload/{bucket-name}/{object-key}` | [Example](#generate-presigned-url-upload) |
| Force Empty Bucket | DELETE | `/spider/s3/{bucket-name}?empty` | [Example](#force-empty-bucket) |
| Force Delete Bucket | DELETE | `/spider/s3/{bucket-name}?force` | [Example](#force-delete-bucket) |

> Note: CB-Spider special features are unique to CB-Spider and not part of AWS S3 standard.

## API Usage Examples

---

## 1. Bucket Management

### List Buckets

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<ListAllMyBucketsResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <Owner>
    <ID>aws-config01</ID>
    <DisplayName>aws-config01</DisplayName>
  </Owner>
  <Buckets>
    <Bucket>
      <Name>spider-test-bucket</Name>
      <CreationDate>2026-03-24T14:02:22Z</CreationDate>
    </Bucket>
  </Buckets>
</ListAllMyBucketsResult>
```

### Create Bucket

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X PUT "http://localhost:1024/spider/s3/spider-test-bucket"
```

**Response:**
```
HTTP/1.1 200 OK
Location: /spider-test-bucket
Vary: Origin
X-Amz-Id-2: 1774361415
X-Amz-Request-Id: 1774361415
Date: Tue, 24 Mar 2026 14:10:15 GMT
Content-Length: 0
```

### Get Bucket Info

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3/spider-test-bucket"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<ListBucketResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <Name>spider-test-bucket</Name>
  <Prefix></Prefix>
  <Marker></Marker>
  <MaxKeys>1000</MaxKeys>
  <IsTruncated>false</IsTruncated>
</ListBucketResult>
```

### Check Bucket Exists (HEAD)

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X HEAD "http://localhost:1024/spider/s3/spider-test-bucket"
```

**Response for existing bucket:**
```
HTTP/1.1 200 OK
Vary: Origin
X-Amz-Id-2: 1774361019
X-Amz-Request-Id: 1774361019
Date: Tue, 24 Mar 2026 14:03:39 GMT
```

**Response for non-existing bucket:**
```
HTTP/1.1 403 Forbidden
```

### Get Bucket Location

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3/spider-test-bucket?location"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<LocationConstraint xmlns="http://s3.amazonaws.com/doc/2006-03-01/">ap-southeast-2</LocationConstraint>
```

### Delete Bucket

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774361418
X-Amz-Request-Id: 1774361418
Date: Tue, 24 Mar 2026 14:10:18 GMT
```

## 2. Object Management

### Upload Object (From File)

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X PUT "http://localhost:1024/spider/s3/spider-test-bucket/test-file.txt" \
  --data-binary -d @local-file.txt \
  -H "Content-Type: text/plain"
```

**Response:**
```
HTTP/1.1 200 OK
Etag: ae3d5aee551ae166d418bc55af3865b5
Vary: Origin
X-Amz-Id-2: 1774361020
X-Amz-Request-Id: 1774361020
Date: Tue, 24 Mar 2026 14:03:40 GMT
Content-Length: 0
```

### Upload Object (Form Data)

> **Not supported:** `awscurl` does not support `multipart/form-data` (`-F` flag). This API is not available with awscurl.

### Download Object

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3/spider-test-bucket/test-file.txt" \
  -o downloaded-file.txt
```

**Response:**
```
Hello CB-Spider S3 SigV4 Test!
```

### Get Object Info (HEAD)

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X HEAD "http://localhost:1024/spider/s3/spider-test-bucket/test-file.txt"
```

**Response:**
```
HTTP/1.1 200 OK
Content-Length: 31
Content-Type: text/plain; charset=utf-8
Etag: ae3d5aee551ae166d418bc55af3865b5
Last-Modified: Tue, 24 Mar 2026 14:03:44 GMT
Vary: Origin
X-Amz-Id-2: 1774361021
X-Amz-Request-Id: 1774361021
Date: Tue, 24 Mar 2026 14:03:41 GMT
```

### Delete Object

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket/test-file.txt"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774361022
X-Amz-Request-Id: 1774361022
Date: Tue, 24 Mar 2026 14:03:42 GMT
```

### Delete Multiple Objects

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X POST "http://localhost:1024/spider/s3/spider-test-bucket?delete" \
  -H "Content-Type: application/xml" \
  -d '<?xml version="1.0" encoding="UTF-8"?>
<Delete xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <Object>
    <Key>file1.txt</Key>
  </Object>
  <Object>
    <Key>file2.txt</Key>
  </Object>
  <Object>
    <Key>file3.txt</Key>
  </Object>
</Delete>'
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<DeleteResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <Deleted>
    <Key>file1.txt</Key>
  </Deleted>
  <Deleted>
    <Key>file2.txt</Key>
  </Deleted>
  <Deleted>
    <Key>file3.txt</Key>
  </Deleted>
</DeleteResult>
```

**Notes:**
- The `delete` query parameter is required
- Request body must be XML with proper namespace declaration
- Supports deleting multiple objects in a single request
- Returns detailed results for each deleted object

## 3. Multipart Upload

**Important Notes**:
- **Part Size Limit**: Each part (except the last one) must be at least 5MB in size for AWS S3 compatibility
- **ETag Format**: Multipart files have ETag format as `{hash}-{part_count}` (e.g., `50f9c71a2e1d2cd7706f6dfd0b12c9fd-3`)
- **Upload ID Lifecycle**: CB-Spider automatically invalidates Upload IDs after a period of inactivity (unlike AWS S3 standard where Upload IDs never expire). It's recommended to upload parts immediately after initiation

### Initiate Multipart Upload

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X POST "http://localhost:1024/spider/s3/spider-test-bucket/large-multipart-file.bin?uploads" \
  -H "Content-Type: application/octet-stream"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<InitiateMultipartUploadResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <Bucket>spider-test-bucket</Bucket>
  <Key>large-multipart-file.bin</Key>
  <UploadId>I0IgW6DHitIuc.iMWqoTBTTxAMB2hBczsbndV78_4.Gcul49Y5y.ADqwuhazXUUUJ76R0a8wBrsyeLwp4YU6_G3oUBePrhKvjlgfJRvlrw2zkin8_qv1Aum45.LYMdFAE93wfDzTo.Vh_XNOXmWGdg--</UploadId>
</InitiateMultipartUploadResult>
```

### Upload Part

```bash
# Upload Part 1 (6MB)
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X PUT "http://localhost:1024/spider/s3/spider-test-bucket/large-multipart-file.bin?uploadId=I0IgW6DHitIuc.iMWqoTBTTxAMB2hBczsbndV78_4.Gcul49Y5y.ADqwuhazXUUUJ76R0a8wBrsyeLwp4YU6_G3oUBePrhKvjlgfJRvlrw2zkin8_qv1Aum45.LYMdFAE93wfDzTo.Vh_XNOXmWGdg--&partNumber=1" \
  --data-binary -d @large-part1.bin \
  -H "Content-Type: application/octet-stream"
```

**Response:**
```
HTTP/1.1 200 OK
Etag: c853c31bc491fa878d4129c6089613ea
Vary: Origin
X-Amz-Id-2: 1774361183
X-Amz-Request-Id: 1774361183
Date: Tue, 24 Mar 2026 14:06:23 GMT
Content-Length: 0
```

### Complete Multipart Upload

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X POST "http://localhost:1024/spider/s3/spider-test-bucket/large-multipart-file.bin?uploadId=I0IgW6DHitIuc.iMWqoTBTTxAMB2hBczsbndV78_4.Gcul49Y5y.ADqwuhazXUUUJ76R0a8wBrsyeLwp4YU6_G3oUBePrhKvjlgfJRvlrw2zkin8_qv1Aum45.LYMdFAE93wfDzTo.Vh_XNOXmWGdg--" \
  -H "Content-Type: application/xml" \
  -d '<?xml version="1.0" encoding="UTF-8"?>
<CompleteMultipartUpload>
  <Part>
    <PartNumber>1</PartNumber>
    <ETag>"c853c31bc491fa878d4129c6089613ea"</ETag>
  </Part>
</CompleteMultipartUpload>'
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<CompleteMultipartUploadResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <Location>/spider-test-bucket/large-multipart-file.bin</Location>
  <Bucket>spider-test-bucket</Bucket>
  <Key>large-multipart-file.bin</Key>
  <ETag>c2f3559f4449ca8a0b1b4688283cdfa8-1</ETag>
</CompleteMultipartUploadResult>
```

**Note**: The ETag ending with `-1` indicates this file was assembled from 1 part.

### Abort Multipart Upload

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket/abort-test-file.bin?uploadId=yaVv5YkO6Y4SsbcZ9KsM8.xgijh7jBIagjseCEmqJ1eWZydcIbSwJK9Upa8E4aXeDXB7m7npXzjJZFML5Twofmhe5JxLn._y.k4xHVGwfFPXenk4q9CnWq_XWOmx2Y7jw9kyZQinkounkLyjHVz0ow--"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774361188
X-Amz-Request-Id: 1774361188
Date: Tue, 24 Mar 2026 14:06:28 GMT
```

### List Parts

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3/spider-test-bucket/large-multipart-file.bin?uploadId=I0IgW6DHitIuc.iMWqoTBTTxAMB2hBczsbndV78_4.Gcul49Y5y.ADqwuhazXUUUJ76R0a8wBrsyeLwp4YU6_G3oUBePrhKvjlgfJRvlrw2zkin8_qv1Aum45.LYMdFAE93wfDzTo.Vh_XNOXmWGdg--&list-type=parts"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<ListPartsResult>
  <Bucket>spider-test-bucket</Bucket>
  <Key>large-multipart-file.bin</Key>
  <UploadId>I0IgW6DHitIuc.iMWqoTBTTxAMB2hBczsbndV78_4.Gcul49Y5y.ADqwuhazXUUUJ76R0a8wBrsyeLwp4YU6_G3oUBePrhKvjlgfJRvlrw2zkin8_qv1Aum45.LYMdFAE93wfDzTo.Vh_XNOXmWGdg--</UploadId>
  <PartNumberMarker>0</PartNumberMarker>
  <NextPartNumberMarker>1</NextPartNumberMarker>
  <MaxParts>1000</MaxParts>
  <IsTruncated>false</IsTruncated>
  <Part>
    <PartNumber>1</PartNumber>
    <LastModified>2026-03-24T14:06:27Z</LastModified>
    <ETag>"c853c31bc491fa878d4129c6089613ea"</ETag>
    <Size>6291456</Size>
  </Part>
  <Initiator>
    <ID>arn:aws:iam::635484366616:user/powerkim</ID>
    <DisplayName>powerkim</DisplayName>
  </Initiator>
  <Owner>
    <ID>7d9f77b078e963b2aca023ffa7dc39a3cac3b138397f2214d2d66e33bee3384d</ID>
    <DisplayName></DisplayName>
  </Owner>
  <StorageClass>STANDARD</StorageClass>
</ListPartsResult>
```

**Optional Parameters:**
- `part-number-marker`: Start listing after this part number
- `max-parts`: Maximum number of parts to return (default: 1000)

### List Multipart Uploads

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3/spider-test-bucket?uploads"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<ListMultipartUploadsResult>
  <Bucket>spider-test-bucket</Bucket>
  <KeyMarker></KeyMarker>
  <UploadIdMarker></UploadIdMarker>
  <NextKeyMarker>large-multipart-file.bin</NextKeyMarker>
  <NextUploadIdMarker>I0IgW6DHitIuc.iMWqoTBTTxAMB2hBczsbndV78_4.Gcul49Y5y.ADqwuhazXUUUJ76R0a8wBrsyeLwp4YU6_G3oUBePrhKvjlgfJRvlrw2zkin8_qv1Aum45.LYMdFAE93wfDzTo.Vh_XNOXmWGdg--</NextUploadIdMarker>
  <MaxUploads>1000</MaxUploads>
  <IsTruncated>false</IsTruncated>
  <Upload>
    <Key>large-multipart-file.bin</Key>
    <UploadId>jqSwC8CKb1QOqK39kEB7e7lNTOvKve3dtesmq9QzrTW.1wEsm9DMDtqMq4zZ44CmrUPm7hjjiBL6X2AU0wKSiFoD671T5Fz9cRv_ueVfJBR304vcouuKVPuYq.swgv1LQ7760JYZtDVFhKmQ82O1KQ--</UploadId>
    <Initiated>2026-03-24T14:04:18Z</Initiated>
    <StorageClass>STANDARD</StorageClass>
    <Initiator>
      <ID>arn:aws:iam::635484366616:user/powerkim</ID>
      <DisplayName>powerkim</DisplayName>
    </Initiator>
    <Owner>
      <ID>7d9f77b078e963b2aca023ffa7dc39a3cac3b138397f2214d2d66e33bee3384d</ID>
      <DisplayName></DisplayName>
    </Owner>
  </Upload>
  <Upload>
    <Key>large-multipart-file.bin</Key>
    <UploadId>I0IgW6DHitIuc.iMWqoTBTTxAMB2hBczsbndV78_4.Gcul49Y5y.ADqwuhazXUUUJ76R0a8wBrsyeLwp4YU6_G3oUBePrhKvjlgfJRvlrw2zkin8_qv1Aum45.LYMdFAE93wfDzTo.Vh_XNOXmWGdg--</UploadId>
    <Initiated>2026-03-24T14:04:31Z</Initiated>
    <StorageClass>STANDARD</StorageClass>
    <Initiator>
      <ID>arn:aws:iam::635484366616:user/powerkim</ID>
      <DisplayName>powerkim</DisplayName>
    </Initiator>
    <Owner>
      <ID>7d9f77b078e963b2aca023ffa7dc39a3cac3b138397f2214d2d66e33bee3384d</ID>
      <DisplayName></DisplayName>
    </Owner>
  </Upload>
  <Prefix></Prefix>
  <Delimiter></Delimiter>
</ListMultipartUploadsResult>
```

**Optional Parameters:**
- `prefix`: Only list uploads with keys beginning with this prefix
- `key-marker`: Start listing after this key name
- `upload-id-marker`: Start listing after this upload ID
- `delimiter`: Character used to group keys
- `max-uploads`: Maximum number of uploads to return (default: 1000)

### Multipart Upload Technical Notes

**Upload ID Lifecycle:**
- Upload IDs must be used immediately after initiation
- CB-Spider automatically invalidates unused Upload IDs (differs from AWS S3 standard)
- Always initiate a new multipart upload for each file upload session

**Part Size Requirements:**
- Each part (except the last) must be at least 5MB for AWS S3 compatibility
- Maximum of 10,000 parts per multipart upload
- Part numbers must be between 1 and 10,000

**ETag Format:**
- Single uploads: Standard MD5 hash (e.g., `"da6a0d097e307ac52ed9b4ad551801fc"`)
- Multipart uploads: Hash with part count suffix (e.g., `"50f9c71a2e1d2cd7706f6dfd0b12c9fd-3"`)

## 4. Versioning Management

### Get Bucket Versioning

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3/spider-test-bucket?versioning"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<VersioningConfiguration>
  <Status>Suspended</Status>
</VersioningConfiguration>
```

### Set Bucket Versioning

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X PUT "http://localhost:1024/spider/s3/spider-test-bucket?versioning" \
  -H "Content-Type: application/xml" \
  -d '<?xml version="1.0" encoding="UTF-8"?>
<VersioningConfiguration xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <Status>Enabled</Status>
</VersioningConfiguration>'
```

**Response:**
```
HTTP/1.1 200 OK
Vary: Origin
X-Amz-Id-2: 1774361379
X-Amz-Request-Id: 1774361379
Date: Tue, 24 Mar 2026 14:09:39 GMT
Content-Length: 0
```

**To suspend versioning:**
```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X PUT "http://localhost:1024/spider/s3/spider-test-bucket?versioning" \
  -H "Content-Type: application/xml" \
  -d '<?xml version="1.0" encoding="UTF-8"?>
<VersioningConfiguration xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <Status>Suspended</Status>
</VersioningConfiguration>'
```

### List Object Versions

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3/spider-test-bucket?versions"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<ListVersionsResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <Name>spider-test-bucket</Name>
  <Prefix></Prefix>
  <KeyMarker></KeyMarker>
  <VersionIdMarker></VersionIdMarker>
  <NextKeyMarker></NextKeyMarker>
  <NextVersionIdMarker></NextVersionIdMarker>
  <MaxKeys>1000</MaxKeys>
  <IsTruncated>false</IsTruncated>
  <Version>
    <Key>test-file.txt</Key>
    <VersionId>w7_2hE8SlZ4T438qQAG297jLGgWWt3P2</VersionId>
    <IsLatest>true</IsLatest>
    <LastModified>2026-03-24T14:09:45Z</LastModified>
    <ETag>619ef6191edc3be027f14726e9366d5d</ETag>
    <Size>43</Size>
    <StorageClass>STANDARD</StorageClass>
    <Owner>
      <ID>aws-config01</ID>
      <DisplayName>aws-config01</DisplayName>
    </Owner>
  </Version>
  <Version>
    <Key>test-file.txt</Key>
    <VersionId>IXsgGV_9drX9B4RjREfC5RtZyiyNetKJ</VersionId>
    <IsLatest>false</IsLatest>
    <LastModified>2026-03-24T14:09:44Z</LastModified>
    <ETag>ae3d5aee551ae166d418bc55af3865b5</ETag>
    <Size>31</Size>
    <StorageClass>STANDARD</StorageClass>
    <Owner>
      <ID>aws-config01</ID>
      <DisplayName>aws-config01</DisplayName>
    </Owner>
  </Version>
</ListVersionsResult>
```

### Delete Versioned Object

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket/test-file.txt?versionId=IXsgGV_9drX9B4RjREfC5RtZyiyNetKJ"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774361384
X-Amz-Request-Id: 1774361384
Date: Tue, 24 Mar 2026 14:09:44 GMT
```

### Versioning Important Notes

**Creating Multiple Versions:**
When versioning is enabled, uploading an object with the same key creates a new version:

```bash
# Upload version 1
echo "Version 1 content" > file-v1.txt
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X PUT "http://localhost:1024/spider/s3/spider-test-bucket/same-file.txt" \
  --data-binary -d @file-v1.txt \
  -H "Content-Type: text/plain"

# Upload version 2 (same key)
echo "Version 2 content" > file-v2.txt
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X PUT "http://localhost:1024/spider/s3/spider-test-bucket/same-file.txt" \
  --data-binary -d @file-v2.txt \
  -H "Content-Type: text/plain"
```

**Versioning States:**
- `Enabled`: New versions are created for each upload
- `Suspended`: New uploads don't create versions (but existing versions remain)
- `Unversioned`: Default state (no versioning)

## 5. CORS Management

### Get CORS Configuration

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3/spider-test-bucket?cors"
```

**Response Example (when CORS is configured):**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<CORSConfiguration xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <CORSRule>
    <AllowedOrigin>https://example.com</AllowedOrigin>
    <AllowedMethod>GET</AllowedMethod>
    <AllowedMethod>PUT</AllowedMethod>
    <AllowedMethod>POST</AllowedMethod>
    <AllowedHeader>*</AllowedHeader>
    <ExposeHeader>ETag</ExposeHeader>
    <MaxAgeSeconds>3000</MaxAgeSeconds>
  </CORSRule>
</CORSConfiguration>
```

**Error Response (when CORS is not configured):**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<Error>
  <Code>NoSuchCORSConfiguration</Code>
  <Message>The CORS configuration for bucket 'spider-test-bucket' does not exist</Message>
  <Resource>/spider-test-bucket</Resource>
  <RequestId>1774351430</RequestId>
</Error>
```

### Set CORS Configuration

**Basic CORS Configuration:**
```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X PUT "http://localhost:1024/spider/s3/spider-test-bucket?cors" \
  -H "Content-Type: application/xml" \
  -d '<?xml version="1.0" encoding="UTF-8"?>
<CORSConfiguration>
  <CORSRule>
    <AllowedOrigin>*</AllowedOrigin>
    <AllowedMethod>GET</AllowedMethod>
    <AllowedMethod>PUT</AllowedMethod>
    <AllowedMethod>POST</AllowedMethod>
    <AllowedMethod>DELETE</AllowedMethod>
    <AllowedHeader>*</AllowedHeader>
    <MaxAgeSeconds>3000</MaxAgeSeconds>
  </CORSRule>
</CORSConfiguration>'
```

**Advanced CORS Configuration (Multiple Rules):**
```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X PUT "http://localhost:1024/spider/s3/spider-test-bucket?cors" \
  -H "Content-Type: application/xml" \
  -d '<?xml version="1.0" encoding="UTF-8"?>
<CORSConfiguration>
  <CORSRule>
    <AllowedOrigin>https://example.com</AllowedOrigin>
    <AllowedOrigin>https://app.example.com</AllowedOrigin>
    <AllowedMethod>GET</AllowedMethod>
    <AllowedMethod>PUT</AllowedMethod>
    <AllowedHeader>Content-Type</AllowedHeader>
    <AllowedHeader>Authorization</AllowedHeader>
    <ExposeHeader>ETag</ExposeHeader>
    <MaxAgeSeconds>1800</MaxAgeSeconds>
  </CORSRule>
  <CORSRule>
    <AllowedOrigin>*</AllowedOrigin>
    <AllowedMethod>GET</AllowedMethod>
    <MaxAgeSeconds>300</MaxAgeSeconds>
  </CORSRule>
</CORSConfiguration>'
```

**Response:**
```
HTTP/1.1 200 OK
Vary: Origin
X-Amz-Id-2: 1774361395
X-Amz-Request-Id: 1774361395
Date: Tue, 24 Mar 2026 14:09:55 GMT
Content-Length: 0
```

### Test CORS with OPTIONS Request

> **Note:** CORS preflight requests are sent by browsers without credentials. Use plain `curl` (no auth).

```bash
curl -X OPTIONS "http://localhost:1024/spider/s3/spider-test-bucket/test-file.txt" \
  -H "Origin: https://example.com" \
  -H "Access-Control-Request-Method: PUT" \
  -H "Access-Control-Request-Headers: Content-Type" \
  -v
```

**Response:**
```
HTTP/1.1 204 No Content
Access-Control-Allow-Headers: Content-Type
Access-Control-Allow-Methods: GET,HEAD,PUT,PATCH,POST,DELETE
Access-Control-Allow-Origin: *
Allow: OPTIONS, DELETE, GET, HEAD, POST, PUT
Vary: Origin
Vary: Access-Control-Request-Method
Vary: Access-Control-Request-Headers
Date: Thu, 04 Sep 2025 05:26:35 GMT
```

### Delete CORS Configuration

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket?cors"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774361406
X-Amz-Request-Id: 1774361406
Date: Tue, 24 Mar 2026 14:10:06 GMT
```

### CORS Configuration Elements

| Element | Description | Required | Example |
|---------|-------------|----------|---------|
| `AllowedOrigin` | Specifies the origins allowed to access the bucket | Yes | `*` or `https://example.com` |
| `AllowedMethod` | Specifies the HTTP methods allowed | Yes | `GET`, `PUT`, `POST`, `DELETE` |
| `AllowedHeader` | Specifies the headers allowed in the request | No | `*`, `Content-Type`, `Authorization` |
| `ExposeHeader` | Specifies which headers are exposed to the browser | No | `ETag`, `x-amz-request-id` |
| `MaxAgeSeconds` | Specifies how long the browser can cache the preflight response | No | `3600` (1 hour) |

### CORS Configuration Examples

**Allow All Origins (Development):**
```xml
<CORSRule>
  <AllowedOrigin>*</AllowedOrigin>
  <AllowedMethod>GET</AllowedMethod>
  <AllowedMethod>PUT</AllowedMethod>
  <AllowedMethod>POST</AllowedMethod>
  <AllowedMethod>DELETE</AllowedMethod>
  <AllowedHeader>*</AllowedHeader>
  <MaxAgeSeconds>3000</MaxAgeSeconds>
</CORSRule>
```

**Production Configuration (Specific Domains):**
```xml
<CORSRule>
  <AllowedOrigin>https://example.com</AllowedOrigin>
  <AllowedOrigin>https://app.example.com</AllowedOrigin>
  <AllowedMethod>GET</AllowedMethod>
  <AllowedMethod>PUT</AllowedMethod>
  <AllowedHeader>Content-Type</AllowedHeader>
  <AllowedHeader>Authorization</AllowedHeader>
  <ExposeHeader>ETag</ExposeHeader>
  <MaxAgeSeconds>1800</MaxAgeSeconds>
</CORSRule>
```

**Read-Only Access:**
```xml
<CORSRule>
  <AllowedOrigin>*</AllowedOrigin>
  <AllowedMethod>GET</AllowedMethod>
  <AllowedHeader>Range</AllowedHeader>
  <ExposeHeader>Content-Length</ExposeHeader>
  <ExposeHeader>Content-Range</ExposeHeader>
  <MaxAgeSeconds>300</MaxAgeSeconds>
</CORSRule>
```

### CORS Best Practices

1. **Security**: Use specific origins instead of `*` in production
2. **Performance**: Set appropriate `MaxAgeSeconds` to reduce preflight requests
3. **Headers**: Only allow necessary headers to minimize security risks
4. **Methods**: Only specify required HTTP methods
5. **Testing**: Use browser developer tools to verify CORS behavior

## 6. CB-Spider Special Features

### Generate PreSigned URL (Download)

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3/presigned/download/spider-test-bucket/test-file.txt?expires=3600"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<PresignedURLResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <PresignedURL>https://spider-test-bucket.s3.dualstack.ap-southeast-2.amazonaws.com/test-file.txt?X-Amz-Algorithm=AWS4-HMAC-SHA256&amp;X-Amz-Credential=AKIA***EXAMPLE%2F20260324%2Fap-southeast-2%2Fs3%2Faws4_request&amp;X-Amz-Date=20260324T141006Z&amp;X-Amz-Expires=3600&amp;X-Amz-SignedHeaders=host&amp;X-Amz-Signature=***-signature</PresignedURL>
  <Expires>3600</Expires>
  <Method>GET</Method>
</PresignedURLResult>
```

**Optional Parameters:**
- `expires`: URL expiration time in seconds (default: 3600)
- `method`: HTTP method for the URL (default: GET, also supports PUT)
- `response-content-disposition`: Content-Disposition header for downloads

**Usage Example:**
```bash
# Download a file using the generated PreSigned URL
curl -X GET "{PresignedURL}" -o downloaded-file.txt
```

> Note: This feature is unique to CB-Spider and not part of AWS S3 standard.

### Generate PreSigned URL (Upload)

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3/presigned/upload/spider-test-bucket/test-file.txt?expires=3600"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<PresignedURLResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <PresignedURL>https://spider-test-bucket.s3.dualstack.ap-southeast-2.amazonaws.com/upload-test.txt?X-Amz-Algorithm=AWS4-HMAC-SHA256&amp;X-Amz-Credential=AKIA***EXAMPLE%2F20260324%2Fap-southeast-2%2Fs3%2Faws4_request&amp;X-Amz-Date=20260324T141006Z&amp;X-Amz-Expires=3600&amp;X-Amz-SignedHeaders=host&amp;X-Amz-Signature=***-signature</PresignedURL>
  <Expires>3600</Expires>
  <Method>PUT</Method>
</PresignedURLResult>
```

**Optional Parameters:**
- `expires`: URL expiration time in seconds (default: 3600)

**Usage Example:**
```bash
# Upload a file using the generated PreSigned URL
curl -X PUT "{PresignedURL}" --data-binary "@local-file.txt" -H "Content-Type: text/plain"
```

> Note: This feature is unique to CB-Spider and not part of AWS S3 standard.

### Force Empty Bucket

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket?empty"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774361410
X-Amz-Request-Id: 1774361410
Date: Tue, 24 Mar 2026 14:10:10 GMT
```

**Error Response (when neither `?empty` parameter nor `X-Force-Empty` header is provided):**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<Error>
  <Code>InvalidRequest</Code>
  <Message>Force empty requires 'empty' query parameter or X-Force-Empty header</Message>
  <Resource>/spider-test-bucket</Resource>
  <RequestId>1756963732</RequestId>
</Error>
```

**Verification:**
```bash
# Check that bucket is now empty
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3/spider-test-bucket"
```

**Empty Bucket Response:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<ListBucketResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <Name>spider-test-bucket</Name>
  <Prefix></Prefix>
  <Marker></Marker>
  <MaxKeys>1000</MaxKeys>
  <IsTruncated>false</IsTruncated>
</ListBucketResult>
```

> Note: This feature is unique to CB-Spider and not part of AWS S3 standard. The `?empty` query parameter is required as a safety mechanism (alternatively, the `X-Force-Empty` header can be used).

### Force Delete Bucket

```bash
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket?force"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774361413
X-Amz-Request-Id: 1774361413
Date: Tue, 24 Mar 2026 14:10:13 GMT
```

**Error Response (bucket not empty, without force):**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<Error>
  <Code>BucketNotEmpty</Code>
  <Message>The bucket you tried to delete is not empty. It contains 2 objects. Use force=true parameter to force delete.</Message>
  <Resource>/spider-test-bucket</Resource>
  <RequestId>1774361412</RequestId>
</Error>
```

**Error Response (when `?force` parameter is not provided):**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<Error>
  <Code>InvalidRequest</Code>
  <Message>Force delete requires 'force' query parameter</Message>
  <Resource>/spider-test-bucket</Resource>
  <RequestId>1756963817</RequestId>
</Error>
```

**Verification:**
```bash
# Check that bucket no longer exists
awscurl --service s3 \
  --access_key "admin@aws-config01" \
  --secret_key "your-secure-password" \
  "http://localhost:1024/spider/s3/spider-test-bucket"
```

**Deleted Bucket Response:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<Error>
  <Code>NoSuchBucket</Code>
  <Message>Resource 'spider-test-bucket' does not exist in connection 'aws-config01'</Message>
  <Resource>/spider-test-bucket</Resource>
  <RequestId>1774361413</RequestId>
</Error>
```

> Note: This feature forcefully deletes the bucket and all its contents. This feature is unique to CB-Spider and not part of AWS S3 standard. The `?force` query parameter is required as a safety mechanism.

---
