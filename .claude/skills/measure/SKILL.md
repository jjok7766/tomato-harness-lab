---
name: measure
description: 측정표 productivity.csv 끝에 작업 1건의 측정 행을 1줄 덧붙인다.
disable-model-invocation: true
allowed-tools: Bash(printf *), Bash(tail *)
---

# measure — 측정표에 1행 추가

저장소 루트의 `productivity.csv` 끝에 행 1개를 덧붙인다.

## 컬럼 (이 순서 그대로)

`task_id,method,start,end,edits,tests_pass,cost_usd,note`

| 컬럼 | 뜻 | 형식 | 구분 |
|---|---|---|---|
| task_id | 과제 번호 | 예: `1-1` | |
| method | 작업 방식 | 자유 문자열 | |
| start | 시작 시각 | `HH:MM` | 속도 |
| end | 끝난 시각 | `HH:MM` | 속도 |
| edits | 사람이 직접 고친 횟수 | 0 이상 정수 | 품질 |
| tests_pass | 테스트 통과 | `true` · `false` | 품질 |
| cost_usd | 사용 비용(달러) | 숫자, 예: `0.42` | 비용 |
| note | 메모 | 자유 문자열 | |

## 순서

1. 값을 **하나씩** 위 컬럼 순서대로 묻는다. 한 번에 여러 개를 묻지 않는다. 대화에서 추측한 값으로 채우지 않는다.
2. 받을 때마다 형식을 확인하고, 맞지 않으면 그 값만 다시 묻는다.
   - start · end: `HH:MM` (00:00~23:59). end 가 start 보다 이르면 맞는지 한 번 확인한다.
   - edits: 0 이상 정수.
   - tests_pass: `true` 또는 `false` 만.
   - cost_usd: 0 이상 숫자. `$` 는 뺀다.
3. note: task_id 가 `1-1` 이면 묻지 않고 `분석 기록 없음` 으로 쓴다. 그 밖에는 묻고, 비워도 된다.
4. 값에 쉼표 · 큰따옴표 · 줄바꿈이 있으면 CSV 규칙대로 큰따옴표로 감싸고 안의 `"` 는 `""` 로 바꾼다.
5. 덧붙일 행을 보여 준 뒤 Bash 로 **파일 끝에 1행만** 덧붙인다.

   ```bash
   printf '%s\n' '1-1,claude,09:00,09:25,2,true,0.42,분석 기록 없음' >> productivity.csv
   ```

   - 반드시 `>>` 로 덧붙인다. `>` · `sed -i` · Edit · Write 로 파일을 다시 쓰지 않는다.
   - 기존 행(헤더 포함)은 절대 고치거나 지우지 않는다. 잘못 넣은 행도 직접 지우지 말고 사람에게 알린다.
6. `tail -n 2 productivity.csv` 로 마지막 행을 보여 주고 끝낸다.
