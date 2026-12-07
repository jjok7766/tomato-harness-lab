#!/usr/bin/env bash
# PreToolUse 훅: Edit · Write 로 productivity.csv 를 고치지 못하게 막는다.
# 측정표는 /measure 스킬이 Bash 의 >> 로 1행씩만 덧붙인다.

input=$(cat)

# tool_input.file_path 값만 뽑는다(jq 가 없어 grep 으로 찾는다).
# Windows 경로는 JSON 안에서 \\ 로 이스케이프되므로 / 와 \ 를 모두 구분자로 본다.
if printf '%s' "$input" | grep -Eq '"file_path"[[:space:]]*:[[:space:]]*"([^"]*[\\/])?productivity\.csv"'; then
  echo "측정표는 /measure로 1행만 추가" >&2
  exit 2
fi

exit 0
