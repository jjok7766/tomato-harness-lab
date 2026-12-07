# 실행 · 개발 환경

```bash
npm install          # 화면 패키지 — 처음 1번
npm run dev          # API(3000, gradlew bootRun) + 화면(5173) 동시 실행 — scripts/dev.mjs
./gradlew bootRun    # API 만
npm run dev:web      # 화면만 (Vite 가 /api 를 localhost:3000 으로 프록시)
npm run build:web    # web/dist 로 빌드
```

- Gradle 툴체인이 Java 21 을 요구하고 자동 다운로드 설정은 없다. JDK 21 이 기본이 아니면 `JAVA_HOME` 을 21 로 지정하고 실행한다.
- Windows 의 Claude Code 셸에는 `NoDefaultCurrentDirectoryInExePath=1` 이 걸려 있어 `npm run dev` 가 `gradlew.bat` 을 찾지 못한다. 그 프로세스에서만 이 변수를 지우고 실행한다.
- 서버를 띄우면 `logs/server.log` 에 요청 로그가 덧붙는다. 이 파일은 git 이 추적하고 있어 작업 트리가 바뀐 것으로 나온다.
- 설정 값은 환경 변수 → `.env` → 기본값 순서로 읽는다(`EnvLoader.get`). 키: `PORT` · `MAIL_HOST` · `MAIL_USER` · `MAIL_PASSWORD` · `TEAM_MAIL` · `NOTIFY_ENABLED`. `.env` 에는 메일 계정이 들어 있다.
