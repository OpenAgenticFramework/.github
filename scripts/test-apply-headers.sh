#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 AInvirion - Xpertians
# SPDX-License-Identifier: Apache-2.0
#
# Tests for apply-headers.sh: it never writes outside the repository it is pointed at.
#
#   scripts/test-apply-headers.sh [path/to/apply-headers.sh]
#
# Builds throwaway repositories under a temporary directory, runs the script in both modes and
# checks what it wrote and what it reported. Exits 0 only if every check passed. Run by hand: this
# repository has no CI workflow (OpenAgenticFramework/.github#1).

set -euo pipefail

SCRIPT="${1:-$(dirname "$0")/apply-headers.sh}"
SCRIPT="$(cd "$(dirname "$SCRIPT")" && pwd)/$(basename "$SCRIPT")"
[ -f "$SCRIPT" ] || { echo "no such script: $SCRIPT" >&2; exit 2; }

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
pass=0; fail=0

ok()   { echo "PASS $1"; pass=$((pass + 1)); }
bad()  { echo "FAIL $1"; fail=$((fail + 1)); }
hash() { cksum < "$1"; }

# A fresh repository at $WORK/<name>/repo with one tagged file, and an outside directory beside it.
new_repo() {
  base="$WORK/$1"
  mkdir -p "$base/repo/tools" "$base/outside"
  git -C "$base/repo" init -q
  printf '# SPDX-License-Identifier: Apache-2.0\nprint("tagged")\n' > "$base/repo/tools/tagged.py"
  REPO="$base/repo"; OUTSIDE="$base/outside"
}

commit_all() {
  git -C "$REPO" add -A
  git -C "$REPO" -c user.name=t -c user.email=t@example.com commit -q -m fixture
}

# 1. A tracked symlink pointing outside the repository: the target is left byte-identical.
new_repo link
printf 'print("outside")\n' > "$OUTSIDE/shared.py"
before="$(hash "$OUTSIDE/shared.py")"
ln -s ../../outside/shared.py "$REPO/tools/shared.py"
commit_all
if git -C "$REPO" ls-files -s tools/shared.py | grep -q '^120000 '; then
  ok "fixture: tools/shared.py is tracked as a symlink"
else
  bad "fixture: tools/shared.py is not tracked as a symlink"
fi
out="$("$SCRIPT" "$REPO")"
[ "$(hash "$OUTSIDE/shared.py")" = "$before" ] \
  && ok "write mode leaves the symlink's outside target byte-identical" \
  || bad "write mode changed the file outside the repository: $(head -2 "$OUTSIDE/shared.py" | tr '\n' '|')"
[ -L "$REPO/tools/shared.py" ] && ok "the symlink is still a symlink" || bad "the symlink was replaced"
printf '%s\n' "$out" | grep -qx 'skipped symlink: tools/shared.py' \
  && ok "write mode names the skipped symlink" || bad "write mode did not name it: $out"
printf '%s\n' "$out" | grep -q ', skipped 1 symlinks and 0 outside the repository$' \
  && ok "write mode counts it" || bad "write mode summary: $(printf '%s\n' "$out" | tail -1)"

# 2. --check counts the symlink and still exits 1 for a genuinely missing header.
new_repo check
printf 'print("outside")\n' > "$OUTSIDE/shared.py"
ln -s ../../outside/shared.py "$REPO/tools/shared.py"
printf 'print("untagged")\n' > "$REPO/tools/plain.py"
commit_all
set +e; out="$("$SCRIPT" --check "$REPO")"; rc=$?; set -e
[ "$rc" -eq 1 ] && ok "--check exits 1 for a missing header" || bad "--check exited $rc"
printf '%s\n' "$out" | grep -qx 'missing header: tools/plain.py' \
  && ok "--check names the missing header" || bad "--check output: $out"
printf '%s\n' "$out" | grep -q '1 missing, .*, skipped 1 symlinks and 0 outside the repository$' \
  && ok "--check counts the symlink and the missing file" || bad "--check summary: $(printf '%s\n' "$out" | tail -1)"
rm "$REPO/tools/plain.py"; commit_all
set +e; out="$("$SCRIPT" --check "$REPO")"; rc=$?; set -e
[ "$rc" -eq 0 ] && ok "--check passes when only a symlink is skipped" || bad "--check exited $rc: $out"

# 3. A tracked directory swapped for a link in the working tree: nothing outside is written.
new_repo dir
mkdir -p "$REPO/pkg" "$OUTSIDE/pkg"
printf 'print("in repo")\n' > "$REPO/pkg/mod.py"
commit_all
printf 'print("outside")\n' > "$OUTSIDE/pkg/mod.py"
before="$(hash "$OUTSIDE/pkg/mod.py")"
rm -rf "$REPO/pkg"; ln -s ../outside/pkg "$REPO/pkg"
out="$("$SCRIPT" "$REPO")"
[ "$(hash "$OUTSIDE/pkg/mod.py")" = "$before" ] \
  && ok "a directory swapped for a link: the outside file is untouched" \
  || bad "a directory swapped for a link: the outside file was rewritten"
