
## CSP별 rootfs volume(boot volume, system disk) 설정 기능 및 API 지원 현황

- #### 목적: [(E) Rootfs size 설정 제공](https://github.com/cloud-barista/cb-spider/wiki/Major-Bulk-Issue-List)을 위한 공통 API 규격 정의 
- #### Spider 공식 명칭: Root Disk
- #### Spider 기능: VM 생성시 Root Disk 선택 및 Size 조절(증가만 가능) / VM 삭제시 Root Disk 자동 삭제
  - KT Cloud: VM soft-delete로 Root Disk(`Auto_Created_Booting_Disk`)가 `Attached` 상태로 남고 삭제할 수 없음. 약 8~25시간 후 KT가 자동 삭제
- #### [시험 참고](https://github.com/cloud-barista/cb-spider/issues/536#issuecomment-1075632273)
- #### 관련 이슈
  - https://github.com/cloud-barista/cb-spider/issues/348
  - https://github.com/cloud-barista/cb-spider/issues/536

---

## 요약
- #### 세부내용: 하단 참고
  - Root Disk 및 Linux GuestOS 기준

  | Provider(CloudOS) | Disk Type | Size Controllable | Control API | Max Size | etc |
  |:-------------:|:-------------:|:-------------:|:-------------:|:-------------:|:-------------|
  | AWS           | SSD(gp2)/SSD(gp3)/SSD(io1)/ <br> SSD(io2)/Magnetic(standard)| Yes | Yes          | -          | standard/io1/io2/gp2/sc1/st1/gp3         |
  | Azure         | Premium SSD/Standard SSD/Standard HDD | No<BR>(suspended:Yes)     | No          | -          | Depends on Image  |
  | GCP           | Balanced/Extreme/SSD/Standard| Yes | Yes        | 64 TB <br> (SSD:375 GB)        | https://cloud.google.com/compute/docs/disks          |
  | Alibaba       | Ultra/SSD/Enhanced SSD/Basic | Yes| Yes          | -          | https://www.alibabacloud.com/help/doc-detail/63440.htm|
  | Tencent       | Premium/SSD(별도추가가능) | Yes | Yes        | 500GB(default)     | 추가시 옵션: LOCAL_BASIC/LOCAL_SSD/ <br> CLOUD_BASIC/CLOUD_SSD/CLOUD_PREMIUM  |
  | IBM           | Default Type | No | No           | -          | Depends on Image             |
  | OpenStack     | Default Type | Yes    | Yes          | -       | 'Source:Volume Size' 설정은 <br> 'Flavor:Root Disk' 설정을 업데이트함      |
  | CloudIt       | -     | No      | No          | -      | VMSpec 추가로 가능    |
  | NCP       | Default Type<BR>(Console에서는 SSD도 가능) | No   | No          | -          | 50GB 고정(Linux 경우) |
  | NCP VPC   | CB1/CB2(SSD) | Yes   | Yes          | 2000GB          | KVM VM만 제공 <br> FB1/FB2(HDD)는 root disk로 사용 불가 |
  | KT Cloud  | Default Type | No<BR>(suspended:Yes) | No          | -          | Suspended 상태에서 조절: API는 제공하지 않음 <br> VM 삭제 후 Root Disk는 약 8~25시간 뒤 KT가 자동 삭제 |
  | NHN Cloud  | General HDD/General SSD | Yes | Yes          | 1000GB          | 단, u2 type VMSpec은 세부 type별로 default로 지정되어있는 local disk size가 적용됨 |

<br>

## 세부

**[AWS]**
- 관련 API 제공: Yes<br>
  BlockDeviceMapping 정보를 이용해서 생성 가능할 듯<br>
  https://docs.aws.amazon.com/sdk-for-go/api/service/ec2/#BlockDeviceMapping

