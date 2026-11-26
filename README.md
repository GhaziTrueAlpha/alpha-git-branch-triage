# Stale Branch Triage

> Local git clones accumulate dozens of branches: some are already merged, some have a deleted upstream, and some are months stale, yet deleting the wrong one is painful to undo. This Bash 5 tool inspects every local branch, reports age, merge status into a smartly detected base branch, upstream state, and a recommended action, then optionally deletes only merged branches that are neither protected nor checked out in any worktree. A porcelain mode keeps output script-friendly.

**Stack:** Bash / Shell

**Status:** v0.22.0 development checkpoint (2026-11-26)

## Recent checkpoints
- v0.17.0 (2026-09-18): Detect branches checked out in linked worktrees and protect them from pruning
- v0.18.0 (2026-09-30): tighten Extend tests for worktree protection, porcelain rows, and custom --protect globs implementation...
- v0.19.0 (2026-10-06): Extend tests for worktree protection, porcelain rows, and custom --protect globs
- v0.20.0 (2026-10-08): tighten Move base detection into library with origin/HEAD and develop fallbacks implementation notes in DEVLOG
- v0.21.0 (2026-11-21): Move base detection into library with origin/HEAD and develop fallbacks
- v0.22.0 (2026-11-26): expand Add deletion-time safety re-checks, git presence guard, and final prune tests implementation notes...

## Next milestone
- v1.0.0: Add deletion-time safety re-checks, git presence guard, and final prune tests
