# 문서 · 코드 대조 — 불일치 목록

> 대조일 2026-12-07 · 브랜치 `work-3`
> 대조한 문서: `docs/design/아키텍처설계서.md`(DE-01) · `docs/design/기능정의서.md`(DE-02) · `README.md` 「설계 — 의존 방향」 절 · `docs/conventions/structure.md`(팀 규칙)
> 대조 기준: `docs/architecture/`(graph.sh 출력 `graph.txt` · 모듈 명세서) 와 `src/main/java/tomato/` · `web/src/App.tsx` 코드
> 「기준」 컬럼(어느 쪽이 맞는지 — 문서 · 코드 · 미정)은 2026-12-07 담당자 인터뷰로 채웠다. 코드와 설계 문서는 고치지 않았다.

## 1. 불일치

유형: 문서에만 있음 · 코드에만 있음 · 내용이 다름 · 규칙 위반

| 번호 | 유형 | 문서 근거 | 코드 근거(파일:줄) | 기준 | 조치 |
|---|---|---|---|---|---|
| M-01 | 문서에만 있음 | `README.md:58` — 의존 방향 「comments → notify (댓글 알림)」 | `src/main/java/tomato/comments/CommentService.java:5` — comments 가 import 하는 모듈은 `tasks` 하나뿐. graph.txt 에 `comments → notify` 줄이 없고 댓글 알림 코드도 없다 | 코드 | 완료(2026-12-07) — `README.md` 「의존 방향」 절을 graph.sh 출력 줄 그대로 다시 써 `comments → notify` 줄을 뺐다 |
| M-02 | 내용이 다름 | `README.md:60` — 「notify 는 tasks 를 import 하지 않는다. 알림에 필요한 할 일 정보는 tasks 가 넘겨준다」 | `src/main/java/tomato/notify/NotifyService.java:6`, `:7`, `:8` · `src/main/java/tomato/notify/NotifyController.java:12`, `:13`, `:14` — `tasks.Due` · `Task` · `TaskService` import. `NotifyService.java:60` 에서 `TaskService.listTasks()` 를 직접 부른다. graph.txt 「순환 1: notify → tasks → notify」 | 코드 | 완료(2026-12-07) — `README.md` 「의존 방향」 절을 graph.sh 출력 줄 그대로 다시 써 「notify 는 tasks 를 import 하지 않는다」 문장을 빼고 `notify → tasks` · 순환 줄을 넣었다 |
| M-03 | 코드에만 있음 | `README.md:46` — 「모듈은 3개다」(tasks · notify · comments). `docs/design/아키텍처설계서.md:28`~`36` — 3장 모듈 표에 `files` 행이 없다(1장 `:16` 에는 있음) | `src/main/java/tomato/files/FilesController.java:16`~`17` · `src/main/java/tomato/files/UploadService.java:13` — `files` 모듈(첨부 저장 · 조회), graph.txt `files → (없음)` | 미정 | 두 문서의 모듈 목록에 `files` 를 더하거나, 범위 밖 모듈임을 적는다 |
| M-04 | 코드에만 있음 | `docs/design/기능정의서.md:22`~`37` — 기능 목록에 알림 미리 보기가 없다(요구사항추적표 T-05 · 미결 Q-22) | `src/main/java/tomato/notify/NotifyController.java:21` — `GET /api/notify/preview` | 미정 | Q-22 결정 후 기능 목록에 올리거나 범위 밖으로 적는다 |
| M-05 | 코드에만 있음 | `docs/design/기능정의서.md:22`~`37` — 기능 목록에 첨부 저장 · 조회가 없다(요구사항추적표 T-05 · 미결 Q-22) | `src/main/java/tomato/files/FilesController.java:20`, `:32` — `POST` · `GET /api/tasks/{id}/files` | 미정 | Q-22 결정 후 기능 목록에 올리거나 범위 밖으로 적는다 |
| M-06 | 내용이 다름 | `docs/design/기능정의서.md:35` — FN-012 「보내는 날은 코드(마감 당일)와 주석(하루 전)이 달라 미결(Q-11)」 | `src/main/java/tomato/notify/NotifyService.java:12` 주석 「마감 하루 전에 보낸다」 ↔ `:28` `left < 1 && left >= 0` — 남은 날 0(마감 당일)만 고른다 | 미정 | Q-11 결정 후 주석이나 판정 중 한쪽을 고친다 |
| M-07 | 규칙 위반 | `docs/conventions/structure.md:7` 규칙 1 — 「날짜 문자열 변환은 `tomato.tasks.Due` 한 곳에서만 한다 — 다른 패키지(`server` 포함)는 … `Due.toDateString` 을 쓴다(… 시드가 같은 형식을 쓰게)」 | `src/main/java/tomato/server/Dates.java:13` — `String.format("%04d-%02d-%02d", …)` 로 형식을 직접 만든다. `src/main/java/tomato/server/Seed.java:14`, `:16`~`:19` 가 이 함수를 쓴다 | 문서 | 완료(2026-12-07) — `Dates.addDaysString` 을 `Due.toDateString(now.plusDays(n))` 로 바꿨다. `./gradlew test` 통과, `grep -rn '%04d-%02d-%02d' src/main/java/tomato/server/` 결과 없음 |
| M-08 | 규칙 위반 | `docs/conventions/structure.md:12` 예외 — 「`web/` 은 마감일을 판정하지 않는다 — API 가 준 `daysLeft` · `overdue` 를 그대로 보여 주고, 화면 글자만 만든다」 | `web/src/App.tsx:71` — `t.daysLeft ?? 0`. 마감일이 날짜 형식이 아니면 API 는 `daysLeft` 를 빼는데(`src/main/java/tomato/tasks/TaskView.java:16`), 화면이 0 으로 채워 「D-day」(마감 당일)로 표시한다 | 미정 | 화면은 `daysLeft` 가 없으면 D-n 글자를 빼도록 고친다. 규칙 위반으로 볼지는 기준 확인 필요 |

