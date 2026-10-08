# Stale Branch Triage

> Local git clones accumulate dozens of branches: some are already merged, some have a deleted upstream, and some are months stale, yet deleting the wrong one is painful to undo. This Bash 5 tool inspects every local branch, reports age, merge status into a smartly detected base branch, upstream state, and a recommended action, then optionally deletes only merged branches that are neither protected nor checked out in any worktree. A porcelain mode keeps output script-friendly.

**Stack:** Bash / Shell

**Status:** v0.20.0 development checkpoint (2026-10-08)

## Recent checkpoints
- v0.15.0 (2024-11-17): Add repeatable --protect glob patterns layered over built-in protected names
- v0.16.0 (2024-11-20): document Detect branches checked out in linked worktrees and protect them from pruning implementation...
- v0.17.0 (2026-09-18): Detect branches checked out in linked worktrees and protect them from pruning
- v0.18.0 (2026-09-30): tighten Extend tests for worktree protection, porcelain rows, and custom --protect globs implementation...
- v0.19.0 (2026-10-06): Extend tests for worktree protection, porcelain rows, and custom --protect globs
- v0.20.0 (2026-10-08): tighten Move base detection into library with origin/HEAD and develop fallbacks implementation notes in DEVLOG

## Next milestone
- v0.21.0: Move base detection into library with origin/HEAD and develop fallbacks
