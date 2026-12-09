# Changelog

All notable changes to POLIS are documented in this file, starting from the
move to the `a2aproject` organisation.

Per-crate changelogs live alongside each crate. This file collects the
workspace-wide view. The history from before the move, when this repository
was part of `agntcy/shadi`, is in [CHANGELOG-shadi.md](CHANGELOG-shadi.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [Unreleased]

### Changed

- 2026-12-09: remove the remaining `agntcy` mentions from the source file
  headers, `CODE_OF_CONDUCT.md`, `CONTRIBUTING.md`, `CONTRIBUTORS.md` and
  `SECURITY.md`.
- 2026-12-08: move the repository from the `agntcy` organisation to
  `a2aproject`. Repository links, badges, the Homebrew tap, the WinGet
  manifests, the docs site, scripts and workflows now point at
  `a2aproject/polis`. Crate and binary names are unchanged:
  `agntcy-polis-*` and `polisctl`
  ([#68](https://github.com/a2aproject/polis/pull/68)).
- 2026-12-08: point the files that [#68](https://github.com/a2aproject/polis/pull/68)
  did not cover at `a2aproject`: `CODEOWNERS` now names
  `a2a-project-maintainers`, and the crate repository URL, `CONTRIBUTING.md`,
  `SECURITY.md` and the link-check remap are updated
  ([#72](https://github.com/a2aproject/polis/pull/72)).
