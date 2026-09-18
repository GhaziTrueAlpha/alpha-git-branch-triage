#!/usr/bin/env bash
# collect.sh - gather local branch metadata into parallel arrays

BRANCH_NAMES=()
BRANCH_AGE=()
BRANCH_MERGED=()
BRANCH_UPSTREAM=()
BRANCH_USTATE=()
BRANCH_ACTION=()
BRANCH_CODE=()
BRANCH_WORKTREE=()
BRANCH_DELETABLE=()

collect_branches() {
  BRANCH_NAMES=(); BRANCH_AGE=(); BRANCH_MERGED=(); BRANCH_UPSTREAM=()
  BRANCH_USTATE=(); BRANCH_ACTION=(); BRANCH_CODE=(); BRANCH_WORKTREE=(); BRANCH_DELETABLE=()
  local name sha cdate upstream track age merged protected is_current worktree ustate action code deletable
  while IFS=$'\t' read -r name sha cdate upstream track; do
    [[ -z "$name" ]] && continue
    age="$(age_days_from_iso "$cdate")"
    if git merge-base --is-ancestor "$sha" "$BASE_SHA" 2>/dev/null; then merged="yes"; else merged="no"; fi
    protected="no"
    if is_protected_branch "$name"; then protected="yes"; fi
    is_current="no"
    if [[ "$name" == "$CURRENT_BRANCH" ]]; then is_current="yes"; fi
    worktree="no"
    if is_worktree_branch "$name"; then worktree="yes"; fi
    ustate="$(upstream_state "$upstream" "$track")"
    action="$(recommend_action "$merged" "$protected" "$is_current" "$worktree" "$ustate" "$age" "$MAX_AGE_DAYS")"
    code="$(action_code "$action")"
    deletable="no"
    if [[ "$merged" == "yes" && "$protected" == "no" && "$is_current" == "no" && "$worktree" == "no" ]]; then deletable="yes"; fi
    BRANCH_NAMES+=("$name")
    BRANCH_AGE+=("$age")
    BRANCH_MERGED+=("$merged")
    BRANCH_UPSTREAM+=("$upstream")
    BRANCH_USTATE+=("$ustate")
    BRANCH_ACTION+=("$action")
    BRANCH_CODE+=("$code")
    BRANCH_WORKTREE+=("$worktree")
    BRANCH_DELETABLE+=("$deletable")
  done < <(git for-each-ref --format='%(refname:short)%09%(objectname)%09%(committerdate:iso-strict)%09%(upstream:short)%09%(upstream:track)' refs/heads)
}
