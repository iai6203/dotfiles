#!/bin/bash

# 디렉토리(기본값: 현재 디렉토리)의 tmux 세션을 연다.
# 해당 디렉토리의 세션이 이미 있으면 새로 만들지 않고 그 세션으로 이동한다.

dir=$(cd -- "${1:-.}" && pwd -P) || exit 1

# 같은 디렉토리에서 시작한 세션 찾기
session=""
for id in $(tmux list-sessions -F '#{session_id}' 2>/dev/null); do
  if [ "$(tmux -u display-message -p -t "$id" '#{session_path}')" = "$dir" ]; then
    session=$id
    break
  fi
done

# 없으면 "상위폴더/폴더" 이름으로 생성 (worktree끼리 폴더명이 겹치는 것을 방지)
if [ -z "$session" ]; then
  name="$(basename "$(dirname "$dir")")/$(basename "$dir")"
  # "."과 ":"은 tmux 대상 지정 문법에 쓰이므로 치환
  session=$(tmux -u new-session -d -P -F '#{session_id}' -s "${name//[.:]/_}" -c "$dir") || exit 1
fi

# tmux 안에서는 세션을 중첩하지 않고 전환
if [ -n "$TMUX" ]; then
  tmux switch-client -t "$session"
else
  tmux attach-session -t "$session"
fi
