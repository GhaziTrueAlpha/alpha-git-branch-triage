#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BIN="$ROOT/bin/git-branch-triage"
triage() { bash "$BIN" "$@"; }
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
export GIT_CONFIG_NOSYSTEM=1
export GIT_AUTHOR_NAME=Tester GIT_AUTHOR_EMAIL=tester@example.com
export GIT_COMMITTER_NAME=Tester GIT_COMMITTER_EMAIL=tester@example.com
git init -q -b main "$WORK/repo"
cd "$WORK/repo"
echo base > file.txt
git add file.txt
git commit -qm "base"
git checkout -qb feature/merged-old
echo merged > merged.txt
git add merged.txt
git commit -qm "merged work"
git checkout -q main
git merge -q feature/merged-old
git checkout -qb feature/stale-wip
echo wip > wip.txt
git add wip.txt
GIT_AUTHOR_DATE="2021-01-01T00:00:00Z" GIT_COMMITTER_DATE="2021-01-01T00:00:00Z" git commit -qm "old wip"
git checkout -q main
git checkout -qb feature/fresh
echo fresh > fresh.txt
git add fresh.txt
git commit -qm "fresh work"
git checkout -q main
git branch release/1.0
git branch feature/merged-wt main
git worktree add -q "$WORK/wt-merged" feature/merged-wt
git init -q --bare "$WORK/origin.git"
git remote add origin "$WORK/origin.git"
git checkout -qb feature/gone-upstream
echo gone > gone.txt
git add gone.txt
git commit -qm "gone work"
git push -q -u origin feature/gone-upstream
git push -q origin --delete feature/gone-upstream
git checkout -q main

out="$(triage)"
printf '%s\n' "$out" | grep -qF 'base: main  current: main  max age: 30s'
printf '%s\n' "$out" | grep -qF 'delete (merged)'
printf '%s\n' "$out" | grep -qF 'review (stale)'
printf '%s\n' "$out" | grep -qF 'review (upstream gone)'
printf '%s\n' "$out" | grep -qF 'keep (worktree)'
printf '%s\n' "$out" | grep -qF 'keep (current)'
printf '%s\n' "$out" | grep -qF 'summary: 7 branches, 1 merged-deletable, 1 stale (>30d), 1 upstream-gone'

wide_out="$(triage --max-age 99999)"
printf '%s\n' "$wide_out" | grep -qF '0 stale (>99999d)'

protect_out="$(triage --protect 'feature/fresh*')"
printf '%s\n' "$protect_out" | grep -qF 'protected (unmerged)'

custom_base="$(triage --base feature/fresh)"
printf '%s\n' "$custom_base" | grep -qF 'base: feature/fresh  current: main'

porc="$(triage --porcelain)"
line_count="$(printf '%s\n' "$porc" | wc -l | tr -d ' ')"
[ "$line_count" -eq 7 ] || { echo "FAIL: expected 7 porcelain rows, got $line_count" >&2; exit 1; }
printf '%s\n' "$porc" | grep -qF 'feature/merged-old'
printf '%s\n' "$porc" | grep -qF 'delete'
if printf '%s\n' "$porc" | grep -qF 'BRANCH'; then
  echo "FAIL: porcelain printed table header" >&2
  exit 1
fi

set +e
triage --porcelain --prune-merged >/dev/null 2>&1
combo_rc=$?
triage --prune-merged </dev/null >/dev/null 2>&1
refuse_rc=$?
triage --max-age 123456 >/dev/null 2>&1
age_rc=$?
set -e
[ "$combo_rc" -eq 2 ] || { echo "FAIL: porcelain+prune exit $combo_rc" >&2; exit 1; }
[ "$refuse_rc" -eq 3 ] || { echo "FAIL: expected refusal exit 3, got $refuse_rc" >&2; exit 1; }
[ "$age_rc" -eq 2 ] || { echo "FAIL: huge max-age exit $age_rc" >&2; exit 1; }
git rev-parse --verify --quiet refs/heads/feature/merged-old >/dev/null || { echo "FAIL: branch deleted despite refusal" >&2; exit 1; }

prune_out="$(triage --prune-merged --yes)"
printf '%s\n' "$prune_out" | grep -qF 'deleted: feature/merged-old'
printf '%s\n' "$prune_out" | grep -qF 'pruned 1 of 1 branch(es)'
if git rev-parse --verify --quiet refs/heads/feature/merged-old >/dev/null; then
  echo "FAIL: merged branch still exists after prune" >&2
  exit 1
fi
git rev-parse --verify --quiet refs/heads/release/1.0 >/dev/null || { echo "FAIL: protected release branch removed" >&2; exit 1; }
git rev-parse --verify --quiet refs/heads/feature/merged-wt >/dev/null || { echo "FAIL: worktree branch removed" >&2; exit 1; }
git rev-parse --verify --quiet refs/heads/feature/stale-wip >/dev/null || { echo "FAIL: unmerged branch removed" >&2; exit 1; }

again_out="$(triage --prune-merged --yes)"
printf '%s\n' "$again_out" | grep -qF 'nothing to prune'

git init -q -b master "$WORK/master-repo"
(cd "$WORK/master-repo" && echo x > a.txt && git add a.txt && git commit -qm "init")
master_out="$(cd "$WORK/master-repo" && triage)"
printf '%s\n' "$master_out" | grep -qF 'base: master  current: master'
printf '%s\n' "$master_out" | grep -qF 'summary: 1 branches, 0 merged-deletable'

help_out="$(triage --help)"
printf '%s\n' "$help_out" | grep -qF 'usage: git-branch-triage'
ver_out="$(triage --version)"
printf '%s\n' "$ver_out" | grep -qF 'git-branch-triage 1.0.0'

set +e
triage --bogus >/dev/null 2>&1
bad_rc=$?
triage --base no-such-ref >/dev/null 2>&1
base_rc=$?
(cd "$WORK" && triage >/dev/null 2>&1)
norepo_rc=$?
set -e
[ "$bad_rc" -eq 2 ] || { echo "FAIL: bad option exit $bad_rc" >&2; exit 1; }
[ "$base_rc" -eq 2 ] || { echo "FAIL: bad base exit $base_rc" >&2; exit 1; }
[ "$norepo_rc" -eq 2 ] || { echo "FAIL: no repo exit $norepo_rc" >&2; exit 1; }
echo "all git-branch-triage tests passed"
