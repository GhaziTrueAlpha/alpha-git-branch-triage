# Stale Branch Triage

Local git clones accumulate dozens of branches: some are already merged, some have a deleted upstream, and some are months stale, yet deleting the wrong one is painful to undo. This Bash 5 tool inspects every local branch, reports age, merge status into a smartly detected base branch, upstream state, and a recommended action, then optionally deletes only merged branches that are neither protected nor checked out in any worktree. A porcelain mode keeps output script-friendly.

**Stack:** Bash / Shell  
**Edition:** Public  
**Maintainer:** Alpha Insiders

## Features
- Base detection across main, master, origin/HEAD, origin/main, origin/master, and develop with --base override
- Per-branch classification for current, extra worktree, protected globs, merged, stale, and gone upstream
- Safe --prune-merged flow with interactive confirmation, non-interactive refusal unless --yes is passed, and deletion-time re-checks
- Porcelain tab-separated mode, --protect glob patterns, and a self-contained test suite that builds real temporary repositories and worktrees

## Quick start
```bash
Run bin/git-branch-triage inside any git repository. Add --max-age 60 to change staleness, --protect "release/*" to protect more patterns, --porcelain for scripts, or --prune-merged --yes to delete merged branches. Exit codes: 0 ok, 2 usage or repository error, 3 prune refused or failed.
```

## Project layout
- `CHANGELOG.md`
- `LICENSE`
- `README.md`
- `VERSION`
- `bin/git-branch-triage`
- `docs/DEVLOG.md`
- `lib/collect.sh`
- `lib/prune.sh`
- `lib/report.sh`
- `lib/triage-lib.sh`
- `test/run-tests.sh`

## Versioning
This repository follows a versioned commit timeline: each commit in the history records a concrete milestone, starting from 0.1.0 up to v1.0.0. See `CHANGELOG.md` for the full release timeline.

## License
MIT © 2026 Alpha Insiders
