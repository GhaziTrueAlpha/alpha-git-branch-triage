# Stale Branch Triage

> Local git clones accumulate dozens of branches: some are already merged, some have a deleted upstream, and some are months stale, yet deleting the wrong one is painful to undo. This Bash 5 tool inspects every local branch, reports age, merge status into a smartly detected base branch, upstream state, and a recommended action, then optionally deletes only merged branches that are neither protected nor checked out in any worktree. A porcelain mode keeps output script-friendly.

**Stack:** Bash / Shell

**Status:** v0.7.0 development checkpoint (2021-07-23)

## Recent checkpoints
- v0.2.0 (2019-11-10): polish Add CLI option parsing, repo check, base resolution, and header output implementation notes in DEVLOG
- v0.3.0 (2020-04-08): Add CLI option parsing, repo check, base resolution, and header output
- v0.4.0 (2020-04-11): record Collect branch metadata and print triage rows with recommended actions implementation notes in DEVLOG
- v0.5.0 (2021-07-11): Collect branch metadata and print triage rows with recommended actions
- v0.6.0 (2021-07-14): tighten Add summary counters for deletable, stale, and gone-upstream branches implementation notes in DEVLOG
- v0.7.0 (2021-07-23): summarize Add summary counters for deletable, stale, and gone-upstream branches implementation notes in DEVLOG

## Next milestone
- v0.8.0: Add summary counters for deletable, stale, and gone-upstream branches
