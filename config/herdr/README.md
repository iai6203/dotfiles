# [Herdr](https://herdr.dev/)

## 설정

[`config.toml`](config.toml)

- prefix: `ctrl+]` (기본값 `ctrl+b`)
- navigate mode: spaces 목록 `j`/`k` 이동
- `prefix+d`: detach (tmux와 동일)
- `prefix+q`: pane 번호 표시 후 번호로 이동 ([herdr-display-panes](https://github.com/iai6203/herdr-display-panes) 플러그인)
- 나머지 키: 기본값 유지

## 설치

- 기존 `~/.config/herdr/config.toml` 백업 후 저장소 루트에서 실행

```sh
ln -sf "$(pwd -P)/config/herdr/config.toml" ~/.config/herdr/config.toml
herdr plugin install iai6203/herdr-display-panes
herdr server reload-config
```

- 플러그인 미설치 시 `prefix+q` 동작 안 함
- 플러그인 실행에 Python 3.9 이상 필요
