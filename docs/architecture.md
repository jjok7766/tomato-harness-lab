# 구조

패키지(모듈)는 `src/main/java/tomato/` 아래 `tasks` · `notify` · `comments` · `files` · `server` 다. API 명세는 `openapi.yaml`, 화면은 `web/src/App.tsx` 하나다.

- **서비스는 스프링 빈이 아니다.** `TaskService` · `NotifyService` · `CommentService` · `UploadService` · `Mailer` 는 static 메서드와 static 필드(메모리 저장소)로 되어 있고, 컨트롤러가 직접 호출한다. 서버를 끄면 데이터가 사라진다.
- **서버로 띄울 때만 켜지는 것.** `TomatoApplication.main` 이 `.env` 를 시스템 속성으로 읽고(`EnvLoader`), `ServerLog.enabled` · `Mailer.consoleEnabled` 를 켜고, 오늘 기준 예시 할 일 6개를 넣는다(`Seed`).
- **마감일 판정은 `tasks.Due` 한 곳이다.** 목록 응답(`TaskView` 의 `daysLeft` · `overdue`)과 알림 메일(`NotifyService`)이 같은 함수를 쓰므로, 판정을 바꾸면 두 곳 모두 영향을 받는다. 마감일이 없거나 날짜 형식이 아니면 남은 날 수는 `null` 이다.
- **상태 변경 → 알림.** `TaskService.updateStatus` 는 값이 실제로 바뀌었을 때만 `NotifyService.notifyStatusChange` 를 부른다.
- **오류 응답.** 입력 오류는 `ValidationError` 를 던진다. 이것을 400 `{ "error": "..." }` 으로 바꾸는 `@ExceptionHandler` 는 `TasksController` 안에만 있다. 그 밖의 예외는 `server.ErrorHandler` 가 로그에 스택을 남기고 500 `{ "error": "서버 오류" }` 로 응답한다. 다른 컨트롤러에서 `ValidationError` 를 던지면 500 이 된다.
- **요청 본문은 `Map<String, Object>` 로 받는다.** 타입 검사는 서비스(`createTask` 의 제목 1~100자 등)와 컨트롤러에서 직접 한다.
- **첨부파일(`files`)** 은 base64 본문을 받아 `data/uploads/{taskId}-{파일이름}` 에 쓴다(`data/` 는 gitignore). 목록은 메모리에만 있다.

## 문서와 코드가 다른 곳 (어느 쪽이 맞는지 확인 필요)

- README 는 「notify 는 tasks 를 import 하지 않는다」고 하지만, `NotifyService` · `NotifyController` 는 `tasks.Due` · `Task` · `TaskService` 를 import 한다.
- README 는 「마감 하루 전에 알림」이라고 하지만, `NotifyService.shouldRemind` 는 남은 날 수가 0 일 때(마감 당일)만 보낸다(`left < 1 && left >= 0`).
- README 의 모듈 표와 API 표, `openapi.yaml` 에 `files` 모듈(`/api/tasks/{id}/files`)과 `/api/notify/*` 가 없다.
- 버전이 `package.json` 은 0.3.1, `build.gradle` · CHANGELOG 는 0.3.0 이다.
