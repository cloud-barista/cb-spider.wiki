### Related Links

- [CB-Spider Object Storage and S3 API Guide](Object-Storage-and-S3-API-Guide)
- [CB-Spider Object Storage S3 API Swagger UI](https://cloud-barista.github.io/api/?url=https://raw.githubusercontent.com/cloud-barista/cb-spider/master/api/swagger.yaml#/%5BS3%20Object%20Storage%20Management%5D)

---

# CB-Spider Object Storage API Guide

CB-Spider provides AWS S3-compatible Object Storage API that enables unified management of Object Storage across various Cloud Service Providers (CSPs).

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

#### CB-Spider Standard Method
```bash
curl -X GET "http://localhost:1024/spider/s3?ConnectionName=aws-config01"
```

#### AWS S3-Compatible Method
> Leveraging AWS Signature Version 4 (SigV4)-Supported Tools
- AWS CLI
  ```bash
  AWS_ACCESS_KEY_ID=admin@aws-config01 \
  AWS_SECRET_ACCESS_KEY=your-secure-password \
  aws s3 ls \
    --endpoint-url http://localhost:1024/spider/s3
  ```

- awscurl (install: `pip install awscurl`)
  ```
  awscurl --service s3 \
    --access_key "admin@aws-config01" \
    --secret_key "your-secure-password" \
    "http://localhost:1024/spider/s3"
  ```

> **Note**: AWS S3 standard method will be omitted in subsequent examples for brevity.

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
      <CreationDate>2026-03-24T12:38:18Z</CreationDate>
    </Bucket>
  </Buckets>
</ListAllMyBucketsResult>
```

### Create Bucket

```bash
curl -X PUT "http://localhost:1024/spider/s3/spider-test-bucket?ConnectionName=aws-config01"
```

**Response:**
```
HTTP/1.1 200 OK
Location: /spider-test-bucket
Vary: Origin
X-Amz-Id-2: 1774355895
X-Amz-Request-Id: 1774355895
Date: Tue, 24 Mar 2026 12:38:15 GMT
Content-Length: 0
```

### Get Bucket Info

```bash
curl -X GET "http://localhost:1024/spider/s3/spider-test-bucket?ConnectionName=aws-config01"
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
curl -I "http://localhost:1024/spider/s3/spider-test-bucket?ConnectionName=aws-config01"
```

**Response for existing bucket:**
```
HTTP/1.1 200 OK
Vary: Origin
X-Amz-Id-2: 1774355916
X-Amz-Request-Id: 1774355916
Date: Tue, 24 Mar 2026 12:38:36 GMT
```

**Response for non-existing bucket:**
```
HTTP/1.1 403 Forbidden
```

### Get Bucket Location

```bash
curl -X GET "http://localhost:1024/spider/s3/spider-test-bucket?location&ConnectionName=aws-config01"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<LocationConstraint xmlns="http://s3.amazonaws.com/doc/2006-03-01/">ap-southeast-2</LocationConstraint>
```

### Delete Bucket

```bash
curl -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket?ConnectionName=aws-config01"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774357288
X-Amz-Request-Id: 1774357288
Date: Tue, 24 Mar 2026 13:01:28 GMT
```

## 2. Object Management

### Upload Object (From File)

```bash
curl -X PUT "http://localhost:1024/spider/s3/spider-test-bucket/test-file.txt?ConnectionName=aws-config01" \
  --data-binary @local-file.txt \
  -H "Content-Type: text/plain"
```

**Response:**
```
HTTP/1.1 200 OK
Etag: 37769f466d07ec997774095c91ea0665
Vary: Origin
X-Amz-Id-2: 1774355982
X-Amz-Request-Id: 1774355982
Date: Tue, 24 Mar 2026 12:39:42 GMT
Content-Length: 0
```

### Upload Object (Form Data)

```bash
curl -X POST "http://localhost:1024/spider/s3/spider-test-bucket?ConnectionName=aws-config01" \
  -F "key=test-file.txt" \
  -F "file=@local-file.txt"
```

**Response:**
```
HTTP/1.1 200 OK
Content-Length: 136
Content-Type: application/xml
Vary: Origin
X-Amz-Request-Id: 1774355988
Date: Tue, 24 Mar 2026 12:39:48 GMT
```

```xml
<?xml version="1.0" encoding="UTF-8"?>
<UploadResult>
  <Bucket>spider-test-bucket</Bucket>
  <Key>form-upload.txt</Key>
</UploadResult>
```

**Notes:**
- The `key` form field specifies the object name/key
- The `file` form field contains the file to upload
- Optional `Content-Type` form field can be specified
- Supports browser-based HTML form uploads

### Download Object

```bash
curl -X GET "http://localhost:1024/spider/s3/spider-test-bucket/test-file.txt?ConnectionName=aws-config01" \
  -o downloaded-file.txt
```

**Response:**
```
Hello CB-Spider S3 Test!
```

### Get Object Info (HEAD)

```bash
curl -I "http://localhost:1024/spider/s3/spider-test-bucket/test-file.txt?ConnectionName=aws-config01"
```

**Response:**
```
HTTP/1.1 200 OK
Content-Length: 24
Content-Type: text/plain; charset=utf-8
Etag: 37769f466d07ec997774095c91ea0665
Last-Modified: Tue, 24 Mar 2026 12:39:45 GMT
Vary: Origin
X-Amz-Id-2: 1774355999
X-Amz-Request-Id: 1774355999
Date: Tue, 24 Mar 2026 12:39:59 GMT
```

### Delete Object

```bash
curl -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket/test-file.txt?ConnectionName=aws-config01"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774356004
X-Amz-Request-Id: 1774356004
Date: Tue, 24 Mar 2026 12:40:04 GMT
```

### Delete Multiple Objects

```bash
curl -X POST "http://localhost:1024/spider/s3/spider-test-bucket?delete&ConnectionName=aws-config01" \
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
curl -X POST "http://localhost:1024/spider/s3/spider-test-bucket/large-multipart-file.bin?uploads&ConnectionName=aws-config01" \
  -H "Content-Type: application/octet-stream"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<InitiateMultipartUploadResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <Bucket>spider-test-bucket</Bucket>
  <Key>large-multipart-file.bin</Key>
  <UploadId>4zAVcGgu10KL7hC5x3RwBB5VOBI0GYKC7PnvbP60zQhH9W2NQlpOnQrWVISbMLcsd64Yh1goJfDBgzjEwAhHqOCdzjrZKWWSs_HlADo35n2XJEbdboyjzoxqGc.iRZI5ljWi.XurEaEIw7y9.m060g--</UploadId>
</InitiateMultipartUploadResult>
```

### Upload Part

```bash
# Upload Part 1 (6MB)
curl -X PUT "http://localhost:1024/spider/s3/spider-test-bucket/large-multipart-file.bin?uploadId=4zAVcGgu10KL7hC5x3RwBB5VOBI0GYKC7PnvbP60zQhH9W2NQlpOnQrWVISbMLcsd64Yh1goJfDBgzjEwAhHqOCdzjrZKWWSs_HlADo35n2XJEbdboyjzoxqGc.iRZI5ljWi.XurEaEIw7y9.m060g--&partNumber=1&ConnectionName=aws-config01" \
  --data-binary @large-part1.bin \
  -H "Content-Type: application/octet-stream"
```

**Response:**
```
HTTP/1.1 200 OK
Etag: 828c4ae862c639cdf4187e12342a7685
Vary: Origin
X-Amz-Id-2: 1774356083
X-Amz-Request-Id: 1774356083
Date: Tue, 24 Mar 2026 12:41:23 GMT
Content-Length: 0
```

### Complete Multipart Upload

```bash
curl -X POST "http://localhost:1024/spider/s3/spider-test-bucket/large-multipart-file.bin?uploadId=4zAVcGgu10KL7hC5x3RwBB5VOBI0GYKC7PnvbP60zQhH9W2NQlpOnQrWVISbMLcsd64Yh1goJfDBgzjEwAhHqOCdzjrZKWWSs_HlADo35n2XJEbdboyjzoxqGc.iRZI5ljWi.XurEaEIw7y9.m060g--&ConnectionName=aws-config01" \
  -H "Content-Type: application/xml" \
  -d '<?xml version="1.0" encoding="UTF-8"?>
<CompleteMultipartUpload>
  <Part>
    <PartNumber>1</PartNumber>
    <ETag>"828c4ae862c639cdf4187e12342a7685"</ETag>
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
  <ETag>067f51d908f30965e7e54129c7f0a4d6-1</ETag>
</CompleteMultipartUploadResult>
```

**Note**: The ETag ending with `-1` indicates this file was assembled from 1 part.

### Abort Multipart Upload

```bash
curl -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket/abort-test-file.bin?uploadId=Gu9sj7sa8RX5rbn85EIuxtsTfQYwkgWyWaPhwJysiYYp24Gox6Ual3euKZai4otUf..O_PvTeccIl7Yn5nIRpHT0YTLkfX9ZLTl3GlCgolMroRHApHC.QhL6GfB2Z6afE2P5OLqwXK1GKzI9JrXvlg--&ConnectionName=aws-config01"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774356177
X-Amz-Request-Id: 1774356177
Date: Tue, 24 Mar 2026 12:42:57 GMT
```

### List Parts

```bash
curl -X GET "http://localhost:1024/spider/s3/spider-test-bucket/large-multipart-file.bin?uploadId=4zAVcGgu10KL7hC5x3RwBB5VOBI0GYKC7PnvbP60zQhH9W2NQlpOnQrWVISbMLcsd64Yh1goJfDBgzjEwAhHqOCdzjrZKWWSs_HlADo35n2XJEbdboyjzoxqGc.iRZI5ljWi.XurEaEIw7y9.m060g--&list-type=parts&ConnectionName=aws-config01"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<ListPartsResult>
  <Bucket>spider-test-bucket</Bucket>
  <Key>large-multipart-file.bin</Key>
  <UploadId>4zAVcGgu10KL7hC5x3RwBB5VOBI0GYKC7PnvbP60zQhH9W2NQlpOnQrWVISbMLcsd64Yh1goJfDBgzjEwAhHqOCdzjrZKWWSs_HlADo35n2XJEbdboyjzoxqGc.iRZI5ljWi.XurEaEIw7y9.m060g--</UploadId>
  <PartNumberMarker>0</PartNumberMarker>
  <NextPartNumberMarker>1</NextPartNumberMarker>
  <MaxParts>1000</MaxParts>
  <IsTruncated>false</IsTruncated>
  <Part>
    <PartNumber>1</PartNumber>
    <LastModified>2026-03-24T12:41:27Z</LastModified>
    <ETag>"828c4ae862c639cdf4187e12342a7685"</ETag>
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
curl -X GET "http://localhost:1024/spider/s3/spider-test-bucket?uploads&ConnectionName=aws-config01"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<ListMultipartUploadsResult>
  <Bucket>spider-test-bucket</Bucket>
  <KeyMarker></KeyMarker>
  <UploadIdMarker></UploadIdMarker>
  <NextKeyMarker>large-multipart-file.bin</NextKeyMarker>
  <NextUploadIdMarker>4zAVcGgu10KL7hC5x3RwBB5VOBI0GYKC7PnvbP60zQhH9W2NQlpOnQrWVISbMLcsd64Yh1goJfDBgzjEwAhHqOCdzjrZKWWSs_HlADo35n2XJEbdboyjzoxqGc.iRZI5ljWi.XurEaEIw7y9.m060g--</NextUploadIdMarker>
  <MaxUploads>1000</MaxUploads>
  <IsTruncated>false</IsTruncated>
  <Upload>
    <Key>abort-test-file.bin</Key>
    <UploadId>Gu9sj7sa8RX5rbn85EIuxtsTfQYwkgWyWaPhwJysiYYp24Gox6Ual3euKZai4otUf..O_PvTeccIl7Yn5nIRpHT0YTLkfX9ZLTl3GlCgolMroRHApHC.QhL6GfB2Z6afE2P5OLqwXK1GKzI9JrXvlg--</UploadId>
    <Initiated>2026-03-24T12:42:39Z</Initiated>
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
    <UploadId>4zAVcGgu10KL7hC5x3RwBB5VOBI0GYKC7PnvbP60zQhH9W2NQlpOnQrWVISbMLcsd64Yh1goJfDBgzjEwAhHqOCdzjrZKWWSs_HlADo35n2XJEbdboyjzoxqGc.iRZI5ljWi.XurEaEIw7y9.m060g--</UploadId>
    <Initiated>2026-03-24T12:40:35Z</Initiated>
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
curl -X GET "http://localhost:1024/spider/s3/spider-test-bucket?versioning&ConnectionName=aws-config01"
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
curl -X PUT "http://localhost:1024/spider/s3/spider-test-bucket?versioning&ConnectionName=aws-config01" \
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
X-Amz-Id-2: 1774356209
X-Amz-Request-Id: 1774356209
Date: Tue, 24 Mar 2026 12:43:29 GMT
Content-Length: 0
```

**To suspend versioning:**
```bash
curl -X PUT "http://localhost:1024/spider/s3/spider-test-bucket?versioning&ConnectionName=aws-config01" \
  -H "Content-Type: application/xml" \
  -d '<?xml version="1.0" encoding="UTF-8"?>
<VersioningConfiguration xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <Status>Suspended</Status>
</VersioningConfiguration>'
```

### List Object Versions

```bash
curl -X GET "http://localhost:1024/spider/s3/spider-test-bucket?versions&ConnectionName=aws-config01"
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
    <VersionId>OTYgbT5._QL2CDLpyvhlUvWtI_w5cuUq</VersionId>
    <IsLatest>true</IsLatest>
    <LastModified>2026-03-24T12:54:58Z</LastModified>
    <ETag>372c1ffe8b0788c61d80867040843dae</ETag>
    <Size>27</Size>
    <StorageClass>STANDARD</StorageClass>
    <Owner>
      <ID>aws-config01</ID>
      <DisplayName>aws-config01</DisplayName>
    </Owner>
  </Version>
  <Version>
    <Key>test-file.txt</Key>
    <VersionId>2d41vNuxZUgteRgjJWTpz.xXmk7PDkBT</VersionId>
    <IsLatest>false</IsLatest>
    <LastModified>2026-03-24T12:54:52Z</LastModified>
    <ETag>37769f466d07ec997774095c91ea0665</ETag>
    <Size>24</Size>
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
curl -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket/test-file.txt?versionId=2d41vNuxZUgteRgjJWTpz.xXmk7PDkBT&ConnectionName=aws-config01"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774356930
X-Amz-Request-Id: 1774356930
Date: Tue, 24 Mar 2026 12:55:30 GMT
```

### Versioning Important Notes

**Creating Multiple Versions:**
When versioning is enabled, uploading an object with the same key creates a new version:

```bash
# Upload version 1
echo "Version 1 content" > file-v1.txt
curl -X PUT "http://localhost:1024/spider/s3/spider-test-bucket/same-file.txt?ConnectionName=aws-config01" \
  --data-binary @file-v1.txt -H "Content-Type: text/plain"

# Upload version 2 (same key)
echo "Version 2 content" > file-v2.txt
curl -X PUT "http://localhost:1024/spider/s3/spider-test-bucket/same-file.txt?ConnectionName=aws-config01" \
  --data-binary @file-v2.txt -H "Content-Type: text/plain"
```

**Versioning States:**
- `Enabled`: New versions are created for each upload
- `Suspended`: New uploads don't create versions (but existing versions remain)
- `Unversioned`: Default state (no versioning)

## 5. CORS Management

### Get CORS Configuration

```bash
curl -X GET "http://localhost:1024/spider/s3/spider-test-bucket?cors&ConnectionName=aws-config01"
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
curl -X PUT "http://localhost:1024/spider/s3/spider-test-bucket?cors&ConnectionName=aws-config01" \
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
curl -X PUT "http://localhost:1024/spider/s3/spider-test-bucket?cors&ConnectionName=aws-config01" \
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
X-Amz-Id-2: 1774356968
X-Amz-Request-Id: 1774356968
Date: Tue, 24 Mar 2026 12:56:08 GMT
Content-Length: 0
```

### Test CORS with OPTIONS Request

```bash
curl -X OPTIONS "http://localhost:1024/spider/s3/spider-test-bucket/test-file.txt?ConnectionName=aws-config01" \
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
curl -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket?cors&ConnectionName=aws-config01"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774356990
X-Amz-Request-Id: 1774356990
Date: Tue, 24 Mar 2026 12:56:30 GMT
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
curl -X GET "http://localhost:1024/spider/s3/presigned/download/spider-test-bucket/test-file.txt?ConnectionName=aws-config01&expires=3600"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<PresignedURLResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <PresignedURL>https://spider-test-bucket.s3.dualstack.ap-southeast-2.amazonaws.com/test-file.txt?X-Amz-Algorithm=AWS4-HMAC-SHA256&amp;X-Amz-Credential=AKIA***EXAMPLE%2F20260324%2Fap-southeast-2%2Fs3%2Faws4_request&amp;X-Amz-Date=20260324T125658Z&amp;X-Amz-Expires=3600&amp;X-Amz-SignedHeaders=host&amp;X-Amz-Signature=***-signature</PresignedURL>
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
curl -X GET "http://localhost:1024/spider/s3/presigned/upload/spider-test-bucket/test-file.txt?ConnectionName=aws-config01&expires=3600"
```

**Response Example:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<PresignedURLResult xmlns="http://s3.amazonaws.com/doc/2006-03-01/">
  <PresignedURL>https://spider-test-bucket.s3.dualstack.ap-southeast-2.amazonaws.com/upload-test.txt?X-Amz-Algorithm=AWS4-HMAC-SHA256&amp;X-Amz-Credential=AKIA***EXAMPLE%2F20260324%2Fap-southeast-2%2Fs3%2Faws4_request&amp;X-Amz-Date=20260324T125704Z&amp;X-Amz-Expires=3600&amp;X-Amz-SignedHeaders=host&amp;X-Amz-Signature=***-signature</PresignedURL>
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
curl -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket?empty&ConnectionName=aws-config01"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774357038
X-Amz-Request-Id: 1774357038
Date: Tue, 24 Mar 2026 12:57:18 GMT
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
curl -X GET "http://localhost:1024/spider/s3/spider-test-bucket?ConnectionName=aws-config01"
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
curl -X DELETE "http://localhost:1024/spider/s3/spider-test-bucket?force&ConnectionName=aws-config01"
```

**Response:**
```
HTTP/1.1 204 No Content
Vary: Origin
X-Amz-Id-2: 1774357096
X-Amz-Request-Id: 1774357096
Date: Tue, 24 Mar 2026 12:58:16 GMT
```

**Error Response (bucket not empty, without force):**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<Error>
  <Code>BucketNotEmpty</Code>
  <Message>The bucket you tried to delete is not empty. It contains 2 objects. Use force=true parameter to force delete.</Message>
  <Resource>/spider-test-bucket</Resource>
  <RequestId>1774357090</RequestId>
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
curl -X GET "http://localhost:1024/spider/s3/spider-test-bucket?ConnectionName=aws-config01"
```

**Deleted Bucket Response:**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<Error>
  <Code>NoSuchBucket</Code>
  <Message>Resource 'spider-test-bucket' does not exist in connection 'aws-config01'</Message>
  <Resource>/spider-test-bucket</Resource>
  <RequestId>1756963825</RequestId>
</Error>
```

> Note: This feature forcefully deletes the bucket and all its contents. This feature is unique to CB-Spider and not part of AWS S3 standard. The `?force` query parameter is required as a safety mechanism.

---