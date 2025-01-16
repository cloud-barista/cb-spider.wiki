<br>

**[Alibaba: SSD Local Disk를 자동 생성/제공하는 VM Spec 현황]**

- Alibaba의 경우 다음과 같은 특별한 VM Spec(Instance Type)이 존재함

```
ecs.i1.*
ecs.i2.*
```

<br>

- 이 종류의 Spec은 다음 설명처럼 대상 VM 생성 시, Local Disk(894G SSD)를 자동 생성 및 제공함
 
```
Instance with local SSDs ecs.i1.xlarge
```

- ref) https://cn.aliyun.com/product/ecs/price/en?from_alibabacloud=#/?_k=sqz1qx
  - ![image](https://github.com/user-attachments/assets/3f823c9b-5795-4922-aca1-1837c057e8e6)


  - 참고: Alibaba Console에서 제공되는 관련 Local Disk 정보

<p align="center">
<img width=800 src="https://github.com/user-attachments/assets/baba6d9c-2bdf-48b9-a950-aa606f222cc5">
<br>
</p>

<br>

- 이와 같은 방식으로 자동 생성되는 Local Disk는 
  - Spider에서 정의하고 있는 Root Disk도 아니고, Data Disk([참고](https://github.com/cloud-barista/cb-spider/wiki/VM-Snapshot,-MyImage-and-Disk-Overview)) 제공 형태도 아님 

<br>

- 해당 Spec으로 생성된 VM 내부에서 Disk 상황을 확인해보면, 
  - 아래 그림처럼, Spider에서 Data-Disk를 생성 후 부착한(Attached) 형태와 동일하게 제공되고 있음 
  - 또한, 이 Disk는 해당 VM 삭제시 Alibaba에 의해서 자동으로 삭제 처리 되고 있음 
  - ![image](https://github.com/user-attachments/assets/617e84f6-0ffe-4f70-9877-80fa91a9ed3d)

<br>

**[Spider 제공 방안]**
- 대상 VM Spec을 사용하는 사용자는 SSD Local Disk가 자동 생성되는 Spec임을 알고 사용하는 것을 가정함.
- Spider에서는 Root Disk와 동일한 방법으로 Spider 사용자에게 별도로 정보를 제공하거나 별도로 관리하는 방법을 제공하지 않음.
- 대상 VM 삭제시 자동으로 함께 삭제됨.
