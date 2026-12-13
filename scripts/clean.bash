#!/usr/bin/env bash

set -eu -o pipefail
# nullglob: prevent no-match glob from expanding to literal `*`
# dotglob: expand hidden too
shopt -s dotglob nullglob

log() {
  local scope=${1-clean} msg=${2-}
  printf "[%s] %s\n" "$scope" "$msg"
}

error() {
  local scope=${1-} msg=${2-}
  printf "[clean%s] %s\n" "${scope:+.$scope}" "$msg" >&2
}

try() {
  local scope=$1 msg=$2 err
  shift 2
  if err="$("$@" 2>&1 >/dev/null)"; then
    log "$scope" "$msg"
  else
    error "$scope" "${err:-$msg}"
  fi
}

try trash "Clear trash can (recycle bin)" \
  rm -rf "${HOME:?}/.local/share/Trash/"*

try opencode "Remove OpenCode artifacts" \
  rm -rf "${HOME:?}"/.local/share/opencode/{log,prompt-history.jsonl,snapshot,storage}

try claude "Remove Claude Code artifacts" \
  rm -rf "${HOME:?}"/.claude/{backups,telemetry,paste-cache}*
try claude "Remove Claude Code artifacts" \
  rm -rf "${HOME:?}"/.claude/history.jsonl

try codex "Remove Codex artifacts" rm -rf "${HOME:?}"/.codex/history.jsonl

# TODO: Test in laptop by running inside AI chat session for further diagnostic
remove-stale-skill() {
  local agents_dir="$HOME/.agents"
  local installed_skills_dir="$agents_dir/skills"
  local repo_skills_dir="$HOME/shared-configs/.agents/skills"
  local locked_skill_names installed_skill_dir skill_name removal_status

  locked_skill_names=$(jq -r '.skills | keys[]' "$agents_dir/.skill-lock.json") || return

  while IFS= read -r -d '' installed_skill_dir; do
    installed_skill_dir=${installed_skill_dir%/}
    skill_name=${installed_skill_dir##*/}

    if [[ ! -d "$repo_skills_dir/$skill_name" ]] ||
      rg --fixed-strings --line-regexp --quiet -- "$skill_name" <<<"$locked_skill_names"; then
      if rm -r -- "$installed_skill_dir"; then
        log skills "Removed stale skill: $installed_skill_dir"
      else
        removal_status=$?
        error skills "Failed to remove stale skill: $installed_skill_dir"
        return "$removal_status"
      fi
    fi
  done < <(fd --print0 --type directory --max-depth 1 . "$installed_skills_dir")
}
