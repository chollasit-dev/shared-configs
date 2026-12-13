# shellcheck shell=bash

# $status only works in Zsh

# Use to log error from command to prepare before main command run
abort() {
  printf "%s\n" "$*" >&2
}

# Use to log error from main command which its purpose function or script name mean this
fail() {
  abort "$@"
}

group-args() {
  local item
  for item in "$@"; do
    if [[ $item == -* ]]; then
      local flags="$flags $item"
    else
      local args="$args $item"
    fi
  done
  printf '%s\n' "$flags" "$args"
}

notify-done() {
  local start=$SECONDS exit_code=0
  "$@" || exit_code=$?
  local elapsed=$((SECONDS - start))

  local result=Sucess
  local details="$elapsed s"
  if [[ $exit_code != 0 ]]; then
    result=Fail
    details+=" · Exit code $exit_code"
  fi
  local directory=${PWD##*/}
  local summary="$result · ${directory:-/}"
  local body="$*"$'\n'"$details"

  notify-send --urgency=critical "$summary" "$body"
  return "$exit_code"
}

wm() {
  local dir=
  dir=$(fd -g '.workmux.yaml' "$HOME" --hidden --no-ignore --exec dirname | fzf)
  if [[ -n $dir ]]; then
    cd "$dir" || return 1
  else
    abort "wm: no workspace selected"
    return 130 # Empty selection mean cancelled `CTRL + C`
  fi
}

wmo() {
  local cwd=$PWD branch err_status=0 start_session_id worktree workspace_dir sessions session session_path target=
  wm || return $?

  if ! branch=$(git branch --show-current 2>/dev/null) || [[ -z $branch ]]; then
    cd "$cwd" || :
    abort "wmo: could not find current Git branch. Make sure workspace is Git repository"
    return 1
  fi

  if [[ -n ${TMUX:-} ]]; then
    workmux open "$branch"
    return $?
  fi

  worktree=$(workmux path "$branch") || return $?
  workspace_dir=$(pwd -P) || return $?
  if [[ $workspace_dir != "$worktree/"* ]]; then
    workspace_dir=$worktree
  fi

  if ! tmux has 2>/dev/null; then
    start_session_id=$(tmux new-session -dP -F '#{session_id}') || {
      err_status=$?
      abort "wmo: could not create temporary tmux session"
      return $err_status
    }
  fi

  # --background gives no error when no existing client attach to any session
  workmux open --background "$branch" || err_status=$?
  if [[ -n ${start_session_id:-} ]]; then
    tmux kill-session -t "$start_session_id" || :
  fi
  ((err_status == 0)) || return "$err_status"

  sessions=$(tmux list-sessions -F '#{session_id} #{session_path}') || return $?
  while IFS= read -r session; do
    session_path=${session#* }
    if [[ $session_path != "$worktree" && $session_path != "$workspace_dir" ]]; then
      continue
    fi
    if [[ -n $target ]]; then
      target=
      break
    fi
    target=${session%% *}
  done <<<"$sessions"
  if [[ -z $target ]]; then
    fail "wmo: could not identify unique tmux session for $worktree"
    return 1
  fi

  tmux attach -t "$target" || {
    err_status=$?
    fail "wmo: could not attach to tmux session $target"
    return "$err_status"
  }
}
