## GCP
* #### Service Account 생성
  - GCP Console → `IAM & Admin` → `Service Accounts`
  - Service Account 생성(또는 기존 Service Account 활용)
  - Storage Admin 역할(Role) 부여
    - Service Account 선택
    - `Permissions` → `Manage access` → `Add another role`: Storage Admin role 추가

* HMAC Key 발급 (Interoperability Key)
  - GCP Console → `Cloud Storage` → `Settings` → `Interoperability`
  - `Access keys for service accounts`에서 Service Account 선택 → `Create a key` 선택
  - 발급된 다음 Key 복사 후 활용
    ```
    Access Key: XXXX
    Secret: YYYY
    ```

Service Account 선택 후 키 생성
<br>

<div align="center">
