# tasks 모듈 명세서

> graph.sh 출력 근거로 만든 문서. 직접 고치지 말고 `/arch-map` 을 다시 실행한다.

## 맡는 일

- 할 일을 메모리 리스트에 저장하고 상태(`todo` · `doing` · `done`)를 바꾼다. 입력 오류는 `ValidationError` 로 던진다 — `TaskService.java`, `ValidationError.java`
- 마감일(`'YYYY-MM-DD'`) 판정 — 남은 날 수 · 기한 지남. 화면 응답과 알림 메일이 함께 쓴다 — `Due.java`, `TaskView.java`
- `GET/POST /api/tasks`, `PATCH /api/tasks/{id}/status`, `ValidationError` → 400 변환 — `TasksController.java`

## 의존

- `tasks → notify` — 순환

## 의존받음

- `comments → tasks`
- `notify → tasks`

## 규칙

- 「기한 지남」 · 남은 날 수 판정은 `Due` 한 곳에서만 고친다. 바꾸면 화면(`TaskView`)과 메일(`NotifyService`)이 함께 바뀐다.
- 화면에 마감 관련 값을 더할 때는 `TaskView` 에 필드를 더한다(화면에서 계산하지 않는다).
- `notify` 를 부르는 곳은 `TaskService.updateStatus` 의 `notifyStatusChange` 한 곳뿐이다(순환의 원인). 새 호출을 더하지 않는다.
- 저장소가 `static` 이므로 테스트는 `@BeforeEach` 에서 `TaskService.resetTasks()` 를 부른다.
