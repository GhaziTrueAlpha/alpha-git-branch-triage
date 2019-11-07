#!/usr/bin/env bash
# triage-lib.sh - pure helpers for git-branch-triage

is_protected_branch() {
  local name="$1"
  case "$name" in
    main|master|develop|trunk) return 0 ;;
    release/*|hotfix/*|dependabot/*) return 0 ;;
    *) return 1 ;;
  esac
}

age_days_from_iso() {
  local iso="$1" then_s now_s diff
  if ! then_s="$(date -d "$iso" +%s 2>/dev/null)"; then
    echo "-1"
    return 0
  fi
  now_s="$(date +%s)"
  diff=$(( (now_s - then_s) / 86400 ))
  if [[ "$diff" -lt 0 ]]; then diff=0; fi
  echo "$diff"
}

upstream_state() {
  local upstream="$1" track="$2"
  if [[ -z "$upstream" ]]; then
    echo "none"
  elif [[ "$track" == *gone* ]]; then
    echo "gone"
  else
    echo "tracking"
  fi
}
