#!/usr/bin/env bash
# Run: bash .claude/hooks/check-staged-secrets.test.sh
# Uses throwaway repos and fake values only.

hook="$(cd "$(dirname "$0")" && pwd)/check-staged-secrets.sh"
tmp=$(mktemp -d) || exit 1
trap 'rm -rf "$tmp"' EXIT
fails=0
# Built in two parts so this file doesn't trip the hook itself.
fake="AKIA""ABCDEFGHIJKLMNOP"

new_repo() {
  repo=$(mktemp -d "$tmp/repo.XXXX")
  git -C "$repo" init -q
  git -C "$repo" config user.email test@example.com
  git -C "$repo" config user.name test
  echo ok > "$repo/app.txt"
  git -C "$repo" add app.txt
  git -C "$repo" commit -qm init
}

# expect <exit code> <command> <label>
expect() {
  jq -n --arg c "$2" '{tool_input:{command:$c}}' | bash "$hook" >/dev/null 2>&1
  got=$?
  if [ "$got" = "$1" ]; then echo "ok   $3"; else echo "FAIL $3 (want $1, got $got)"; fails=$((fails+1)); fi
}

new_repo; echo X=1 > "$repo/.env"; git -C "$repo" add .env
expect 2 "cd $repo && git commit -m x" "staged .env is blocked"
expect 2 "git -C $repo commit -m x" "git -C is checked"

new_repo; echo X=1 > "$repo/.env"
expect 2 "cd $repo && git add .env && git commit -m x" "add and commit in one command"
expect 2 "cd $repo && git add -A && git commit -m x" "add -A and commit"
expect 2 "git -C $repo add . && git -C $repo commit -m x" "git -C add and commit"
expect 0 "cd $repo && git commit -m x" "unstaged .env doesn't block a plain commit"
expect 0 "cd $repo && git status" "non-commit command is ignored"

new_repo; echo "k = $fake" > "$repo/new.txt"
expect 2 "cd $repo && git add new.txt && git commit -m x" "secret in a new file"

new_repo; echo "k = $fake" >> "$repo/app.txt"
expect 2 "cd $repo && git commit -am x" "commit -am with secret in tracked file"
expect 2 "cd $repo && git commit --all -m x" "commit --all"
expect 0 "cd $repo && git commit --amend --no-edit" "--amend is not --all"

new_repo; echo .env > "$repo/.gitignore"; echo X=1 > "$repo/.env"
expect 0 "cd $repo && git add -A && git commit -m x" "ignored .env doesn't block"
expect 2 "cd $repo && git add -f .env && git commit -m x" "force-added ignored .env"

new_repo; mkdir "$repo/sub"; echo "k = $fake" > "$repo/sub/n.txt"
expect 2 "cd $repo/sub && git add n.txt && git commit -m x" "run from a subfolder"

new_repo; echo fine > "$repo/new.txt"
expect 0 "cd $repo && git add new.txt && git commit -m x" "clean add and commit passes"

echo "$fails failed"
[ "$fails" = 0 ]
