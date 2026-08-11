# How to Obtain NHN RDS for MariaDB Access Keys

---

## NHN RDS for MariaDB 인증키 발급 가이드

* #### 서비스 활성화 (사전 조건)
  - NHN Cloud Console → 해당 프로젝트 → `서비스 선택`
  - **`RDS for MariaDB`** 활성화 필요

* #### User Access Key / Secret Access Key 발급
  - NHN Cloud Console → 우측 상단 `계정` → **`API 보안 설정`**
  - 발급 받은 다음 Key 값을 활용 (RDS for MySQL과 공용 Key)
    ```
    User Access Key:   WWWW
    Secret Access Key: XXXX
    ```

* #### URL / AppKey 발급
  - NHN Cloud Console → 해당 프로젝트 → `설정` → **`프로젝트 관리`**
  - `이용 중인 서비스` 목록에서 **`RDS for MariaDB`** 선택 → **`URL & Appkey`** 클릭
  - 발급 받은 다음 값을 활용
    ```
    URL:    https://kr1-rds-mariadb.api.nhncloudservice.com
    appKey: ZZZZ
    ```