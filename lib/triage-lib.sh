#!/usr/bin/env bash
# triage-lib.sh - pure helpers for git-branch-triage

EXTRA_PROTECTED=()
declare -A WORKTREE_BRANCHES=()

is_protected_branch() {
  local name="$1" pattern
  if [[ "${#EXTRA_PROTECTED[@]}" -gt 0 ]]; then
    for pattern in "${EXTRA_PROTECTED[@]}"; do
      # shellcheck disable=SC2254
      case "$name" in
        $pattern) return 0 ;;
      esac
    done
  fi
  case "$name" in
    main|master|develop|trunk) return 0 ;;
    release/*|hotfix/*|dependabot/*) return 0 ;;
    *) return 1 ;;
  esac
}

detect_base_ref() {
  local candidate ref
  for candidate in main master; do
    if git rev-parse --verify --quiet "refs/heads/$candidate^{commit}" >/dev/null; then
      echo "$candidate"
      return 0
    fi
  done
  ref="$(git symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null || true)"
  if [[ -n "$ref" ]] && git rev-parse --verify --quiet "$ref^{commit}" >/dev/null; then
    echo "$ref"
    return 0
  fi
  for candidate in origin/main origin/master develop; do
    if git rev-parse --verify --quiet "$candidate^{commit}" >/dev/null; then
      echo "$candidate"
      return 0
    fi
  done
  return 0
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

load_worktree_branches() {
  WORKTREE_BRANCHES=()
  local line ref
  while IFS= read -r line; do
    case "$line" in
      "branch refs/heads/"*)
        ref="${line#branch refs/heads/}"
        WORKTREE_BRANCHES["$ref"]=1
        ;;
    esac
  done < <(git worktree list --porcelain 2>/dev/null || true)
}

is_worktree_branch() {
  local name="$1"
  [[ -n "${WORKTREE_BRANCHES[$name]:-}" ]]
}

recommend_action() {
  local merged="$1" protected="$2" current="$3" worktree="$4" ustate="$5" age="$6" max_age="$7"
  if [[ "$current" == "yes" ]]; then echo "keep (current)"; return 0; fi
  if [[ "$worktree" == "yes" ]]; then echo "keep (worktree)"; return 0; fi
  if [[ "$protected" == "yes" ]]; then
    if [[ "$merged" == "yes" ]]; then echo "protected"; else echo "protected (unmerged)"; fi
    return 0
  fi
  if [[ "$merged" == "yes" ]]; then echo "delete (merged)"; return 0; fi
  if [[ "$ustate" == "gone" ]]; then echo "review (upstream gone)"; return 0; fi
  if [[ "$age" =~ ^[0-9]+$ && "$age" -gt "$max_age" ]]; then echo "review (stale)"; return 0; fi
  echo "keep"
}

action_code() {
  case "$1" in
    "keep (current)") echo "current" ;;
    "keep (worktree)") echo "worktree" ;;
    protected) echo "protected" ;;
    "protected (unmerged)") echo "protected-unmerged" ;;
    "delete (merged)") echo "delete" ;;
    "review (upstream gone)") echo "review-gone" ;;
    "review (stale)") echo "review-stale" ;;
    *) echo "keep" ;;
  esac
}