printf '%s\n' "$out" | grep -qx 'skipped, resolves outside the repository: pkg/mod.py' \
  && ok "it is named" || bad "not named: $out"

printf '%s\n' "$out" | grep -q 'wrote 0, .*, skipped 0 symlinks and 1 outside the repository$' \
  && ok "it is counted as outside" || bad "summary: $(printf '%s\n' "$out" | tail -1)"
set +e; out="$("$SCRIPT" --check "$REPO")"; rc=$?; set -e
[ "$rc" -eq 0 ] && [ "$(hash "$OUTSIDE/pkg/mod.py")" = "$before" ] \
  && printf '%s\n' "$out" | grep -qx 'skipped, resolves outside the repository: pkg/mod.py' \
  && ok "--check names it, writes nothing and does not fail on it" || bad "--check: rc=$rc $out"

# 4. An exported CDPATH and a relative path: --check still sees the missing header.
new_repo cdpath
printf 'print("untagged")\n' > "$REPO/tools/plain.py"
commit_all
set +e; out="$(cd "$WORK/cdpath" && CDPATH="$WORK/cdpath" "$SCRIPT" --check repo)"; rc=$?; set -e
[ "$rc" -eq 1 ] && printf '%s\n' "$out" | grep -qx 'missing header: tools/plain.py' \
  && ok "an exported CDPATH does not hide a missing header" || bad "with CDPATH: rc=$rc $out"

# 5. A tracked file whose directory is gone from the working tree is not called outside.
new_repo gone
mkdir -p "$REPO/pkg"; printf 'print("x")\n' > "$REPO/pkg/mod.py"
commit_all
rm -rf "$REPO/pkg"
out="$("$SCRIPT" "$REPO")"
printf '%s\n' "$out" | grep -q 'skipped 0 symlinks and 0 outside the repository$' \
  && ok "a missing directory is not reported as outside" || bad "missing dir: $out"

# 6. A repository directory whose name starts with a dash still works in both modes.
new_repo dash
mv "$REPO" "$WORK/dash/-repo"
printf 'print("untagged")\n' > "$WORK/dash/-repo/tools/plain.py"
git -C "$WORK/dash/-repo" add tools/plain.py tools/tagged.py
set +e; out="$(cd "$WORK/dash" && "$SCRIPT" --check -repo)"; rc=$?; set -e
[ "$rc" -eq 1 ] && printf '%s\n' "$out" | grep -q '1 missing, 1 already tagged' \
  && ok "--check on a root named -repo" || bad "--check on -repo: rc=$rc $out"
set +e; out="$(cd "$WORK/dash" && "$SCRIPT" -repo)"; rc=$?; set -e
[ "$rc" -eq 0 ] && grep -q 'SPDX-License-Identifier' "$WORK/dash/-repo/tools/plain.py" \
  && ok "write mode on a root named -repo" || bad "write on -repo: rc=$rc $out"

# 7. The repository root is `/` (a git directory elsewhere, its work tree at /): files are inside.
# A plain directory, not a repository of its own: git will not add a path inside a nested one.
mkdir -p "$WORK/slash/tree/tools"
printf 'print("untagged")\n' > "$WORK/slash/tree/tools/plain.py"
rel="${WORK#/}/slash/tree/tools/plain.py"
export GIT_DIR="$WORK/slash/root.git" GIT_WORK_TREE=/
git init -q "$GIT_DIR" && git add -- "/$rel"
# Both spellings: `/.` resolves to `/` too, and every path then begins with one slash, not two.
for root in / /.; do
  set +e; out="$("$SCRIPT" --check "$root")"; rc=$?; set -e
  [ "$rc" -eq 1 ] && printf '%s\n' "$out" | grep -qx "missing header: $rel" \
    && printf '%s\n' "$out" | grep -q 'skipped 0 symlinks and 0 outside the repository$' \
    && ok "a repository rooted at $root sees its files as inside" || bad "root $root: rc=$rc $out"
done
unset GIT_DIR GIT_WORK_TREE

# 8. Control: an ordinary file without a header still gets one, under its shebang.
new_repo plain
printf '#!/usr/bin/env python3\nprint("untagged")\n' > "$REPO/tools/plain.py"
commit_all
"$SCRIPT" "$REPO" > /dev/null
[ "$(sed -n 1p "$REPO/tools/plain.py")" = '#!/usr/bin/env python3' ] \
  && [ "$(sed -n 3p "$REPO/tools/plain.py")" = '# SPDX-License-Identifier: Apache-2.0' ] \
  && ok "control: a regular file gets the header under its shebang" \
  || bad "control: $(head -3 "$REPO/tools/plain.py" | tr '\n' '|')"

echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
