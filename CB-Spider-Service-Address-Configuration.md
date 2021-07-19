
- K8S 환경에서 CB-Spider PoD 운영시 AdminWeb 서비스가 불가능함.
  - Spider Server IP:PORT와 Spider Service IP:Port가 서로 다름.
  - LOCALHOST 설정 개선만으로는 불가능함.
- until v0.4.3: LOCALHOST
  - 공유기 내부 사설 IP 환경에서 또는 방화벽 내부에서 운영시 외부 browser에서 AdminWeb 접속 불가
     => LOCALHOST=ON 설정으로 같은 node에서 AdminWeb 운영가능하도록 설정
  - IP, Port, IP:Port 등을 직접 설정 가능
- since v0.4.4: Server Address and Service Address, 필요시 2개의 주소 설정/운영
  - SERVER_ADDRESS: 기존 LOCALHOST, ON|OFF 삭제, localhost도 SERVERADDRESS로 설정
  - SERVICE_ADDRESS: 외부로 오픈 되는 주소:포트, K8S와 같은 특수 환경에서만 설정
  - Default: SERVICE_ADDRESS 설정 없음. 
  - Address Configuration
    - SERVER_ADDRESS=Server IP : Server Port
    - SERVICE_ADDRESS=Service IP : Service Port


![image](https://user-images.githubusercontent.com/46367962/126093985-090faa20-87f7-40e6-9572-cf4c4d8c4f9f.png)