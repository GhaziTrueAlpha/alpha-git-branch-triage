#!/usr/bin/env bash
# prune.sh - confirm and delete merged, unprotected branches with deletion-time re-checks

prune_merged() {
  local i answer rc=0 pruned=0 skipped=0 branch
  local targets=()
  for ((i = 0; i < ${#BRANCH_NAMES[@]}; i++)); do
    if [[ "${BRANCH_DELETABLE[$i]}" == "yes" ]]; then targets+=("${BRANCH_NAMES[$i]}"); fi
  done
  if [[ "${#targets[@]}" -eq 0 ]]; then
    echo "nothing to prune"
    return 0
  fi
  if [[ "$ASSUME_YES" -ne 1 ]]; then
    if [[ -t 0 ]]; then
      printf 'Delete %d merged branch(es)? [y/N] ' "${#targets[@]}"
      read -r answer || answer=""
      if [[ ! "$answer" =~ ^[Yy]$ ]]; then
        echo "aborted"
        return 0
      fi
    else
      echo "error: refusing to delete without --yes in non-interactive mode" >&2
      return 3
    fi
  fi
  printf 'pruning %d branch(es):\n' "${#targets[@]}"
  for ((i = 0; i < ${#targets[@]}; i++)); do
    branch="${targets[$i]}"
    if [[ "$branch" == "$CURRENT_BRANCH" ]] || is_worktree_branch "$branch" || is_protected_branch "$branch"; then
      echo "skipped: $branch (safety re-check)" >&2
      skipped=$((skipped + 1))
      continue
    fi
    if git branch -d "$branch"; then
      echo "deleted: $branch"
      pruned=$((pruned + 1))
    else
      echo "error: failed to delete $branch" >&2
      rc=3
    fi
  done
  printf 'pruned %d of %d branch(es)\n' "$pruned" "${#targets[@]}"
  if [[ "$skipped" -gt 0 && "$rc" -eq 0 ]]; then rc=3; fi
  return "$rc"
}
