# 구성도

> graph.sh 출력(`graph.txt`) 근거로 만든 문서. 직접 고치지 말고 `/arch-map` 을 다시 실행한다.
> 대상: `src/main/java/tomato/` 아래 패키지(`server` 제외). 기준일 2026-12-07.

## 의존 방향

```mermaid
flowchart LR
    comments --> tasks
    notify --> tasks
    tasks --> notify
    files
    linkStyle 1,2 stroke:red,stroke-width:2px
```

빨간 선은 순환 의존이다. `files` 는 다른 모듈을 import 하지 않는다.

graph.sh 출력 (의존 — 모듈 → 의존하는 모듈):

```
comments → tasks
files → (없음)
notify → tasks
tasks → notify
```

## 모듈 목록

| 모듈 | 맡는 일 | 명세서 |
|---|---|---|
| `tasks` | 할 일 저장 · 상태 변경 · 마감일 판정 · 목록 응답 · `/api/tasks` | [tasks.md](modules/tasks.md) |
| `notify` | 마감 알림 · 기한 지남 · 상태 변경 메일, 메일 outbox · `/api/notify` | [notify.md](modules/notify.md) |
| `comments` | 할 일 댓글(HTTP 노출 없음) | [comments.md](modules/comments.md) |
| `files` | 첨부파일 업로드 · 목록 · `/api/tasks/{id}/files` | [files.md](modules/files.md) |

## 순환 의존

graph.sh 출력:

```
순환 1: notify → tasks → notify
```

근거 (graph.sh 출력 그대로):

```
notify → tasks  src/main/java/tomato/notify/NotifyController.java:12, src/main/java/tomato/notify/NotifyController.java:13, src/main/java/tomato/notify/NotifyController.java:14, src/main/java/tomato/notify/NotifyService.java:6, src/main/java/tomato/notify/NotifyService.java:7, src/main/java/tomato/notify/NotifyService.java:8
tasks → notify  src/main/java/tomato/tasks/TaskService.java:5
```

해석:

- `notify` 는 `Task` · `Due` · `TaskService` 를 써서 알림 대상을 고른다(`NotifyService`, `NotifyController`).
- `tasks` 는 `TaskService.updateStatus` 에서 상태가 실제로 바뀌면 `NotifyService.notifyStatusChange` 를 부른다 — 역방향 화살표는 이 한 줄(`TaskService.java:5` import)이다.
- 이 구조 때문에 `tasks` 만 따로 테스트 · 재사용할 수 없고, 상태 변경 테스트는 `Mailer` outbox 에 영향을 준다(docs/testing.md 의 `Mailer.clearOutbox()` 규칙이 그 결과다).
