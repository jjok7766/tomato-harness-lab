# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

사내 「할 일 게시판」 — Java 21 · Spring Boot API + React(Vite) 화면. 저장소는 메모리.

## 테스트

```bash
./gradlew test                                               # 전체 (Windows: gradlew.bat test)
./gradlew test --tests 'tomato.DueTest'                      # 클래스 1개
./gradlew test --tests 'tomato.DueTest.yesterdayIsOverdue'   # 1개 — @DisplayName 이 아니라 메서드 이름
./gradlew compileJava compileTestJava                        # 컴파일만 (린터 없음)
```

## 항상 지킬 규칙

- 주석 · `@DisplayName` · 오류 메시지 · 커밋 메시지는 한국어로 쓴다.
- 마감일은 `'YYYY-MM-DD'` 문자열로 저장하고, 판정은 로컬 날짜 기준이다.
- 상태는 `todo` · `doing` · `done` 3개뿐이다.
- 문서와 코드가 다르면 한쪽에 조용히 맞추지 말고 어느 쪽이 맞는지 먼저 확인한다.

## 상세 문서

- 실행 · 개발 환경 (JDK 21, Windows 주의점): @docs/setup.md
- 구조 — 모듈, 메모리 저장소, 마감일 판정, 오류 처리, 알려진 문서 불일치: @docs/architecture.md
- 테스트 작성: @docs/testing.md
- 알림 메일 — outbox, 끄는 법, 미리 보기 · 수동 실행: @docs/notify.md
