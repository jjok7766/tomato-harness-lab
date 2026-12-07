# 알림 메일

- **실제로 보내지 않는다.** `Mailer.sendMail` 은 static outbox 에 쌓고, 서버 실행 중에만 콘솔에 `[mail] 받는사람 · 제목` 을 찍는다. 받는 사람은 `TEAM_MAIL`(기본 `team@tomato.example`).
- **종류 3개** — `[마감 알림]` · `[기한 지남]` 은 매일 1번(`runDailyNotify`), `[상태 변경]` 은 상태가 바뀔 때마다.
- **끄는 법** — `.env` 의 `NOTIFY_ENABLED=false` 후 서버를 다시 띄운다. 매일 알림과 상태 변경 알림이 함께 꺼진다.
- **미리 보기** — `GET /api/notify/preview?date=YYYY-MM-DD` 는 그날 09:00 기준으로 보낼 메일을 보여 주기만 한다.
- **지금 보내기** — `POST /api/notify/run`. 원래는 매일 아침 스케줄러가 부를 자리지만 스케줄러는 아직 없다.
- 「기한 지남」 메일은 목록 화면의 「기한 지남」 표시와 같은 판정(`Due.isOverdue`)을 쓰고, 완료(`done`)한 할 일은 빠진다.
