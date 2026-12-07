# 테스트 작성

테스트는 `src/test/java/tomato/` 에 있다(JUnit 5). 실행 명령은 CLAUDE.md 에 있다.

- **상태를 매번 비운다.** 저장소가 static 이라 테스트끼리 데이터가 섞인다. `@BeforeEach` 에서 쓰는 모듈의 reset 을 부른다 — `TaskService.resetTasks()` · `Mailer.clearOutbox()` · `CommentService.resetComments()` · `UploadService.resetAttachments()`.
- **테스트는 `main` 을 거치지 않는다.** `@SpringBootTest` 라도 `.env` · 로그 파일 · 예시 할 일(`Seed`) · 메일 콘솔 출력이 없다. 설정 값은 기본값으로 동작한다.
- **현재 시각은 넘겨준다.** 판정 함수는 `now` 를 인자로 받으므로 `LocalDateTime.now()` 대신 `LocalDateTime.of(2026, 12, 7, 9, 0)` 처럼 고정한다.
- **API 테스트**는 `@SpringBootTest` + `@AutoConfigureMockMvc` 로 한다(`ApiTest`). 서비스 로직은 static 메서드를 직접 부른다.
- **보낸 메일 확인**은 `Mailer.sentMails()` 로 한다.
