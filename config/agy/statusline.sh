#!/usr/bin/env bash
# Antigravity CLI status line: week N% (reset MM/DD HH:MM) session N% (reset HH:MM) ctx N%
input=$(cat)

fmt_iso() {
  local ts="$1" fmt="$2"
  # GNU date(-d)와 BSD date(-j -f / -r) 모두 지원
  date -d "$ts" "$fmt" 2>/dev/null || {
    local stripped="${ts%%.*}Z"
    TZ=UTC date -j -f "%Y-%m-%dT%H:%M:%SZ" "$stripped" "+%s" 2>/dev/null \
      | xargs -I{} date -r {} "$fmt" 2>/dev/null
  }
}

fmt_rel_sec() {
  local sec="$1" fmt="$2"
  local now
  now=$(date +%s)
  local target=$((now + sec))
  date -d "@$target" "$fmt" 2>/dev/null || date -r "$target" "$fmt" 2>/dev/null
}

IFS=$'\t' read -r used week_frac week_reset week_sec five_frac five_reset five_sec < <(
  printf '%s' "$input" | jq -r '
    def pick_bucket($pat):
      ((.model.id // .model.display_name // "") | ascii_downcase) as $m
      | (if ($m | test("gemini")) then "gemini" elif ($m != "") then "3p" else "" end) as $pref
      | ((.quota // {}) | to_entries | map(select(.key | test($pat; "i")))) as $all
      | (if $pref != "" then
           ($all | map(select(.key | test($pref; "i"))) | .[0]) // ($all | .[0])
         else
           ($all | .[0])
         end)
      | .value // {};

    pick_bucket("weekly|7d|seven") as $w
    | pick_bucket("5h|five") as $f
    | [
        (.context_window.used_percentage // "-"),
        ($w.remaining_fraction // "-"),
        ($w.reset_time // "-"),
        ($w.reset_in_seconds // "-"),
        ($f.remaining_fraction // "-"),
        ($f.reset_time // "-"),
        ($f.reset_in_seconds // "-")
      ] | map(tostring) | @tsv
  ' 2>/dev/null
)

parts=()

if [ -n "$week_frac" ] && [ "$week_frac" != "-" ]; then
  week=$(awk -v f="$week_frac" 'BEGIN { u = (1 - f) * 100; if (u < 0) u = 0; if (u > 100) u = 100; printf "%.0f", u }')
  w=$(printf '\033[01;35mweek %s%%\033[00m' "$week")
  w_ts=""
  if [ -n "$week_reset" ] && [ "$week_reset" != "-" ]; then
    w_ts=$(fmt_iso "$week_reset" '+%m/%d %H:%M')
  elif [ -n "$week_sec" ] && [ "$week_sec" != "-" ]; then
    w_ts=$(fmt_rel_sec "${week_sec%.*}" '+%m/%d %H:%M')
  fi
  [ -n "$w_ts" ] && w="$w$(printf ' \033[35m(reset %s)\033[00m' "$w_ts")"
  parts+=("$w")
fi

if [ -n "$five_frac" ] && [ "$five_frac" != "-" ]; then
  five=$(awk -v f="$five_frac" 'BEGIN { u = (1 - f) * 100; if (u < 0) u = 0; if (u > 100) u = 100; printf "%.0f", u }')
  s=$(printf '\033[01;33msession %s%%\033[00m' "$five")
  s_ts=""
  if [ -n "$five_reset" ] && [ "$five_reset" != "-" ]; then
    s_ts=$(fmt_iso "$five_reset" '+%H:%M')
  elif [ -n "$five_sec" ] && [ "$five_sec" != "-" ]; then
    s_ts=$(fmt_rel_sec "${five_sec%.*}" '+%H:%M')
  fi
  [ -n "$s_ts" ] && s="$s$(printf ' \033[33m(reset %s)\033[00m' "$s_ts")"
  parts+=("$s")
fi

if [ -n "$used" ] && [ "$used" != "-" ]; then
  parts+=("$(printf '\033[01;36mctx %.0f%%\033[00m' "$used")")
fi

printf '%s' "${parts[*]}"
