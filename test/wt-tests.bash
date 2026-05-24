#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fixture="$(mktemp -d)"
trap 'rm -rf "$fixture"' EXIT

mkdir -p "$fixture/demo" "$fixture/demo-worktrees/issue-01" "$fixture/demo-worktrees/issue-02"
git -C "$fixture/demo" init --quiet
git -C "$fixture/demo-worktrees/issue-01" init --quiet
git -C "$fixture/demo-worktrees/issue-02" init --quiet

source "$repo_dir/wt.bash"

cd "$fixture/demo"
FZF_DEFAULT_OPTS='--filter=issue-01' wt >/tmp/wt-test-main-to-worktree.out
[[ "$PWD" == "$fixture/demo-worktrees/issue-01" ]]

FZF_DEFAULT_OPTS='--filter=main' wt >/tmp/wt-test-worktree-to-main.out
[[ "$PWD" == "$fixture/demo" ]]

cd "$fixture/demo-worktrees/issue-02"
FZF_DEFAULT_OPTS='--filter=issue-01' wt >/tmp/wt-test-worktree-to-worktree.out
[[ "$PWD" == "$fixture/demo-worktrees/issue-01" ]]

printf '%s\n' 'PASS: wt tests'
