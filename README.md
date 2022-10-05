# Stale Branch Triage

> Local git clones accumulate dozens of branches: some are already merged, some have a deleted upstream, and some are months stale, yet deleting the wrong one is painful to undo. This Bash 5 tool inspects every local branch, reports age, merge status into a smartly detected base branch, upstream state, and a recommended action, then optionally deletes only merged branches that are neither protected nor checked out in any worktree. A porcelain mode keeps output script-friendly.

**Stack:** Bash / Shell

**Status:** v0.10.0 development checkpoint (2022-10-05)

## Recent checkpoints
- v0.5.0 (2021-07-11): Collect branch metadata and print triage rows with recommended actions
- v0.6.0 (2021-07-14): tighten Add summary counters for deletable, stale, and gone-upstream branches implementation notes in DEVLOG
- v0.7.0 (2021-07-23): summarize Add summary counters for deletable, stale, and gone-upstream branches implementation notes in DEVLOG
- v0.8.0 (2021-09-17): Add summary counters for deletable, stale, and gone-upstream branches
- v0.9.0 (2022-09-24): Add guarded --prune-merged flow with confirmation and non-interactive refusal
- v0.10.0 (2022-10-05): tighten Add regression suite building temporary git repos to verify triage and pruning implementation...

## Next milestone
- v0.11.0: Add regression suite building temporary git repos to verify triage and pruning
