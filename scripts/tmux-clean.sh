#!/bin/bash

# 시작 디렉토리가 사라진 tmux 세션을 찾아, 확인을 받은 뒤 종료한다.

orphans=()
for id in $(tmux list-sessions -F '#{session_id}' 2>/dev/null); do
  # -u: 로케일과 무관하게 한글 경로를 그대로 읽는다
  path=$(tmux -u display-message -p -t "$id" '#{session_path}')
  if [ -n "$path" ] && [ ! -d "$path" ]; then
    orphans+=("$id")
    echo "$(tmux -u display-message -p -t "$id" '#{session_name}')  ($path)"
  fi
done

if [ ${#orphans[@]} -eq 0 ]; then
  echo "정리할 세션이 없습니다."
  exit 0
fi

read -r -p "위 세션 ${#orphans[@]}개를 종료할까요? [y/N] " answer
case "$answer" in
  y | Y) ;;
  *) exit 0 ;;
esac

for id in "${orphans[@]}"; do
  tmux kill-session -t "$id"
done
