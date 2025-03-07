<br>

## CB-Spider AI-Agent Beta 개요

* CB-Spider 활용을 도와 주는 상용 AI 기반 AI-Agent 도구를 실험용으로 제공한다.
  - `Experimental Features`
  - Since [v0.10.3](https://github.com/cloud-barista/cb-spider/releases/tag/v0.10.3)
* AI-Agent는 다음과 같이 `CMD-Agent` 및 `CallLog-Analyzer`를 베타 버전으로 제공한다. 

  <img width="800" alt="image" src="https://github.com/user-attachments/assets/25270667-3fad-4240-8161-fb618e0e2347">

<br>

* `CMD-Agent` 및 `CallLog-Analyzer` 도구의 제공 기능 및 활용 방법이 다음과 같다. 

<br>

---

<br>

### 1. CB-Spider CMD-Agent 개요
  ```
  ※ CMD-Agent: NLI(자연어 인터페이스)를 제공하는 AI 기반 CB-Spider curl 명령 생성 및 실행 도구
  ```

#### [개요]
  - CB-Spider는 Rest API를 제공하며, curl을 이용하여 실행 요청 가능함
  - CMD-Agent는 자연어를 이용한 자원 관리 요청을 Claude를 활용하여 Spider curl 명령으로 생성해줌
  - 사용자는 Spider Rest API 규격을 알지 못해도 자원을 관리할 수 있음
  - 현재, 생성된 결과 명령은 부정확할 수 있으며, 사용자의 교정이 필요할 수도 있음

#### [실행 방법]
* (사전 준비) Claude API Key 설정
  - (1) export CLAUDE_API_KEY="xxxx“
  - (2) 또는 다음 위치에 저장:  `~/.claude/claude_api.key`

* (사용 방법) AdminWeb: `AI-Agent -> CMD-Agent`
  - 좌측 예제 Prompt 선택 후 실행 요청
  - 또는 분석에 적합한 Prompt 입력 후 실행 요청

#### [결과 예시]

  <img width="900" alt="image" src="https://github.com/user-attachments/assets/50b21a17-13fa-4fa7-a628-28f5312d9125">

<br>


### 2. CB-Spider CallLog-Analyzer 개요
  ```
  ※ CallLog-Analyzer: NLI(자연어 인터페이스)를 제공하는 AI 기반 CB-Spider CallLog 분석 및 리포트 도구
  ```

#### [개요]
  - CB-Spider는 Cloud API를 호출시마다 Call Log를 기록하고 있음(위치: `./log/calllog/calllogs.log`)
  - CallLog-Analyzer는 Claude를 활용하여 Call Log 분석 및 Report & Insight 정보를 제공함
  - 최근 CallLog 1,000 라인에 대한 분석 제공함
  - Claude로부터 javascript 차트를 포함한 완성된 Html Page 형태로 반환 받아서 별도의 도구 설치가 불필요함
  - 분석/리포트 결과가 부적확할 수 있으, 약간 다른 의미의 분석 정보 및 Report를 제공할 수 있음
  - 동일 분석 요청에도 요청시마다 다른 분석 및 Report가 제공될 수 있음

#### [실행 방법]
* (사전 준비) Claude API Key 설정
  - (1) export CLAUDE_API_KEY="xxxx“
  - (2) 또는 다음 위치에 저장:  `~/.claude/claude_api.key`

* (사용 방법) 
  - AdminWeb: `AI-Agent -> CallLog-Analyzer`
  - 좌측 예제 Prompt 선택 후 실행 요청
  - 또는 관리에 적합한 Prompt 입력 후 실행 요청

#### [결과 예시]

  <img width="900" alt="image" src="https://github.com/user-attachments/assets/f19f1df3-35fe-4e1c-a3b9-2fdb424ff871">

<br>
