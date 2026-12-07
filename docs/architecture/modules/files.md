# files 모듈 명세서

> graph.sh 출력 근거로 만든 문서. 직접 고치지 말고 `/arch-map` 을 다시 실행한다.

## 맡는 일

- base64 JSON 본문을 디코드해 `data/uploads/<taskId>-<파일이름>` 에 쓰고, 첨부 목록을 메모리에 둔다 — `UploadService.java`, `Attachment.java`
- `POST/GET /api/tasks/{id}/files` — `FilesController.java`

## 의존

- `files → (없음)`

## 의존받음

- (없음)

## 규칙

- URL 접두사(`/api/tasks`)는 `tasks` 와 같지만 코드 의존은 없다. 할 일 존재 확인을 하지 않으므로 없는 `id` 에도 저장된다 — 확인을 더하면 `files → tasks` 의존이 생긴다.
- 저장 경로는 `basename` 으로 경로를 떼어 낸 이름만 쓴다.
- 저장소가 `static` 이므로 테스트는 `UploadService.resetAttachments()` 로 비운다.
