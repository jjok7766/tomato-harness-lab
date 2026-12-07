---
문서명: ERD(엔티티 관계도)
문서ID: DE-06
단계: 설계
방법론: 객체지향(CBD)
버전: 0.1
작성일: 2026-12-07
작성자:
근거 문서: docs/analysis/요구사항정의서.md, docs/analysis/총괄테스트계획서.md, docs/design/아키텍처설계서.md, docs/design/기능정의서.md, src/main/java/tomato/tasks/Task.java, src/main/java/tomato/comments/Comment.java, src/main/java/tomato/files/Attachment.java, src/main/java/tomato/notify/Mail.java
---

# ERD (엔티티 관계도)

![ERD](../diagrams/out/ERD.png)

원본: `docs/diagrams/ERD.mmd` — 그림은 `npm run diagrams` 로 만든다

## 엔티티

| 엔티티 | 설명 | 관련 요구사항 |
|---|---|---|
| TASKS | 할 일(id · title · due · status)로 현행 Task 를 옮긴다. 담당자 컬럼 assignee_id(신규)를 더한다. | REQ-F-001, REQ-F-002, REQ-F-003, REQ-F-004, REQ-F-010, REQ-N-001, REQ-N-002, REQ-N-005 |
| EMPLOYEES(신규) | 담당자로 고를 사원 목록(약 40명)이다. 이름 밖의 항목과 사원 키는 미결(Q-07 · Q-23)이다. | REQ-F-011, REQ-F-013, REQ-N-002 |
| COMMENTS | 댓글(id · task_id · author · body)로 현행 Comment 를 옮긴다. 삭제 표시 컬럼 deleted(신규)를 더한다. | REQ-F-014, REQ-F-015, REQ-F-016, REQ-F-017, REQ-N-001, REQ-N-002, REQ-N-004 |

## 관계

| 관계 | 카디널리티 | 규칙 |
|---|---|---|
| EMPLOYEES(신규) — TASKS(담당) | 사원 0..1 : 할 일 0..N | 할 일 1건의 담당자는 최대 1명이고 사원 목록에 있는 사원만 가리킨다. 담당자 필수 여부는 미결(Q-06)이다. |
| TASKS — COMMENTS(댓글) | 할 일 1 : 댓글 0..N | 댓글은 반드시 있는 할 일에 달린다. 삭제는 deleted(신규)만 켜고 레코드는 남긴다. |
| COMMENTS.author — EMPLOYEES(신규) | 관계 없음 | author 는 요청 헤더의 사용자 이름 문자열로 저장한다. 사원 목록과 맞출지는 미결(Q-04 · Q-23)이다. |

## 미결 사항

Q-01 ~ Q-21 은 요구사항 정의서 · 총괄테스트 계획서 · 아키텍처 설계서 · 기능정의서의 같은 번호를 가리킨다. 이 문서는 Q-04 · Q-06 · Q-07 · Q-09 · Q-15 를 참조한다. 첨부 목록(현행 Attachment)과 메일 outbox(현행 Mail)는 DB 저장 여부가 미결(Q-09)이라 엔티티에 넣지 않았다.

| 번호 | 내용 | 관련 요구사항 | 확인할 사람 |
|---|---|---|---|
| Q-22 | 댓글 · 할 일에 작성 시각 같은 시각 컬럼이 필요한가(댓글 표시 순서 포함)? 요청서 · 회의록에 없다. | REQ-F-015, REQ-N-001 | 경영지원팀 |
| Q-23 | 사원 엑셀에 사번 같은 고유 값이 있는가? 동명이인일 때 요청 헤더의 사용자 이름과 사원을 어떻게 맞추는가? | REQ-F-011, REQ-F-013, REQ-N-004 | 경영지원팀 |
