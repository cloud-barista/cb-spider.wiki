## GCP
* #### Service Account 생성
  - GCP Console → `IAM & Admin` → `Service Accounts`
  - Service Account 생성(또는 기존 Service Account 활용)
  - 대상 Service Account에 Storage Admin 역할(Role) 부여
    - 대상 Service Account 선택
    - `Permissions` → `Manage access` → `Add another role`: Storage Admin role 추가

* HMAC Key 발급 (Interoperability Key)
  - GCP Console → `Cloud Storage` → `Settings` → `Interoperability`
  - `Access keys for service accounts`에서 Service Account 선택 → `Create a key` 선택
  - 발급된 다음 Key 복사 후 활용
    ```
    Access Key: XXXX
    Secret: YYYY
    ```
---

## IBM
* #### COS(Cloud Object Storage) Instance 생성
  - IBM Cloud Console → Object Storage
  - Instance 생성 (기본 설정으로 생성 가능): `Create an instance` 클릭
    - `Service name` 입력
    - `Select a resource group`: `default`
    - `Create` 클릭

* HMAC Key 발급 (Service Credential)
  - 대상 COS Instance 선택 → `Service Credentials` → `New Credential` 클릭
    - `Control by Secrets Manager`: Off 설정
    - `Name:` 입력
    - `Role:`: `Manager` 선택
    - `Include HMAC Credential`: `On` 설정
    - `Add` 클릭
  - 발급된 Key 펼친 후 다음 Key 복사 활용
    ```
    ...
        "access_key_id": "XXXX",
        "secret_access_key": "YYYY"
    ...
    ```
