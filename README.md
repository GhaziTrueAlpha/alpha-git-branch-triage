# Stale Branch Triage

> Local git clones accumulate dozens of branches: some are already merged, some have a deleted upstream, and some are months stale, yet deleting the wrong one is painful to undo. This Bash 5 tool inspects every local branch, reports age, merge status into a smartly detected base branch, upstream state, and a recommended action, then optionally deletes only merged branches that are neither protected nor checked out in any worktree. A porcelain mode keeps output script-friendly.

**Stack:** Bash / Shell

**Status:** v0.14.0 development checkpoint (2024-04-29)

## Recent checkpoints
- v0.9.0 (2022-09-24): Add guarded --prune-merged flow with confirmation and non-interactive refusal
- v0.10.0 (2022-10-05): tighten Add regression suite building temporary git repos to verify triage and pruning implementation...
- v0.11.0 (2023-10-18): Add regression suite building temporary git repos to verify triage and pruning
- v0.12.0 (2023-10-28): refine Add --porcelain tab-separated output mode for scripts and dashboards implementation notes in DEVLOG
- v0.13.0 (2024-04-21): Add --porcelain tab-separated output mode for scripts and dashboards
- v0.14.0 (2024-04-29): summarize Add repeatable --protect glob patterns layered over built-in protected names implementation...

## Next milestone
- v0.15.0: Add repeatable --protect glob patterns layered over built-in protected names
