# notify 모듈 명세서

> graph.sh 출력 근거로 만든 문서. 직접 고치지 말고 `/arch-map` 을 다시 실행한다.

## 맡는 일

- 마감 알림(마감 당일) · 기한 지남 · 상태 변경 메일을 만들고 보낸다. `NOTIFY_ENABLED=false` 면 끈다 — `NotifyService.java`
- 실제 발송 대신 메모리 outbox 에 쌓고, 서버 실행 때만 콘솔에 찍는다. 받는 사람은 `TEAM_MAIL` — `Mailer.java`, `Mail.java`
- `GET /api/notify/preview?date=`, `POST /api/notify/run` — `NotifyController.java`

## 의존

- `notify → tasks` — 순환

## 의존받음

- `tasks → notify`

## 규칙

- 대상 판정은 `tasks.Due` 를 쓴다. 날짜 계산을 이 모듈에 따로 두지 않는다.
- 날짜 로직은 `LocalDateTime now` 를 인자로 받는다(컨트롤러만 현재 시각을 넘긴다).
- 메일을 검증하는 테스트는 `Mailer.clearOutbox()` 를 부른다.
