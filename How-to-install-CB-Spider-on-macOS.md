============== In this case: Big Sur 11.5.2

- [ ] **basic reference**
  - [Quick Start Guide](Quick-Start-Guide)

- [ ] **prerequisites**
- install Xcode (git, gcc 등 개발도구)
	- 터미널에서 'xcode-select --install' 실행
	- Big Sur에서는 터미널에서 git  엔터 등으로 자동 설치도 가능

- install go
	- https://golang.org/dl/
	- go version go1.17 darwin/amd64

- install iterm (terminal)
	- https://iterm2.com/downloads.html
	- 이후부터 iterm terminal에서 설치  진행

***

- [ ] **install CB-Spider**
- 다음 Quick Start Guide에서 'install CB-Spider Source'  부터 시작
	- ref) https://github.com/cloud-barista/cb-spider/wiki/Quick-Start-Guide

*** 

- [ ] **참고: 공유기/사설망 환경에서 AdminWeb 설정 방법**
  - 다음 가이드에서 `SERVICE_ADDRESS` 파트 참고
  - [How to install CB Spider on WSL2 under 공유기/사설망](How-to-install-CB-Spider-on-WSL2's-Ubuntu-under-공유기(in-the-private-Network))

- [ ] **참고: prompt 호환 문제**
- develop.env에 포함된 prompt 설정이 맥에서 호환이 안됨
- source develop.env 실행 후 prompt가 다음처럼 출력될 수 있음

    `\[\e[36;1m\]\u@\[\e[32;1m\]\h:\[\e[31;1m\]\W# \[\e[0m\]`

	- 거슬리면 다음처럼 PS1 설정을 comment 처리 후 terminal(iterm) 재실행
	- `cd $CBSPIDER_ROOT; vi develop.env`

			# terminal prompt
			#export PS1="\[\e[36;1m\]\u@\[\e[32;1m\]\h:\[\e[31;1m\]\W# \[\e[0m\]"

