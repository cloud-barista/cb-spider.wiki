- Dangling Resource: Spider에 등록된 자원과 실제 CSP 자원 맵핑이 깨진 자원
- AdminWeb 도구를 사용하여 다음과 같이 dangling 자원 관리 가능
  - CB-Spider AdminWeb 도구 기본 사용 방법 참고: [`CB Spider AdminWeb 도구 소개 및 활용 가이드(Korean)`](https://github.com/cloud-barista/cb-spider/wiki/CB-Spider-AdminWeb-%EB%8F%84%EA%B5%AC-%EC%86%8C%EA%B0%9C-%EB%B0%8F-%ED%99%9C%EC%9A%A9-%EA%B0%80%EC%9D%B4%EB%93%9C(Korean))
  ```
  (1) CONNECTION 선택
  (2) 해당 자원의 'mgmt' 메뉴 선택
  (3) 왼쪽 column이 spider id, 오른쪽 column이 system id(csp-id)
  (4) 예시 그림에서 왼쪽처럼 괄호가 쳐있으면 Spider 메타 정보에는 없는 자원
  (5) 오른쪽에 괄호가 쳐있으면, Spider 자원에는 있지만 CSP에는 없는 자원
  ```

![image](https://user-images.githubusercontent.com/46367962/106747538-652c5180-6667-11eb-89a3-a1cc0880241d.png)

- dangling 자원을 강제로 지우려면
  ```
  (1) 해당 자원의 'mgmt' 메뉴 선택
  (2) 아래처럼 지울 자원 선택하고
  (3) 'x' 클릭 (현재 VM 삭제는 버그가 있음, 2021.02.03)
  ```

![image](https://user-images.githubusercontent.com/46367962/106747743-a7ee2980-6667-11eb-85ce-67350f5d8f30.png)
---------------------
