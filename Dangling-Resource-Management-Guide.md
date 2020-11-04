- Dangling Resource: spider에 등록된 자원과 실제 CSP 자원 맵핑이 깨진 자원
- AdminWeb 사용하여 다음과 같이 dangling 자원 관리 가능
  - CB-Spider AminWeb 기본 사용방법 참고: [`https://drive.google.com/drive/u/3/my-drive`](https://drive.google.com/drive/u/3/my-drive)
  ```
  (1) CONNECTION 선택
  (2) 해당 자원 'mgmt' 선택
  (3) 왼쪽 column이 spider id, 오른쪽 column이 system id(csp-id)
  (4) 예시 그림에서 왼쪽처럼 괄호가 쳐있으면 spider 메타 정보에는 없는 자원
  (5) 오른쪽에 괄호가 쳐있으면, spider 자원에는 있지만 CSP에는 없는 자원
  ```

![image](https://user-images.githubusercontent.com/46367962/98121036-177e3c80-1ef2-11eb-81d0-f0b6ff37db06.png)

- dangling 자원을 강제로 지우려면
  ```
  (1) mgmt 에서(management mode)
  (2) 아래처럼 지울 자원 선택하고
  (3) 'x' 클릭 (현재 VM은 버그가 있음, 2020.10.30)
  ```
![image](https://user-images.githubusercontent.com/46367962/98120912-edc51580-1ef1-11eb-926a-59ba151071f9.png)