### 대조 결과 일치한 항목 (참고)

- README `:56` `tasks → notify` · `:57` `comments → tasks` — graph.txt 와 같다.
- 아키텍처설계서 3장 의존 — `tasks → notify`(`:32`) · `notify → tasks`(`:33`) · `comments → tasks`(`:34`) · `server → tasks, notify`(`:31` — `Seed.java:4`~`5`, `TomatoApplication.java:7`)가 코드와 같다. 다만 설계서는 `tasks ↔ notify` 를 순환으로 적지 않았고, `notify` 를 「이번에 바꾸지 않는다」(`:33`)고 해 2차 개발 뒤에도 순환이 남는다.
- 아키텍처설계서 1장(현행 구조 `:16`~`:18`) — 모듈 · static 메모리 저장 · `data/uploads/` · `TaskView` 계산이 코드와 같다.
- 기능정의서 FN-001 · FN-002 · FN-003 · FN-004 · FN-013 · FN-014 — 처리 규칙이 코드와 같다(코드 위치는 요구사항추적표 「코드 위치」 열).
- structure.md 규칙 2(와일드카드 · 전체 이름 호출 금지) — `src/main/java` · `src/test/java` 에 `import tomato.x.*` 나 `tomato.x.Class.` 직접 호출이 없다.
- `docs/architecture/` 는 `server` 를 대상에서 빼므로 `server → tasks` · `server → notify` 가 graph.txt 에 없다 — 대조 범위 차이일 뿐 불일치로 세지 않았다.

## 2. 미구현 — 2차 계획 「(신규)」

설계 문서에 「(신규)」로 표시된 항목. 지금 코드에는 없다.

| 번호 | 항목 | 문서 근거 | 지금 코드 | 설계가 정한 모듈 | 관련 요구사항 |
|---|---|---|---|---|---|
| U-01 | 사원 목록 모듈(신규) | `docs/design/아키텍처설계서.md:35` | 사원 관련 패키지 · 클래스 없음(`src/main/java/tomato/` 아래 `comments` · `files` · `notify` · `server` · `tasks` 뿐) | 사원 목록(신규) — 패키지 위치 미결(Q-19) | REQ-F-003, REQ-F-004 |
| U-02 | 데이터베이스 접근 모듈(신규) · SQLite | `docs/design/아키텍처설계서.md:36`, `:42` · 그림 원본 `docs/diagrams/아키텍처구조도.mmd:11` | `build.gradle:21`~`25` 에 SQLite · JDBC · JPA 의존성 없음. 저장은 static 메모리 — `TaskService.java:12`, `CommentService.java:9` | 데이터베이스 접근(신규) — 위치 미결(Q-18 · Q-19) | REQ-N-001, REQ-N-002, REQ-N-003 |
| U-03 | `tasks` → 사원 목록(신규) · 데이터베이스 접근(신규) 의존 | `docs/design/아키텍처설계서.md:32` | graph.txt `tasks → notify` 만 있음 | tasks | REQ-F-001, REQ-F-002, REQ-N-001 |
| U-04 | `comments` → 데이터베이스 접근(신규) 의존 | `docs/design/아키텍처설계서.md:34` | graph.txt `comments → tasks` 만 있음 | comments | REQ-N-001 |
| U-05 | FN-005 담당자 지정(신규) | `docs/design/기능정의서.md:28` | `src/main/java/tomato/tasks/Task.java:10`~`14` — 필드는 id · title · due · status 뿐, 담당자 없음 | tasks · 사원 목록(신규) · web | REQ-F-001, REQ-F-003 |
| U-06 | FN-006 담당자별 목록 거르기(신규) | `docs/design/기능정의서.md:29` | `src/main/java/tomato/tasks/TasksController.java:21` — `GET /api/tasks` 에 조건 파라미터 없음 | tasks · web | REQ-F-002 |
| U-07 | FN-007 사원 목록 조회(신규) | `docs/design/기능정의서.md:30` | 없음 | 사원 목록(신규) | REQ-F-003 |
| U-08 | FN-008 사원 목록 등록(신규) | `docs/design/기능정의서.md:31` | 없음 | 사원 목록(신규) — 방법 미결(Q-04) | REQ-F-004 |
| U-09 | FN-009 댓글 작성(신규) — API · 화면 · 요청 헤더 사용자 | `docs/design/기능정의서.md:32` | `src/main/java/tomato/comments/CommentService.java:15` 메서드만 있음. 컨트롤러 · 헤더 읽기 · 화면 없음 | comments · web | REQ-F-005, REQ-N-005 |
| U-10 | FN-010 댓글 조회(신규) — API · 화면 | `docs/design/기능정의서.md:33` | `src/main/java/tomato/comments/CommentService.java:24` 메서드만 있음 | comments · web | REQ-F-006 |
| U-11 | FN-011 댓글 삭제(신규) — 쓴 사람만 · 삭제 표시 | `docs/design/기능정의서.md:34` | 없음 — `CommentService` 에 삭제 메서드 없음, `Comment` 에 삭제 표시 필드 없음(`Comment.java:7`) | comments · 데이터베이스 접근(신규) · web | REQ-F-007, REQ-F-008, REQ-N-005 |
