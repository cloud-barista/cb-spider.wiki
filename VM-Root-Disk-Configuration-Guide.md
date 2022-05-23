- **VM Root Disk 설정은 VM 생성(Start VM) 요청 시에만 설정 가능**

- **VM 생성시 Root Disk 선택 및 Size 조절(증가만) 가능**

- **Root Disk Type 및 Size 설정 방법 참고**

Case | Disk Type Input | Disk Size(GB) Input
-- | -- | --
no input case (default type&size) | "" | ""
'default' 설정 | default | default
CSP 전용 타입 문자열 설정 | standard | ""
default 크기보다 작은 size 설정 => 에러 | default | < default size
default 크기 보다 큰 size 설정 | default | > default size
추상화된 타입 값으로 설정 | TYPE1 | default
CSP 전용 타입 문자열로 설정 및 크기 증가 설정 | gp3 | > default size

<br>

- **CSP별 가능한 Root Disk Type 및 Size 값 참고**
  - https://github.com/cloud-barista/cb-spider/blob/master/cloud-driver-libs/cloudos_meta.yaml

- **Root Disk Type 및 Size 설정을 위한 Start VM Rest API 참고**
  - [CLOUD CONTROL MGMT(V0.5.3)-Start VM](https://documenter.getpostman.com/view/9027676/UVyvvuHm#8a158223-ef76-4a42-ab89-a1800a0eec83)

- **CSP별 Root Disk Type 및 Size 설정 예시 참고**
```shell
  ls $CBSPIDER_ROOT/api-runtime/rest-runtime/test/each-test/*rootdisk-*;
``` 

- **CSP별 설정 방법 및 시험 결과 참고**
  - [Root Disk Type 및 size 변경 시험 결과.xlsx](https://docs.google.com/spreadsheets/d/1kSqwMTkt9O4r3K1OVO-EW2uXmZeaNlhV/edit?usp=sharing&ouid=108635813398159139552&rtpof=true&sd=true)

- **CSP별 Root Disk 설정 여부 및 API 지원 현황 참고**
  - https://github.com/cloud-barista/cb-spider/wiki/API-and-features-of-VM-rootfs-volume-configuration