- 관련 콘솔 화면: <br>
![01](https://user-images.githubusercontent.com/8984372/138251503-5465809f-3a94-4dab-8033-764caa2fc13e.jpg)

<br>

**[Azure]**
- 관련 API 제공: No(image에서 제공되는 Size로 제공)
- 관련 콘솔 화면: <br>
![image](https://user-images.githubusercontent.com/46367962/137443390-ed3e519f-81b4-4d8b-9f6f-8522eb5814e7.png)

<br>

**[GCP]**
- 관련 API 제공: YES<br>
  https://cloud.google.com/compute/docs/reference/rest/v1/instances <br>
  disks영역의 initializeParams에 있는 diskSizeGb나 disks영역의 diskSizeGb 테스트해 볼 것

- 관련 콘솔 화면: <BR>
![01](https://user-images.githubusercontent.com/8984372/138255839-d893e668-26d8-4a4e-9b76-7d3a262237a1.jpg)


<br>

**[Alibaba]**
- 관련 API 제공: Yes<br>
  **SystemDiskSize와 SystemDiskCategory를 설정**하면 됨.<br>
  https://www.alibabacloud.com/help/doc-detail/63440.htm

- 관련 콘솔 화면: <br>
![01](https://user-images.githubusercontent.com/8984372/138249021-d7eb385f-4925-4f87-892e-48ea5b036740.jpg)

<br>

**[IBM]**
- 관련 API 제공: No(기본 100GB 제공, 사용자 지정 이미지 사용시 10GB~250GB 제공가능)
- 관련 콘솔 화면: <br>
![image](https://user-images.githubusercontent.com/69338107/137661593-ff8cb8ce-5c87-436b-a1cc-a76c8aa1d85c.png)
<br>

**[Tencent]**
- 관련 API 제공: Yes<br>
  **SystemDisk를 생성해서 추가**하면 됨.<br>
  사이즈 조정을 위해 SystemDisk를 명시적으로 생성해야하기 때문에 사용할 디스크 정보를 전달 받아야 함.<br>
`  LOCAL_BASIC: local disk`<br>
  `LOCAL_SSD: local SSD disk`<br>
  `CLOUD_BASIC: HDD cloud disk`<br>
  `CLOUD_SSD: SSD`<br>
  `CLOUD_PREMIUM: Premium Cloud Storage`<br>
<br>
`request.SystemDisk = &cvm.SystemDisk {` <br>
    `DiskType: common.StringPtr("LOCAL_SSD"),` <br>
    `DiskSize: common.Int64Ptr(123),`  <br>
`}`
<br><br>

- 관련 콘솔 화면:<br>![Tencent01](https://user-images.githubusercontent.com/8984372/137868881-fde3ea13-375b-4bdf-aba4-04bf7f876bdc.jpg)

<br>

**[OpenStack]**
- 관련 API 제공: Yes
- 관련 콘솔 화면: <br>
![ops](https://user-images.githubusercontent.com/69338107/137664793-0949b5d5-a8ec-4581-9fbd-71a9f3d1c4c5.png)

<br>

- [Root Disk Size 설정 방식]
  - Size 조절시 Volume Creation 옵션으로만 가능
  - Volume 생성 후 Root Disk로 마운트
  - Spec에 기술된 내용은 적용되지 않음

  - ![image](https://user-images.githubusercontent.com/46367962/142332531-897673f5-7ebc-41b2-9cb3-5b42c3550360.png)

- [Volume Creation 여부에 따른 VM 생성 시간 차이] 
  - 단, Farm 환경에 따라 생성 시간 차이가 큼(1분 미만 vs 2~4분)
  - ![image](https://user-images.githubusercontent.com/46367962/142332641-20aa0cb7-ee1e-4eaa-a3ca-328e155dc649.png)

<br>

**[CloudIt]**
- 관련 API 제공: Yes(spec을 정의하여 기능 제공)
- 관련 콘솔 화면: <br>
![image](https://user-images.githubusercontent.com/69338107/137664277-a6b5fe64-afb4-4ce0-a95c-00732c01a8d8.png)
<br>

**[NCP]**
- (현재) CB-Spider NCP VPC driver는 KVM 기반 VM만 제공함<br>
  . Root disk: CB1/CB2(SSD) 중 지정, 크기 10~2000GB 지정 가능(API 지원), FB1/FB2(HDD)는 root disk로 사용 불가<br>
  . 추가 disk: FB1/FB2(HDD, 100~16380GB), CB1/CB2(SSD, 10~16380GB)<br>
  . 하위 호환으로 'SSD'는 CB1, 'HDD'는 FB1로 처리함<br>
  . 이하 내용은 이전 세대(XEN) 기준 조사 내용임<br>
- 관련 API 제공: No(기본 root volume으로 Linux 계열 : 50GB, Windows 서버 : 100GB 제공)<br>
  . Root disk 크기 변경 가능 여부 : 불가(Console, API 모두 미지원)<br>
    <br>
   (참고)<br>
  . Storage 추가 가능 여부 : HDD, SSD 모두 추가 가능(Console, API 모두 지원)<br> 
  . Storage 크기 변경 가능 여부 : 기본 disk가 아닌 추가된 storage에 한해 변경 가능<br>
    (VM이 suspended된 상태에서 변경)(Console, API 모두 지원)<br>
- 관련 콘솔 화면: <br>
![image](https://user-images.githubusercontent.com/51111668/138393730-d5586c34-e549-4f06-9f5e-aba91ad6e5e2.PNG)
<br>

**[KT Cloud]**
- 관련 API 제공: No(기본 root volume으로 Linux 계열 : 20GB, Windows : 50GB 제공)<br>
    단, API로 VM 생성 request시 diskofferingid 값을 지정하면, VM 생성시 추가 volume(Linux 계열은 80GB, Windows는 50GB 등 여러종류)으로서 함께 생성되어 제공됨(root volume이 아닌 data volume)
- 관련 콘솔 화면: Console에서는 VM 생성 완료 후 suspended 된 상태에서 root volume 크기를 변경할 수 있음.<br>
(동일 기능을 API는 미지원)<br>
![image](https://user-images.githubusercontent.com/51111668/138386743-54797b86-b76c-4338-8886-2ed29787854e.PNG)
<br>