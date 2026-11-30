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

check-ai-current-context() {
  local session_id=${1:-${CODEX_THREAD_ID:-}} remaining
  local sessions=${CODEX_HOME:-$HOME/.codex}/sessions

  [[ -n $session_id ]] || return 1

  remaining=$(fd --type f --hidden --no-ignore --extension jsonl --fixed-strings \
    "$session_id" "$sessions" --exec-batch jq -Rne '
      [inputs | fromjson? | select(.type == "event_msg" and .payload.type == "token_count")
        | select((.payload.info.model_context_window | type) == "number"
            and (.payload.info.last_token_usage.total_tokens | type) == "number")]
      | max_by(.timestamp).payload.info // empty
      | .model_context_window as $window
      | 12000 as $baseline
      | if $window <= $baseline then 0 else
          ([$window - ([.last_token_usage.total_tokens, $baseline] | max), 0] | max)
          * 100 / ($window - $baseline) | round
        end
    ') || return 1
  [[ -n $remaining ]] || return 1

  printf '%s\n' "$remaining"
}

# Codex sends Stop event JSON on stdin
check-ai-current-context-hook() {
  local session_id remaining

  session_id=$(jq -er 'select(.stop_hook_active != true) | .session_id | strings | select(length > 0)') || return 0
  remaining=$(check-ai-current-context "$session_id") || return 0
  ((remaining < 20)) || return 0

  jq -cn --arg reason "Remaining context is $remaining%. If work remains, follow the Codex session handoff instructions in AGENTS.md. If work is complete, finish normally." \
    '{decision: "block", $reason}'
}
