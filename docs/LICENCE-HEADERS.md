# Licence headers

## The header

Two lines, at the top of every source file we wrote:

```
SPDX-FileCopyrightText: 2026 AInvirion - Xpertians
SPDX-License-Identifier: Apache-2.0
```

Commented for the language. `template/headers/` holds one example per comment
style — copy from there rather than retyping, because the tag names are
case-sensitive and a typo makes the header invisible to tooling while still
looking right to a reader.

| comment style | languages | file to copy |
|---|---|---|
| `#` | Python, shell, YAML, TOML, Dockerfile, Makefile | `header.py` |
| `//` | TypeScript, JavaScript, Go, Rust, Java, Kotlin, Swift, C/C++ | `header.ts` |
| `/* */` | CSS | `header.ts` (see its note) |
| `--` | SQL, Lua | `header.sql` |
| `<!-- -->` | HTML, XML, SVG, Vue | `header.html` |

**Markdown is deliberately not in that list.** Prose is covered by the
repository's `LICENSE`, and a comment block above every heading in every README
is noise that people delete. `scripts/apply-headers.sh` excludes `.md` to
match.

## Why SPDX tags and not a prose header

The Apache-2.0 appendix suggests a nine-line boilerplate per file. We use the
two-line SPDX form instead, for three reasons:

1. **It is machine-readable.** `SPDX-License-Identifier` is a published
   standard that every scanner understands. A prose paragraph has to be
   matched by text similarity, which is where false negatives come from.
2. **We ship licence-scanning tools.** A project whose own files are not
   cleanly scannable is not a good advertisement for them.
3. **It survives editing.** Nine lines of boilerplate get truncated, reflowed
   or half-deleted. Two tags do not.

The full licence text lives once, in `LICENSE`. The header points at it; it
does not restate it.

## `LICENSE` and `NOTICE`, and why both

- **`LICENSE`** is the Apache-2.0 text, **byte-identical to the stock file**.
  Do not edit it to insert a copyright line — see below.
- **`NOTICE`** carries the copyright statement. Apache-2.0 section 4(d)
  requires anyone redistributing the work to reproduce it, which makes it the
  right place for the attribution.

**The `LICENSE` appendix is also filled in**, as a deliberate second copy, so a
reader who opens only `LICENSE` still sees who owns the work:

```
   Copyright 2026 AInvirion - Xpertians
```

That is the one edit allowed in `LICENSE`, and it is the line the stock file
leaves as `Copyright [yyyy] [name of copyright owner]`. Nothing else in that
file changes. Two consequences worth knowing:

- The 13 `LICENSE` files are no longer byte-identical to upstream Apache-2.0,
  so a scanner matching by exact hash will not match them. Every scanner worth
  using matches by text similarity and still reports Apache-2.0 — but if ours
  ever reports `NOASSERTION` on our own repositories, this is the first thing
  to check.
- `NOTICE` remains the authoritative copyright statement. If the two ever
  disagree, `NOTICE` is the one to fix first, because it is the one
  redistributors must carry.

## Third-party code

Never add our header to a file we did not write. A vendored file keeps its own
header, and the component is recorded in that repository's
`THIRD_PARTY_NOTICES.md` with its licence and where its source came from.

If a file is substantially ours but derived from something else, keep both
copyright lines — SPDX allows repeating `SPDX-FileCopyrightText`:

```
# SPDX-FileCopyrightText: 2021 Original Author
# SPDX-FileCopyrightText: 2026 AInvirion - Xpertians
# SPDX-License-Identifier: Apache-2.0
```

## What does not get a header

Generated files, lock files, fixtures and data: `uv.lock`, `pnpm-lock.yaml`,
`*.json` (JSON has no comment syntax), snapshots, `.svg` assets exported by a
tool, and anything a generator rewrites. A header in a generated file is
deleted on the next regeneration, which teaches people that headers are
optional.

## The year

`2026` is the year of first publication, and it does not get bumped annually.
Rolling the year on every file every January produces a large meaningless diff
and tells a reader nothing — git already knows when each line changed. Add a
year only if a file is substantially rewritten in a later year, as a range:
`2026-2028`.

## Applying it

`scripts/apply-headers.sh` in this repository adds the header to files that
lack it, skipping the exclusions above. It is idempotent: a file that already
carries the tag is left alone, so it is safe to re-run and safe in CI as a
check with `--check`.

It never writes outside the repository it is given. A tracked symlink is skipped
rather than written through, and so is a path whose directory resolves outside
the repository. Each one is named in the output and counted in the summary line
in both modes, so a repository that starts tracking a symlink shows up rather
than being quietly excluded. A symlink does not make `--check` fail; a missing
header still does. `scripts/test-apply-headers.sh` tests this; run it by hand
after changing the script.
