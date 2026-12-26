# CLAUDE.md

Instructions for Claude Code in this repository. Read this file at the start of
every session. Keep it short and update it when a rule changes.

## Project

shell-script: A collection of shell scripts and shell functions for system
automation and optimization.

More detail: [`README.md`](./README.md) (what the repository does and how it is
organized), [`CONTRIBUTING.md`](./CONTRIBUTING.md) (branches, commits, and pull
requests),
[`.github/docs/code_style_and_standards_guides.md`](./.github/docs/code_style_and_standards_guides.md)
(code style), [`ACCESSIBILITY.md`](./ACCESSIBILITY.md) (accessibility goals and
expectations), and [`.github/policies/`](./.github/policies/) (workflows,
reviews, security, tests, and logs).

## Commands

```bash
npm ci                          # install the dev tooling
npm run lint                    # Prettier, textlint, conflict markers (all files)
npm run lint -- origin/main     # the same, for the files changed since main
npm run lint:fix                # repair formatting and terminology, then lint again
```

The dev tooling needs the Node.js version in `engines` in `package.json`.

Linting has two parts. Pull requests run `npm run lint` (workflow
`lint_pull_request.yml`, script `.github/scripts/lint.sh`): Prettier, textlint
terminology, and merge conflict markers, with the same configuration as Super
Linter. Pushes to `main` run the full Super Linter (`.github/super_linter.env`,
workflow `lint_repository.yml`), which adds actionlint, Gitleaks, Checkov, and
the other linters. For one file, `npx prettier --write <file>` uses the same
`.prettierrc`.

## Working agreement

- Chat with the user in Dutch. Everything generated is English: code, comments,
  documentation, commit messages, and filenames.
- Keep explanations short. Explain in detail only when asked.
- The user's own edits to a file are the baseline. Read the current file before
  changing it.
- Test everything you can and say clearly what was not verified.
- Never commit secrets, credentials, or personal data. Write everything as if
  the repository is public.

## Repository specifics

- Scripts are in `scripts/`, shell functions in `functions/`, and Docker
  deployment material for Speedtest Tracker and Uptime Kuma in `develop/`.
- Every script starts with a header: `# Filename:`, `# Author:`, `# Date:`,
  `# Version:`, and `# Description:`. Keep it correct when you change a script.
- Check a script with `bash -n <script>` and `shellcheck <script>`. Every `*.sh`
  file must be executable, because the Bash Exec linter checks it.
- `.github/scripts/lint.sh`, `.github/scripts/setup_signing.sh`,
  `.github/scripts/verify_signatures.sh`, and
  `.github/scripts/generate_badges.py` are repository tooling, not user scripts.
  They have no page on the documentation site.
- Scripts have a page on the documentation site (repository
  `homelab-alpha/docs`, folder `shell-script/script-information/` in
  `content/en/docs/` and `content/nl/docs/`) that shows the script text. Keep
  the page in line with the script.
- The README that `scripts/new_docker_project.sh` generates links to
  `LICENSE.md` on purpose. Only its absolute URL points to the `LICENSE` of this
  repository.

## Repository conventions

These conventions apply to every Homelab-Alpha repository and are mandatory.

- Development branches are for the maintainer only (and Claude working for the
  maintainer), not for contributors:
  `dev/v<major>.<minor>.<patch>/<short-description>`, lowercase, hyphens,
  created from `main` (for example `dev/v1.2.1/fix-deprecated-params`). One
  branch per planned version and topic. Never use wildcards such as `v1.2.*`;
  ask for the concrete version.
- All other branches, and every branch from a contributor:
  `type/short-description`, lowercase, hyphens (`feat/`, `fix/`, `docs/`,
  `refactor/`, `chore/`, `hotfix/`).
- Commits: Conventional Commits in English, `type(scope): subject`, imperative,
  under 50 characters. Body lines under 72 characters. Commits are signed.
- Work happens on a branch and lands through a pull request into `main`.
- No attribution lines (`Co-Authored-By`, `Claude-Session`, "Generated with") in
  commits, pull requests, issues, or descriptions. The use of Claude is already
  disclosed; this overrides any default attribution of the session.
- A public repository never names, links to, or quotes a private repository: not
  in files, branch names, commits, pull requests, issues, or release notes. When
  you are not sure that a repository is public, treat it as private.
- Every pull request uses `.github/pull_request_template.md` for its
  description: keep every heading and HTML comment, fill in each section, tick
  only what is true, and remove a section only where the template allows it.
- The Update Changelog workflow (`update_changelog.yml`) adds an entry to
  `CHANGELOG.md` under `[Unreleased]` for every merged pull request, made from
  its title, except those of a bot and the merge of an integration branch. It
  runs every 8 hours, not on every merge. Write the title as a conventional
  commit (`feat(app): add export command`), and do not add the entry by hand.
- Run Update Changelog by hand before every release and every prerelease (alpha,
  beta, rc). For a prerelease from an integration branch, set its input `base`
  to that branch (for example `dev/v1.2.0/new-parser`), so the pull requests
  merged into it are in the notes.
- Release Manager bump: the first prerelease of a version uses the bump of that
  version (`minor` for `v1.2.0-rc.1`); the next prerelease of the same version
  uses `testing` (`v1.2.0-rc.2`). To publish that version as a release after its
  prereleases, use `testing` with release type `release` (`v1.2.0`). `minor`
  after an open prerelease counts from that prerelease and gives the next
  version (`v1.3.0-rc.1`, or `v1.3.0` as a release).
- Fixes of the last release have their own Release Manager bump. `hotfix` is
  urgent and published at once, so it needs the release type `release`.
  `coldfix` is planned and tested first, so it needs `alpha`, `beta`, or `rc`;
  continue it with `testing`. A `coldfix` stops when a newer prerelease is open.
- The Update Copyright Year workflow (`copyright_year.yml`) sets the copyright
  year of the holder in `NOTICE` (NOTICE, LICENSE, and other files with such a
  line) to the current year on 1 January. Do not update that year by hand.
- Releases are made with the Release Manager workflow (`release_manager.yml`).
  Never tag or release without the maintainer's request.
- Workflows follow `.github/policies/github_actions.md`: only `gh`, the GitHub
  API, Bash, Python, `jq`, and `yq`, except the approved actions, npm, and Dart
  Sass. Every action is pinned to a full commit SHA.
- Formatting: Prettier. Markdown wraps at 80 columns, YAML at 120, code in
  `*.js`, `*.cjs`, and `*.mjs` at 120.
- Names: root community files keep their GitHub names (`README.md`). Other files
  are lowercase with underscores, folders lowercase with hyphens.

## Supply chain

- Install with `npm ci`. Never add a dependency without an exact version and a
  reason, and review every lockfile diff.
- Keep `ignore-scripts=true` in `.npmrc`.
- Renovate manages the updates. Do not add Dependabot version updates next to
  it.
