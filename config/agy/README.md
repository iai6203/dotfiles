# [Antigravity CLI](https://antigravity.google)

## Statusline

모델명(effort), 주간/세션 사용량과 리셋 시각, 컨텍스트 사용률을 표시합니다.

```
Gemini4Neon(medium) week 56% (reset 10/18 14:06) session 12% (reset 02:46) ctx 42%
```

### Requirements

- [`jq`](https://github.com/jqlang/jq)
- `awk`

### Install

```sh
ln -s ~/projects/personal/dotfiles/config/agy/statusline.sh ~/.gemini/antigravity-cli/statusline.sh
```

`agy` 프롬프트에서 아래 슬래시 명령어를 실행하거나,

```text
/statusline bash ~/.gemini/antigravity-cli/statusline.sh
```

`~/.gemini/antigravity-cli/settings.json`에 아래 설정을 추가합니다.

```json
"statusLine": {
  "type": "command",
  "command": "bash ~/.gemini/antigravity-cli/statusline.sh",
  "enabled": true,
  "stack_with_default": false
}
```
