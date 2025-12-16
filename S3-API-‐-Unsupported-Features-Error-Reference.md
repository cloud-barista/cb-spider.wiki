## CB-Spider S3 API - Error Message Examples for Unsupported Features

## 1. OpenStack

### 1-1. Multipart Upload Request

**Request**
```bash
curl -X POST \
  "http://localhost:1024/spider/s3/openstack-region01-bucket-zmkzi2/large-multipart-file.bin?uploads&ConnectionName=openstack-config01" \
  -H "Content-Type: application/octet-stream"
```

**Response**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<Error>
  <Code>NotImplemented</Code>
  <Message>multipart upload is not supported by openstack-config01:OPENSTACK</Message>
  <Resource>/openstack-region01-bucket-zmkzi2</Resource>
</Error>
```

### 1-2. Bucket Versioning Query

**Request**
```bash
curl -X GET \
  "http://localhost:1024/spider/s3/openstack-region01-bucket-zmkzi2?versioning&ConnectionName=openstack-config01"
```

**Response**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<Error>
  <Code>NotImplemented</Code>
  <Message>bucket versioning is not supported by openstack-config01:OPENSTACK</Message>
  <Resource>/openstack-region01-bucket-zmkzi2</Resource>
  <RequestId>1765869569</RequestId>
</Error>
```

## 2. NCP

### 2-1. Bucket Versioning Query

**Request**
```bash
curl -X GET \
  "http://localhost:1024/spider/s3/ncp-korea1-bucket-4yr8a6?versioning&ConnectionName=ncp-korea1-config"
```

**Response**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<Error>
  <Code>NotImplemented</Code>
  <Message>
    bucket versioning is not supported by ncp-korea1-config:NCP
    (Naver Cloud Platform Object Storage does not support versioning feature)
  </Message>
  <Resource>/ncp-korea1-bucket-4yr8a6</Resource>
  <RequestId>1765869649</RequestId>
</Error>
```

## 3. NHN
### 3-1. Bucket Versioning Query

**Request**
```bash
curl -X GET \
  "http://localhost:1024/spider/s3/nhn-korea-pangyo1-bucket-mzjsz0?versioning&ConnectionName=nhn-korea-pangyo1-config"
```

**Response**
```xml
<?xml version="1.0" encoding="UTF-8"?>
<Error>
  <Code>NotImplemented</Code>
  <Message>
    bucket versioning is not supported by nhn-korea-pangyo1-config:NHN
    (NHN Cloud Object Storage does not support versioning feature)
  </Message>
  <Resource>/nhn-korea-pangyo1-bucket-mzjsz0</Resource>
  <RequestId>1765869721</RequestId>
</Error>
```

---
