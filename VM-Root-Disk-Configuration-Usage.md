**[Root Disk Type 및 Size 설정 방법 참고]**

Test Case | Input   DiskType | Input   DiskSize(GB)
-- | -- | --
no input case (default type&size) | "" | ""
'default' 설정 | default | default
CSP 전용 타입 문자열 설정 | standard | ""
default 크기보다 작은 size 설정 => 에러 | default | < default size
default 크기 보다 큰 size 설정 | default | > default size
추상화된 타입 값으로 설정 | TYPE1 | default
CSP 전용 타입 문자열로 설정 및 크기 증가 설정 | gp3 | > default size

**[CSP별 Root Disk Type 및 Size 설정 예시 참고]**
```shell
  ls $CBSPIDER_ROOT/api-runtime/rest-runtime/test/each-test/*rootdisk-*;
``` 
**[CSP별 설정 방법 및 시험 결과 참고]**
- [Root Disk Type 및 size 변경 시험 결과.xlsx](https://docs.google.com/spreadsheets/d/1kSqwMTkt9O4r3K1OVO-EW2uXmZeaNlhV/edit?usp=sharing&ouid=108635813398159139552&rtpof=true&sd=true)
