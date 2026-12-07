# comments 모듈 명세서

> graph.sh 출력 근거로 만든 문서. 직접 고치지 말고 `/arch-map` 을 다시 실행한다.

## 맡는 일

- 할 일에 댓글을 달고 할 일별 목록을 돌려준다. 없는 할 일이면 `IllegalArgumentException` — `CommentService.java`, `Comment.java`
- 컨트롤러가 없어 HTTP 로 노출되지 않는다.

## 의존

- `comments → tasks`

## 의존받음

- (없음)

## 규칙

- `tasks` 는 `TaskService.getTask` 로 존재 확인만 한다. `tasks` 쪽에서 `comments` 를 import 하지 않는다(새 순환 방지).
- 저장소가 `static` 이므로 테스트는 `CommentService.resetComments()` 로 비운다.
