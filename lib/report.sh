#!/usr/bin/env bash
# report.sh - human and porcelain renderers for collected branch data

print_report() {
  local i upstream_display
  printf 'repo: %s\n' "$(git rev-parse --show-toplevel)"
  printf 'base: %s  current: %s  max age: %sd\n\n' "$BASE_NAME" "$CURRENT_BRANCH" "$MAX_AGE_DAYS"
  printf '%-32s %6s  %-6s %-12s %s\n' "BRANCH" "AGE" "MERGED" "UPSTREAM" "ACTION"
  for ((i = 0; i < ${#BRANCH_NAMES[@]}; i++)); do
    upstream_display="${BRANCH_UPSTREAM[$i]}"
    if [[ -z "$upstream_display" ]]; then upstream_display="-"; fi
    if [[ "${BRANCH_USTATE[$i]}" == "gone" ]]; then upstream_display="(gone)"; fi
    printf '%-32s %5sd  %-6s %-12s %s\n' "${BRANCH_NAMES[$i]}" "${BRANCH_AGE[$i]}" "${BRANCH_MERGED[$i]}" "$upstream_display" "${BRANCH_ACTION[$i]}"
  done
}
