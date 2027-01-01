# [tmux](https://github.com/tmux/tmux)

## Install

플러그인은 [TPM](https://github.com/tmux-plugins/tpm)으로 관리합니다.

```sh
git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
```

tmux 실행 후 아래 키로 플러그인을 관리합니다.

- `prefix + I`: 플러그인 설치
- `prefix + U`: 플러그인 업데이트
- `prefix + alt + u`: 목록에서 제거된 플러그인 정리

## Pane 크기 조절

`prefix + r`로 리사이즈 모드에 들어갑니다. 모드가 켜져 있는 동안 상태 표시줄 왼쪽에 `RESIZE`가 표시됩니다.

- `h/j/k/l`, 방향키: 5칸씩 조절
- `H/J/K/L`: 1칸씩 조절
- `Esc`, `Enter`, `q`: 모드 종료 (지정되지 않은 키를 눌러도 종료)

## 디렉토리별 세션

`.zshrc`에 등록된 alias로 `scripts/`의 스크립트를 실행합니다.

- `t`: 현재 디렉토리의 세션을 엽니다. 이미 있으면 그 세션으로 이동합니다.
- `t <경로>`: 지정한 디렉토리의 세션을 엽니다.
- `tclean`: 시작 디렉토리가 사라진 세션을 보여주고, 확인 후 종료합니다.

## Plugins

### Theme

- [Catppuccin](https://github.com/catppuccin/tmux)
- [tmux-cpu](https://github.com/tmux-plugins/tmux-cpu)
- [tmux-battery](https://github.com/tmux-plugins/tmux-battery)
