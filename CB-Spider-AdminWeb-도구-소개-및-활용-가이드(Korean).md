### AdminWeb Tool 개발 주안점 및 특징
---------------
#### CSP별 입력 정보 샘플 제공
- Before: Spider 처음 활용시 API별 입력 정보 설정이 어려움
- After: 자원별/CSP별 샘플 정보 자동 제공으로 사용자/개발자 고민 해결

#### CB-Spider 활용 및 CB-Spider 개발 시 자원의 상태 확인 및 관리 등에 활용
- Before: curl 등을 활용한 로그 출력 속에서 눈을 통한 scroll & correctness 확인
- After: GUI 기반 편리한 핀셋 정보 제공 및 자원 관리 가능

#### 망가진 자원 맵핑 관리 기능 제공
- Before: Spider와 각 CSP간의 맵핑 정보 오류 시, Spider 메타정보 초기화 및 CSP 웹콘솔을 활용한 복잡한 삭제 및 관리 필요
- After: 별도의 CSP 콘솔이나 전용 도구 활용 없이 맵핑 정보 관리 가능
- 자원 맵핑 관리 가이드 참고: [`https://github.com/cloud-barista/cb-spider/wiki/Dangling-Resource-Management-Guide`](https://github.com/cloud-barista/cb-spider/wiki/Dangling-Resource-Management-Guide)
---------------
### 참고
---------------
#### 시험된 브라우저: Chrome, Safari
#### 주의사항: 
- 처리 시간이 길어도 Progress bar를 제공하지 않음
- 자원 삭제 요청시 경고 없이 바로 삭제됨
---------------
### CB-Spider AdminWeb 도구 활용 가이드
---------------

![image](https://user-images.githubusercontent.com/46367962/106743175-60649f00-6661-11eb-8286-94701c9fc998.png)

---------------
![image](https://user-images.githubusercontent.com/46367962/106743343-99047880-6661-11eb-84ca-2c19899fd879.png)

---------------
![image](https://user-images.githubusercontent.com/46367962/106743390-ab7eb200-6661-11eb-9395-d26abe61d7ff.png)

---------------
![image](https://user-images.githubusercontent.com/46367962/106743538-e08b0480-6661-11eb-81f3-33f91c4f0e33.png)

---------------
![image](https://user-images.githubusercontent.com/46367962/106743577-f0a2e400-6661-11eb-9e7a-96d1e5a06dc5.png)

---------------
![image](https://user-images.githubusercontent.com/46367962/106743610-fbf60f80-6661-11eb-8f52-5a7b323dc82f.png)

---------------
![image](https://user-images.githubusercontent.com/46367962/106743661-087a6800-6662-11eb-8899-346299f30195.png)

---------------
