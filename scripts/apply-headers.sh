#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 AInvirion - Xpertians
# SPDX-License-Identifier: Apache-2.0
#
# Add the SPDX licence header to every source file that lacks it.
#
#   ./apply-headers.sh <repo-dir>            write the headers
#   ./apply-headers.sh --check <repo-dir>    report what is missing, change nothing
#
# --check exits 1 when anything is missing, so it works as a CI gate.
#
# Idempotent: a file that already carries SPDX-License-Identifier is skipped,
# so re-running is safe. See docs/LICENCE-HEADERS.md for the convention and for
# why the exclusions below are what they are.
#
# Portable to bash 3.2, which is what macOS ships. `mapfile` is bash 4+ and is
# deliberately not used here: on 3.2 it fails with "command not found" and, in a
# pipeline, the script still exits 0 — a gate that reports nothing missing
# because it never looked.

set -euo pipefail

COPYRIGHT="SPDX-FileCopyrightText: 2026 AInvirion - Xpertians"
LICENCE="SPDX-License-Identifier: Apache-2.0"

CHECK=0
if [ "${1:-}" = "--check" ]; then CHECK=1; shift; fi
ROOT="${1:-.}"
[ -d "$ROOT" ] || { echo "not a directory: $ROOT" >&2; exit 2; }
git -C "$ROOT" rev-parse --git-dir >/dev/null 2>&1 || { echo "not a git repo: $ROOT" >&2; exit 2; }

LIST="$(mktemp)"
trap 'rm -f "$LIST"' EXIT

# Only files git tracks: never touch build output, .venv or node_modules.
# Generated and comment-less files are excluded per docs/LICENCE-HEADERS.md.
git -C "$ROOT" ls-files \
  | grep -vE '(^|/)(uv\.lock|pnpm-lock\.yaml|package-lock\.json|yarn\.lock|poetry\.lock|Cargo\.lock)$' \
  | grep -vE '\.(json|lock|png|jpg|jpeg|gif|webp|ico|woff2?|ttf|otf|pdf|snap|csv|tsv|bin)$' \
  | grep -vE '(^|/)(LICENSE|LICENCE|NOTICE|CODEOWNERS|\.gitignore|\.gitattributes|\.clabot)$' \
  | grep -vE '(^|/)(vendor|third_party|node_modules|__snapshots__)/' \
  | grep -E '\.(py|sh|bash|zsh|ya?ml|toml|cfg|ini|ts|tsx|js|jsx|mjs|cjs|css|go|rs|java|kt|swift|c|h|cpp|sql|lua|html|xml|vue)$|(^|/)(Dockerfile|Makefile)$' \
  > "$LIST" || true

total=$(grep -c . "$LIST" || true)
# A run that matched nothing is a broken run, not a clean repo: every one of
# these repositories has source files. Fail loudly rather than report success.
if [ "${total:-0}" -eq 0 ]; then
  echo "refusing to report: the file list came back empty for $ROOT" >&2
  exit 2
fi

missing=0; wrote=0; skipped=0

prefix_for() {
  case "$1" in
    *.py|*.sh|*.bash|*.zsh|*.yml|*.yaml|*.toml|*.cfg|*.ini|*Dockerfile|*Makefile) echo "hash" ;;
    *.ts|*.tsx|*.js|*.jsx|*.mjs|*.cjs|*.go|*.rs|*.java|*.kt|*.swift|*.c|*.h|*.cpp) echo "slash" ;;
    *.css) echo "block" ;;
    *.sql|*.lua) echo "dash" ;;
    *.html|*.xml|*.vue) echo "xml" ;;
    *) echo "" ;;
  esac
}

while IFS= read -r f; do
  [ -n "$f" ] || continue
  p="$ROOT/$f"
  [ -f "$p" ] || continue

  # Already carries the tag? leave it entirely alone.
  if grep -qF "SPDX-License-Identifier" "$p" 2>/dev/null; then
    skipped=$((skipped + 1)); continue
  fi

  style="$(prefix_for "$f")"
  if [ -z "$style" ]; then skipped=$((skipped + 1)); continue; fi

  missing=$((missing + 1))
  if [ "$CHECK" -eq 1 ]; then echo "missing header: $f"; continue; fi

  case "$style" in
    hash)  hdr="# $COPYRIGHT
# $LICENCE
" ;;
    slash) hdr="// $COPYRIGHT
// $LICENCE
" ;;
    block) hdr="/* $COPYRIGHT */
/* $LICENCE */
" ;;
    dash)  hdr="-- $COPYRIGHT
-- $LICENCE
" ;;
    xml)   hdr="<!--
$COPYRIGHT
$LICENCE
-->
" ;;
  esac

  first="$(head -1 "$p")"
  tmp="$(mktemp)"
  case "$first" in
    # A shebang must stay on line 1; the header goes under it.
    '#!'*)
      { printf '%s\n' "$first"; printf '%s' "$hdr"; tail -n +2 "$p"; } > "$tmp" ;;
    # A comment ahead of <!doctype html> triggers quirks mode.
    '<!doctype'*|'<!DOCTYPE'*)
      { printf '%s\n' "$first"; printf '%s' "$hdr"; tail -n +2 "$p"; } > "$tmp" ;;
    *)
      { printf '%s' "$hdr"; cat "$p"; } > "$tmp" ;;
  esac
  cat "$tmp" > "$p"
  rm -f "$tmp"
  wrote=$((wrote + 1))
done < "$LIST"

if [ "$CHECK" -eq 1 ]; then
  echo "checked $total tracked files: $missing missing, $skipped already tagged or not applicable"
  [ "$missing" -eq 0 ] || exit 1
else
  echo "checked $total tracked files: wrote $wrote, left $skipped alone"
fi
