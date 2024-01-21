```
  * AdminWeb은 쉽고 빠른 방법으로 CB-Spider의 기능을 경험해볼 수 있다. 
  * 본 가이드는 AdminWeb을 이용하여 Region/Zone 정보 제공 기능을 활용하는 방법을 기술 한다. 
```

## [준비 단계]
1. CB-Spider 서버 설치/가동(최신 소스): [가이드](https://github.com/cloud-barista/cb-spider/wiki/Quick-Start-Guide)
2. AdminWeb 접속 및 활용 가이드(W/ Browser): [가이드](https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-AdminWeb-%EB%8F%84%EA%B5%AC-%EC%86%8C%EA%B0%9C-%EB%B0%8F-%ED%99%9C%EC%9A%A9-%EA%B0%80%EC%9D%B4%EB%93%9C(Korean))

<br>

## [기능 활용]

### -------------------------------- AdminWeb 기반 Region/Zone 정보 활용 절차
(Mock 드라이버 중심으로 설명)
 
**1. Driver 등록: Mock 선택 => '+' 클릭**

<br>

![image](https://github.com/cloud-barista/cb-spider/assets/46367962/921d975c-c75e-4eca-b6ba-dc3df449728c)

- 다음처럼, 목록에 추가됩니다. 
- 아니면, 서버 비정상 동작

![image](https://github.com/cloud-barista/cb-spider/assets/46367962/91b1040d-1a2b-4119-a0da-492038944b27)

<br>

**2. Credential 등록, Region 등록**
- 생략: '1. Driver 등록'과 동일
- 대상 CSP가 다르면, Credential 입력 정보가 다릅니다.
- Combo Box에서 CSP 선택하면, 제공되는 기본 양식 참고해서 입력

<br>

**3. Connection 등록**
- 'Provider Name'에서 'MOCK'을 선택하면, 
- 앞 단계에서 등록한 값들로 기본 설정됨
- '+' 클릭해서 Connection 등록

<br>


**4. Connection 선택**
- 다음 그림처럼 앞 단계에서 등록한 Mock Connection을 선택
![image](https://github.com/cloud-barista/cb-spider/assets/46367962/49b5cd4f-df69-4069-a9f7-da72795ab579)

- 우측 상단에 선택한 CSP 표시되면 OK
![image](https://github.com/cloud-barista/cb-spider/assets/46367962/c2549782-aa2a-4a53-b96a-b7371a95143e)

<br>


**5. Region/Zone 정보 확인**
- 'Region/Zone 메뉴 클릭
- 다음처럼 테이블 보이면 OK
-  => **Region/Zone 목록 상태 등 정보 확인**

![image](https://github.com/cloud-barista/cb-spider/assets/46367962/061f0d99-bc67-4657-94b4-e0f65e4c15ff)

<br>


**6. 예시: Tencent Region/Zone 현황**

![image](https://github.com/cloud-barista/cb-spider/assets/46367962/5f729002-6c32-4904-bf54-fd4a877cae34)

