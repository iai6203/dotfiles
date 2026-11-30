# [Herdr](https://herdr.dev/)

## 설정

[`config.toml`](config.toml)은 navigate mode에서 spaces 목록을 `j`/`k`로 이동하도록 설정합니다. 패널 이동 키는 기본값을 유지합니다. 기존 `~/.config/herdr/config.toml`을 백업한 뒤 저장소 루트에서 실행합니다.

```sh
ln -sf "$(pwd -P)/config/herdr/config.toml" ~/.config/herdr/config.toml
herdr server reload-config
```
