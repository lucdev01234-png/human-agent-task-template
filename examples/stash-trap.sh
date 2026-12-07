#!/usr/bin/env bash
# Shows that linked Git worktrees share one stash.
# Runs in a new temporary folder and does not touch your repositories.
set -e
dir=$(mktemp -d)
cd "$dir"

git init -q app
cd app
git config user.name demo
git config user.email demo@example.com
echo "hello" > app.txt
git add app.txt
git commit -qm "init"

git worktree add -q ../agent-a -b agent/a
git worktree add -q ../agent-b -b agent/b

echo "change from agent A" >> ../agent-a/app.txt
git -C ../agent-a stash push -qm "agent A WIP"

echo "--- stash list seen by agent B ---"
git -C ../agent-b stash list

git -C ../agent-b stash pop -q
echo "--- agent B's changes after stash pop ---"
git -C ../agent-b diff

echo "Demo folder: $dir"
