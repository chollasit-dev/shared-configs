#!/usr/bin/env bash

# Use to log error from command to prepare before main command run
abort() {
  printf "%s\n" "$*" >&2
}

# Use to log error from main command which its purpose function or script name mean this
fail() {
  abort "$@"
}

notify-ai() {
  local type=${1-} harness=${2:-unknown} sess=${3:-unnamed}
  local question=${4-} reply=${5-} summary=${PWD##*/} body icon

  if ((${#question} > 200)); then
    question="${question:0:200}..."
  fi

  case "$type" in
  input)
    (($# == 5)) || {
      fail "notify-ai: expects 5 args (received $#)"
      return 1
    }
    icon=dialog-question
    if [[ -n $reply ]]; then
      body="$sess: $question"$'\n'"User: $reply"
    else
      summary="$harness: $summary"
      body=$question
    fi
    ;;
  done)
    icon=dialog-information
    if [[ -n $question || -n $reply ]]; then
      body="Q: $question"$'\n'"A: $reply"
    else
      body=$summary
      summary="$harness: done"
    fi
    ;;
  *)
    fail 'Usage: notify-ai {input|done} harness session question reply'
    return 2
    ;;
  esac

  notify-send \
    --app-name="$harness" \
    --icon="$icon" \
    --hint="string:synchronous:$PWD-$harness-$sess-$type" \
    -- "$summary" \
    "$body"
}

# Codex and Claude send hook event JSON on stdin
notify-ai-hook() {
  local type=$1 harness=$2 fallback=${3-}
  local -a fields=()

  mapfile -d '' -t fields < <(
    jq --raw-output0 --arg type "$type" '
      (.session_id // ""),
      (if $type == "input" then
        (.tool_input.questions[0] | .question // .title // "")
      else "" end)
    ' 2>/dev/null
  )

  notify-ai "$type" "$harness" "${fields[0]-}" "${fields[1]:-$fallback}" ''
}
