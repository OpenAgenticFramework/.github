<img src="brand/oaf-mark.svg" alt="" width="72" align="left" hspace="12">

# `.github`

Organisation defaults for **OpenAgenticFramework**: the community health files
every repository inherits, the templates a new repository starts from, the
licence header convention, and the brand mark.

<br clear="left">

## What is in here

| path | what it is |
|---|---|
| `CODE_OF_CONDUCT.md`, `CONTRIBUTING.md`, `SECURITY.md`, `SUPPORT.md` | served to every repository in the org that has no copy of its own |
| `.github/PULL_REQUEST_TEMPLATE.md`, `.github/ISSUE_TEMPLATE/` | the same, for issues and pull requests |
| `profile/README.md` | the organisation profile page, shown on github.com/OpenAgenticFramework |
| `template/` | files a new repository copies: `LICENSE`, `NOTICE`, `.clabot`, and `headers/` |
| `scripts/apply-headers.sh` | adds the SPDX licence header to source files; `--check` makes it a CI gate |
| `brand/` | the OAF mark in four builds, and `MARK.md` on which to use |
| `docs/REPO-SETUP.md` | **start here** when standing up or auditing a repository |
| `docs/LICENCE-HEADERS.md` | the header convention and why it is SPDX rather than prose |

## Licence and copyright

Everything in this organisation is **Apache-2.0** — one licence across the whole platform.

```
Copyright 2026 AInvirion - Xpertians
```

`LICENSE` holds the licence text, `NOTICE` holds the copyright statement that
redistributors must carry, and each source file carries two SPDX tags pointing
at both. `docs/LICENCE-HEADERS.md` explains the split.

Architecture decision records and dated plans are **historical records of what was
decided when**, and are not restated when a later decision supersedes them. Where
one names different terms, `LICENSE` and `NOTICE` are authoritative.

## Visibility

Organisation defaults are only served to repositories of the **same visibility**, and the profile
page renders only while this repository is public. Keep this repository's visibility matched to the
repositories it is meant to serve.
