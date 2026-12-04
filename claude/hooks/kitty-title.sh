#!/usr/bin/env bash
set -uo pipefail

state=${1:-idle}
[[ -n ${KITTY_PID:-} && -n ${KITTY_WINDOW_ID:-} ]] || exit 0

sock="unix:@kitty-${KITTY_PID}"
kc=(kitten @ --to "$sock")

if [[ $state == reset ]]; then
  "${kc[@]}" set-tab-title --match "window_id:${KITTY_WINDOW_ID}" "" >/dev/null 2>&1
  exit 0
fi

payload=$(cat)
transcript=$(jq -r '.transcript_path // empty' <<<"$payload" 2>/dev/null)

base=$("${kc[@]}" ls 2>/dev/null | jq -r --argjson wid "${KITTY_WINDOW_ID}" '
  [ .[].tabs[].windows[] | select(.id == $wid) | .title ] | first // empty
' 2>/dev/null | sed -E 's/^[^[:alnum:]]+[[:space:]]*//; s/ · [0-9.]+[kM]?$//')
[[ -n $base ]] || exit 0

used=""
if [[ -n $transcript && -r $transcript ]]; then
  total=$(tail -n 500 "$transcript" 2>/dev/null | jq -R -r '
    fromjson? | .message.usage // empty
    | (.input_tokens // 0) + (.cache_creation_input_tokens // 0)
    + (.cache_read_input_tokens // 0) + (.output_tokens // 0)
  ' 2>/dev/null | tail -n 1)
  if [[ $total =~ ^[0-9]+$ && $total -gt 0 ]]; then
    used=$(awk -v n="$total" 'BEGIN {
      if (n >= 1000000) printf "%.1fM", n/1000000
      else if (n >= 1000) printf "%.0fk", n/1000
      else printf "%d", n
    }')
  fi
fi

case $state in
  busy) glyph="◐" ;;
  *)    glyph="✳" ;;
esac

"${kc[@]}" set-tab-title --match "window_id:${KITTY_WINDOW_ID}" \
  "${glyph} ${base}${used:+ · ${used}}" >/dev/null 2>&1
exit 0
