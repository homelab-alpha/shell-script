<!-- markdownlint-disable MD041 -->

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/branding/logo_dark.svg" />
    <img src=".github/branding/logo_light.svg" alt="shell-script" height="100" />
  </picture>
</p>

[![Super Linter](https://github.com/homelab-alpha/shell-script/raw/badges/super_linter.svg)](https://github.com/homelab-alpha/shell-script/actions/workflows/lint_repository.yml)
[![CodeQL](https://github.com/homelab-alpha/shell-script/raw/badges/codeql.svg)](https://github.com/homelab-alpha/shell-script/actions/workflows/codeql.yml)
[![Last commit](https://github.com/homelab-alpha/shell-script/raw/badges/last_commit.svg)](https://github.com/homelab-alpha/shell-script/commits/main/)
[![Repo size](https://github.com/homelab-alpha/shell-script/raw/badges/repo_size.svg)](https://github.com/homelab-alpha/shell-script/tree/main)
[![Changelog: Keep a Changelog 1.1.0](https://github.com/homelab-alpha/shell-script/raw/badges/changelog.svg)](https://github.com/homelab-alpha/shell-script/blob/main/CHANGELOG.md)
[![Contributor Covenant: 3.0](https://github.com/homelab-alpha/shell-script/raw/badges/contributor_covenant.svg)](https://github.com/homelab-alpha/shell-script/blob/main/CODE_OF_CONDUCT.md)
[![Conventional Commits: 1.0.0](https://github.com/homelab-alpha/shell-script/raw/badges/conventional_commits.svg)](https://conventionalcommits.org)
[![Semantic Versioning: 2.0.0](https://github.com/homelab-alpha/shell-script/raw/badges/semver.svg)](https://semver.org/spec/v2.0.0.html)
[![License](https://github.com/homelab-alpha/shell-script/raw/badges/license.svg)](https://github.com/homelab-alpha/shell-script/blob/main/LICENSE)

# Shell Script

A collection of shell scripts and shell functions for system automation and
optimization.

<details>
  <summary>Table of Contents (click to expand)</summary>
  <p>

1. [Shell Script](#shell-script)
   1. [Description](#description)
   2. [Features](#features)
      1. [Scripts](#scripts)
      2. [Functions](#functions)
   3. [Project Status](#project-status)
   4. [Getting Started](#getting-started)
      1. [Requirements](#requirements)
      2. [Installation](#installation)
   5. [Development](#development)
   6. [Project Structure](#project-structure)
   7. [CI/CD and Automation](#cicd-and-automation)
      1. [Workflows](#workflows)
      2. [Linting](#linting)
      3. [Dependency Management](#dependency-management)
   8. [Policies and Standards](#policies-and-standards)
   9. [Working with Claude](#working-with-claude)
   10. [Known Issues](#known-issues)
       1. [Currently Being Addressed](#currently-being-addressed)
   11. [Contributing](#contributing)
   12. [Support](#support)
   13. [Accessibility](#accessibility)
   14. [Security](#security)
   15. [Roadmap](#roadmap)
   16. [License](#license)

  </p>
</details>

## Description

**shell-script** is a collection of Bash scripts for a Linux homelab. The
scripts install development tools, scaffold Docker projects, generate keys,
check the health of a system, and automate Git maintenance. The repository also
holds a set of small shell functions for everyday use in the terminal, and
development material for Uptime Kuma and Speedtest Tracker.

Each script starts with a header that describes its purpose, version, and usage.
More documentation is on the
[Homelab-Alpha documentation site](https://homelab-alpha.nl/shell-script/).

## Features

- **Scripts** — 21 Bash scripts in `scripts/`, from tool installers to Docker
  project generators.
- **Shell functions** — 10 functions in `functions/` that you can source in your
  shell.
- **Development material** — Custom Speedtest Tracker widgets and an Uptime Kuma
  Slack notification provider in `develop/`.

### Scripts

| Script                                | Purpose                                                                                                                |
| :------------------------------------ | :--------------------------------------------------------------------------------------------------------------------- |
| `audio_converter.sh`                  | Converts m4a, mp3, and wma files to MP3 (128k, 44.1 kHz, stereo).                                                      |
| `check_pi_throttling.sh`              | Checks the throttling status of a Raspberry Pi with `vcgencmd`.                                                        |
| `check_system_info.sh`                | Shows uptime, hardware information, temperature, and `systemctl` status.                                               |
| `clearcache.sh`                       | Writes the file system buffers to disk (`sync`) and drops the clean page cache.                                        |
| `cronjob_template.sh`                 | Cronjob template that pings a monitoring server for a health check.                                                    |
| `github_pr_inspector.sh`              | Interactive menu that builds `.patch` and `.diff` links for GitHub pull requests.                                      |
| `gnome_keybindings_backup_restore.sh` | Backs up and restores GNOME keybindings.                                                                               |
| `gpg_keygen_script.sh`                | Generates a GPG key pair.                                                                                              |
| `install_latest_dart_sass.sh`         | Installs the latest Dart Sass to `/usr/local/dart-sass` after a SHA-256 check.                                         |
| `install_latest_go.sh`                | Installs the latest Go to `/usr/local/go` after a SHA-256 check.                                                       |
| `install_latest_hugo.sh`              | Installs the latest Hugo release after a SHA-256 check.                                                                |
| `install_latest_jetbrains_mono.sh`    | Installs the latest JetBrains Mono font system-wide after a SHA-256 check.                                             |
| `install_latest_protoc.sh`            | Installs the latest protoc (Protocol Buffers) to `/usr/local/protoc` after a SHA-256 check.                            |
| `maintain_git_repo.sh`                | Replaces the history of `main` with one new commit and force-pushes it, after you confirm.                             |
| `new_docker_compose_file.sh`          | Creates a Docker Compose environment (directories, compose files, and database and app configuration) from user input. |
| `new_docker_project.sh`               | Creates a Docker container directory structure and configuration files from user input.                                |
| `ssh_keygen_script.sh`                | Generates and converts SSH key pairs.                                                                                  |
| `super_linter.sh`                     | Runs GitHub Super Linter locally in a Docker container.                                                                |
| `sync_containers.sh`                  | Synchronizes Docker container images from a predefined list, with a log file.                                          |
| `uptime_kuma_pr_test_v2.sh`           | Tests Uptime Kuma 2.x pull requests in a Docker container.                                                             |
| `user_accounts_info.sh`               | Lists system and normal user accounts.                                                                                 |

### Functions

| File                     | Function                       | Purpose                                                                                 |
| :----------------------- | :----------------------------- | :-------------------------------------------------------------------------------------- |
| `cpg.sh`                 | `cpg`                          | Copies a file, or copies a directory and enters the copy.                               |
| `dns_check.sh`           | `dns-checker`                  | Checks network connectivity and DNS server availability.                                |
| `encrypt_and_decrypt.sh` | `file-encrypt`, `file-decrypt` | Encrypts and decrypts a file with AES-256 through OpenSSL. Archive a directory first.   |
| `ex.sh`                  | `ex`                           | Extracts archives (tar, zip, gzip, bzip2, rar, and more) by detecting the format.       |
| `health_check.sh`        | `health-check`                 | Checks the availability of a URL over HTTP and HTTPS.                                   |
| `mkdirg.sh`              | `mkdirg`                       | Creates a directory and enters it.                                                      |
| `mvg.sh`                 | `mvg`                          | Moves a file and enters the destination, or moves a directory and enters it.            |
| `targzip.sh`             | `targzip`                      | Creates a gzip-compressed tar archive.                                                  |
| `tarzip.sh`              | `tarzip`                       | Creates a zip archive (`.tar.zip`) of a directory, encrypted with AES-256. Needs 7-Zip. |
| `up.sh`                  | `up`                           | Moves up a number of directory levels.                                                  |

## Project Status

> [!NOTE]
>
> **Status:** Maintained
>
> The repository is maintained and updated through pull requests and automated
> dependency updates. Planned work is listed in [ROADMAP.md](./ROADMAP.md).

## Getting Started

### Requirements

A Linux system with Bash. Some scripts need extra tools, for example Docker,
Git, or OpenSSL. Check the header of a script before you run it.

### Installation

```bash
git clone https://github.com/homelab-alpha/shell-script.git
cd shell-script
chmod +x scripts/<script>.sh
./scripts/<script>.sh
```

To use a function, source its file in your shell, for example
`source functions/up.sh`.

## Development

Set up the dev tooling on any computer. It needs Node.js 26 (see `engines` in
`package.json`); on Linux, the official binaries also need libatomic, which some
distributions install separately:

```bash
git clone https://github.com/homelab-alpha/shell-script.git
cd shell-script
npm ci
npm run lint
```

Linting has two parts. Every pull request runs `npm run lint` (Prettier,
textlint terminology, and merge conflict markers on the changed files), which
you can also run locally. `npm run lint:fix` repairs formatting and terminology
for you. Every push to `main` runs the full Super Linter, which you can run
locally with Docker:

```bash
docker run --rm -e RUN_LOCAL=true -e USE_FIND_ALGORITHM=true \
  -e VALIDATE_ALL_CODEBASE=true --env-file .github/super_linter.env \
  -v "$PWD":/tmp/lint ghcr.io/super-linter/super-linter:v9.0.0
```

For quick formatting of a single file, `npx prettier --write <file>` uses the
same `.prettierrc`.

## Project Structure

```treeview
shell-script/
├── .claude/                                    # Claude Code project settings
│   └── settings.json                           # Shared permissions for Claude Code
├── .github/                                    # GitHub-specific configuration and automation
│   ├── DISCUSSION_TEMPLATE/                    # GitHub Discussions templates
│   │   ├── announcements.yml                   # Template for announcements
│   │   ├── feature-request.yml                 # Template for feature requests
│   │   ├── feedback.yml                        # Template for feedback
│   │   ├── help-support.yml                    # Template for help and support
│   │   └── q-a.yml                             # Template for Q&A
│   ├── ISSUE_TEMPLATE/                         # GitHub issue templates
│   │   ├── accessibility_report.yml            # Template for accessibility barriers
│   │   ├── bug_report.yml                      # Template for bug reports
│   │   ├── config.yml                          # Issue template configuration
│   │   ├── i18n_issue.yml                      # Template for translation & localization
│   │   └── security_report.yml                 # Template for security issues
│   ├── branding/                               # Brand guide, logo, icons, and social preview
│   │   ├── brand_guide.md                      # Brand guide
│   │   ├── favicon.svg                         # Favicon
│   │   ├── icon_dark.svg                       # App icon (dark tile)
│   │   ├── icon_light.svg                      # App icon (light tile)
│   │   ├── logo_dark.svg                       # Logo (dark backgrounds)
│   │   ├── logo_light.svg                      # Logo (light backgrounds)
│   │   ├── logo_tagline_dark.svg               # Logo with slogan (dark)
│   │   ├── logo_tagline_light.svg              # Logo with slogan (light)
│   │   ├── mark_dark.svg                       # Mark (dark backgrounds)
│   │   ├── mark_light.svg                      # Mark (light backgrounds)
│   │   ├── social_preview.png                  # GitHub social preview (1280x640)
│   │   └── social_preview.svg                  # Source of the social preview
│   ├── docs/                                   # Repository style guide (not project docs)
│   │   ├── code_style_and_standards_guides.md  # Coding standards and style guidelines
│   │   ├── conventional_commits_cheatsheet.md  # Quick reference for commit messages
│   │   └── conventional_commits_flowchart.svg  # Flowchart to choose the commit type
│   ├── linters/                                # Configuration files for Super Linter
│   │   ├── .checkov.yaml                       # Infrastructure-as-code security rules
│   │   ├── .gitleaks.toml                      # Gitleaks secret scanning configuration
│   │   ├── .markdown-lint.yml                  # Markdown linting rules
│   │   ├── .powershell-psscriptanalyzer.psd1   # PowerShell static analysis rules
│   │   ├── .textlintrc                         # Terminology linting rules (textlint)
│   │   ├── .yaml-lint.yml                      # YAML linting rules
│   │   ├── actionlint.yml                      # GitHub Actions workflow linting rules
│   │   └── zizmor.yml                          # GitHub Actions workflow security rules
│   ├── policies/                               # Internal policies and documentation
│   │   ├── ai_contribution_policy.md           # AI contribution policy (ENG-AI-001)
│   │   ├── github_actions.md                   # Workflow standards (ENG-CI-001)
│   │   ├── labels.md                           # Label color strategy and rules
│   │   ├── logs.md                             # Logging policies and practices
│   │   ├── review_process.md                   # Code review process
│   │   ├── security.md                         # Security policy
│   │   └── tests.md                            # Testing policy
│   ├── scripts/                                # Repository tooling (not project code)
│   │   ├── announcement_body.py                # Builds a release announcement from the form
│   │   ├── copyright_year.py                   # Sets the copyright year of the holder to this year
│   │   ├── generate_badges.py                  # Renders the README badges as SVG files
│   │   ├── lint.sh                             # Local lint (Prettier, textlint, conflict markers)
│   │   ├── pull_request_body.py                # Builds a pull request description from the template
│   │   ├── setup_signing.sh                    # Configures API or GPG signing for Git operations
│   │   └── verify_signatures.sh                # Verifies commit and tag signatures
│   ├── workflows/                              # GitHub Actions workflows
│   │   ├── badges.yml                          # Self-hosted README badges
│   │   ├── cleanup_actions.yml                 # Cache and run cleanup
│   │   ├── codeql.yml                          # CodeQL security analysis
│   │   ├── contributors.yml                    # Contributors list generator
│   │   ├── copyright_year.yml                  # Yearly copyright year update
│   │   ├── dependency_review.yml               # Dependency review
│   │   ├── issues.yml                          # Issue automation
│   │   ├── lint_pull_request.yml               # npm linting for pull requests
│   │   ├── lint_repository.yml                 # Super Linter
│   │   ├── manage_workflows.yml                # Switches the other workflows on or off
│   │   ├── merge_conflicts.yml                 # Merge conflict detection
│   │   ├── milestone_manager.yml               # Milestone automation
│   │   ├── pull_request.yml                    # Pull request automation
│   │   ├── release_manager.yml                 # Release automation
│   │   ├── signing_test.yml                    # Test API-based commit and tag signing
│   │   ├── stale_issues_and_pull_requests.yml  # Stale issue management
│   │   ├── sync_labels.yml                     # Label synchronization
│   │   ├── unreproducible_issues.yml           # Unreproducible issue management
│   │   └── update_changelog.yml                # Changelog entry for merged pull requests
│   ├── CODEOWNERS                              # Code ownership definitions
│   ├── labels.yml                              # Repository label definitions
│   ├── pull_request_template.md                # Pull request template
│   ├── renovate.json                           # Renovate dependency automation
│   └── super_linter.env                        # Super Linter environment configuration
├── develop/                                    # Development material for Docker deployments
│   ├── speedtest-tracker/                      # Custom PHP widgets and dashboard for Speedtest Tracker (15 files)
│   └── uptime-kuma/                            # Custom Slack notification provider for Uptime Kuma (2 files)
├── functions/                                  # Shell functions to source in your shell
│   ├── cpg.sh                                  # Copies a file, or copies a directory and enters the copy.
│   ├── dns_check.sh                            # Checks network connectivity and DNS server availability.
│   ├── encrypt_and_decrypt.sh                  # Encrypts and decrypts a file with AES-256 through OpenSSL.
│   ├── ex.sh                                   # Extracts archives (tar, zip, gzip, bzip2, rar, and more) by detecting the format.
│   ├── health_check.sh                         # Checks the availability of a URL over HTTP and HTTPS.
│   ├── mkdirg.sh                               # Creates a directory and enters it.
│   ├── mvg.sh                                  # Moves a file and enters the destination, or moves a directory and enters it.
│   ├── targzip.sh                              # Creates a gzip-compressed tar archive.
│   ├── tarzip.sh                               # Creates a zip archive (`.tar.zip`) of a directory, encrypted with AES-256. Needs 7-Zip.
│   └── up.sh                                   # Moves up a number of directory levels.
├── scripts/                                    # Utility and automation shell scripts
│   ├── audio_converter.sh                      # Converts m4a, mp3, and wma files to MP3
│   ├── check_pi_throttling.sh                  # Checks the throttling status of a Raspberry Pi with `vcgencmd`
│   ├── check_system_info.sh                    # Shows uptime, hardware information, temperature, and `systemctl` status
│   ├── clearcache.sh                           # Writes the file system buffers to disk and drops the clean page cache
│   ├── cronjob_template.sh                     # Cronjob template that pings a monitoring server for a health check
│   ├── github_pr_inspector.sh                  # Interactive menu that builds `.patch` and `.diff` links for GitHub pull requests
│   ├── gnome_keybindings_backup_restore.sh     # Backs up and restores GNOME keybindings
│   ├── gpg_keygen_script.sh                    # Generates a GPG key pair
│   ├── install_latest_dart_sass.sh             # Installs the latest Dart Sass to `/usr/local/dart-sass` after a SHA-256 check
│   ├── install_latest_go.sh                    # Installs the latest Go to `/usr/local/go` after a SHA-256 check
│   ├── install_latest_hugo.sh                  # Installs the latest Hugo release after a SHA-256 check
│   ├── install_latest_jetbrains_mono.sh        # Installs the latest JetBrains Mono font system-wide after a SHA-256 check
│   ├── install_latest_protoc.sh                # Installs the latest protoc after a SHA-256 check
│   ├── maintain_git_repo.sh                    # Replaces the history of `main` with one new commit and force-pushes it
│   ├── new_docker_compose_file.sh              # Creates a Docker Compose environment
│   ├── new_docker_project.sh                   # Creates a Docker container directory structure and configuration files from user input
│   ├── ssh_keygen_script.sh                    # Generates and converts SSH key pairs
│   ├── super_linter.sh                         # Runs GitHub Super Linter locally in a Docker container
│   ├── sync_containers.sh                      # Synchronizes Docker container images from a predefined list, with a log file
│   ├── uptime_kuma_pr_test_v2.sh               # Tests Uptime Kuma 2.x pull requests in a Docker container
│   └── user_accounts_info.sh                   # Lists system and normal user accounts
├── .editorconfig                               # Editor settings (indent, line endings)
├── .gitignore                                  # Git ignore rules
├── .gitleaksignore                             # Gitleaks secret scanning allowlist
├── .npmrc                                      # npm supply-chain hardening
├── .pre-commit-config.yaml                     # Local pre-commit hooks (yamllint, markdownlint)
├── .prettierignore                             # Files excluded from Prettier formatting
├── .prettierrc                                 # Prettier configuration file
├── ACCESSIBILITY.md                            # Accessibility statement
├── CHANGELOG.md                                # Project change history
├── CLAUDE.md                                   # Project rules for Claude Code
├── CODE_OF_CONDUCT.md                          # Contributor Covenant Code of Conduct
├── CONTRIBUTING.md                             # Contribution guidelines
├── CONTRIBUTORS.md                             # Auto-generated contributors list
├── GOVERNANCE.md                               # Project governance model
├── LICENSE                                     # Creative Commons BY-NC-SA 4.0 license
├── MAINTAINERS.md                              # Project maintainer list and process
├── NOTICE                                      # Attribution and license notice
├── package-lock.json                           # Locked versions of the dev tooling
├── package.json                                # Dev tooling (Prettier, textlint) and lint scripts
├── README.md                                   # Primary repository documentation
├── ROADMAP.md                                  # Planned features and milestones
├── SECURITY.md                                 # Security policy and reporting guidelines
├── SUPPORT.md                                  # Support channels and response times
└── TERMS_OF_SERVICE.md                         # Terms of service
```

## CI/CD and Automation

The repository includes a set of GitHub Actions workflows that run automatically
on push, pull request, and scheduled triggers.

### Workflows

| Workflow                             | Trigger                                | Purpose                                                                  |
| :----------------------------------- | :------------------------------------- | :----------------------------------------------------------------------- |
| `badges.yml`                         | Workflow run, daily, manual            | Renders the README badges to the `badges` branch                         |
| `cleanup_actions.yml`                | Weekly schedule, manual                | Cleans up old workflow runs and Actions caches                           |
| `codeql.yml`                         | Push, PR, weekly, manual               | CodeQL static analysis for security vulnerabilities                      |
| `contributors.yml`                   | Push to `main`, manual                 | Auto-generates `CONTRIBUTORS.md`                                         |
| `copyright_year.yml`                 | Yearly (1 January), manual             | Sets the copyright year of the holder to the current year                |
| `dependency_review.yml`              | PR, manual                             | Reviews dependency changes for known vulnerabilities                     |
| `issues.yml`                         | Issue events, manual                   | Automates issue labeling and triage                                      |
| `lint_pull_request.yml`              | PR, weekly, manual                     | Runs `npm audit`, and `npm run lint` on the changed files                |
| `lint_repository.yml`                | Push to `main`, manual                 | Runs Super Linter across the codebase                                    |
| `manage_workflows.yml`               | Manual                                 | Switches the other workflows on or off, one checkbox each                |
| `merge_conflicts.yml`                | Push, PR                               | Detects merge conflicts in open pull requests                            |
| `milestone_manager.yml`              | Manual                                 | Automates milestone creation and lifecycle                               |
| `pull_request.yml`                   | PR events, reviews, manual             | Pull request automation and validation                                   |
| `release_manager.yml`                | Manual                                 | Automates GitHub Releases                                                |
| `signing_test.yml`                   | Manual                                 | Tests API-based commit and tag signing                                   |
| `stale_issues_and_pull_requests.yml` | Daily schedule, manual                 | Marks and closes stale issues and pull requests                          |
| `sync_labels.yml`                    | Push, manual                           | Synchronizes repository labels from `.github/labels.yml`                 |
| `unreproducible_issues.yml`          | Issue events, comments, weekly, manual | Manages issues that cannot be reproduced                                 |
| `update_changelog.yml`               | Every 8 hours, manual                  | Adds an entry to `CHANGELOG.md` for merged pull requests, except of bots |

All workflows follow the standards documented in
[`.github/policies/github_actions.md`](./.github/policies/github_actions.md),
including actions pinned to a commit SHA, concurrency controls, timeout limits,
and structured job summaries.

The README badges are not fetched from a third-party service. `badges.yml`
renders them with `.github/scripts/generate_badges.py` (Python standard library
only) and publishes the SVG files to the `badges` branch, which the README links
to through `github.com/<owner>/<repo>/raw/badges/`, which also works in a
private repository for signed-in viewers with access. The Super Linter and
CodeQL badges show the latest finished run on the default branch: passing or
failing. A workflow that exists but is turned off shows disabled. A workflow
that does not exist gets an empty badge, a transparent image, so the README
shows nothing and no broken image. Remove its badge line from this README when
you no longer need it. A cancelled or skipped run is ignored, and a workflow
without a finished run shows unknown. The workflow does not start on a push: it
starts when Lint Repository or CodeQL finishes, whatever the result (the
`workflow_run` trigger lists their names, so update it when you rename them),
and once a day. It creates the branch on its first run. The badges follow the
colors in [`.github/branding/brand_guide.md`](./.github/branding/brand_guide.md)
and switch to a dark variant with the system theme.

### Linting

Pull requests are linted with `npm run lint` (`.github/scripts/lint.sh`), which
uses Prettier, textlint, and a merge conflict marker check with the
configuration files below. Pushes to `main` run
[Super Linter](https://github.com/super-linter/super-linter), configured through
`.github/super_linter.env`. The following linters are enabled: Bash, Bash Exec,
Checkov, ENV, GitHub Actions (actionlint and zizmor), Gitleaks, Git merge
conflict markers, JSON (Prettier), Markdown (Prettier), Natural Language
(textlint), Pre-commit, Renovate, and YAML (Prettier).

Super Linter reads its configuration files from `.github/linters/`: the rules
for Checkov, Gitleaks, textlint, actionlint, zizmor, and PowerShell. The same
folder holds the rules for markdownlint and yamllint, which only the local
pre-commit hooks use.

### Dependency Management

Dependency updates are managed by [Renovate](https://github.com/apps/renovate).
The configuration in `.github/renovate.json` pins GitHub Actions to commit SHAs
and npm packages to exact versions, pins container images and pre-commit hooks
to digests or commit SHAs, opens a pull request for the newest release that is
at least 3 days old, and prioritizes security updates. Renovate groups updates
by kind, and all non-major npm updates arrive in one pull request, as do all
non-major Docker Compose image updates. Nothing is automerged; a maintainer
reviews every update. Pull Request Automation does not put the pull requests of
Renovate back to draft. Renovate also keeps a dependency dashboard issue. Every
Monday morning, it refreshes the lockfile, which also updates the indirect
dependencies.

## Policies and Standards

The repository includes internal policies that define how the project operates.
These are documented in `.github/policies/` and in root-level files:

| Document                                                                                               | Purpose                                              |
| :----------------------------------------------------------------------------------------------------- | :--------------------------------------------------- |
| [`.github/policies/ai_contribution_policy.md`](./.github/policies/ai_contribution_policy.md)           | Rules for AI-assisted contributions and code agents  |
| [`.github/policies/github_actions.md`](./.github/policies/github_actions.md)                           | Workflow structure, security, and logging standards  |
| [`.github/policies/labels.md`](./.github/policies/labels.md)                                           | Label naming, color strategy, and usage rules        |
| [`.github/policies/logs.md`](./.github/policies/logs.md)                                               | Logging conventions for workflows and scripts        |
| [`.github/policies/review_process.md`](./.github/policies/review_process.md)                           | Code review stages, criteria, and merge strategy     |
| [`.github/policies/security.md`](./.github/policies/security.md)                                       | Security scanning and vulnerability management       |
| [`.github/policies/tests.md`](./.github/policies/tests.md)                                             | Testing standards, structure, and conventions        |
| [`.github/docs/code_style_and_standards_guides.md`](./.github/docs/code_style_and_standards_guides.md) | Coding style guidelines and Prettier configuration   |
| [`.github/docs/conventional_commits_cheatsheet.md`](./.github/docs/conventional_commits_cheatsheet.md) | Quick reference for commit messages and PR titles    |
| [`GOVERNANCE.md`](./GOVERNANCE.md)                                                                     | Project governance model and decision-making process |
| [`MAINTAINERS.md`](./MAINTAINERS.md)                                                                   | Maintainer roles, responsibilities, and current list |
| [`TERMS_OF_SERVICE.md`](./TERMS_OF_SERVICE.md)                                                         | Terms of use for the repository                      |

## Working with Claude

Project rules and conventions for Claude Code live in
[`CLAUDE.md`](./CLAUDE.md). The shared settings are in
[`.claude/settings.json`](./.claude/settings.json). The code style guide is in
[`.github/docs/code_style_and_standards_guides.md`](./.github/docs/code_style_and_standards_guides.md),
so a session on any computer follows the same rules.

## Known Issues

The maintainers strive to provide a seamless experience. Below are any known
bugs, limitations, or issues you might encounter. This section is updated
regularly.

### Currently Being Addressed

No known issues at this time.

If you discover a bug or experience an issue not listed here, please
[open an issue on GitHub](https://github.com/homelab-alpha/shell-script/issues/new/choose).

## Contributing

Contributions are welcome. See [CONTRIBUTING.md](./CONTRIBUTING.md) for
contribution guidelines, branch naming conventions, commit message format, and
the review process. AI-assisted contributions follow
[ai_contribution_policy.md](./.github/policies/ai_contribution_policy.md).

## Support

For setup questions, troubleshooting, and general help, see
[SUPPORT.md](./SUPPORT.md).

## Accessibility

Our accessibility goals, the known limitations, and how to report a barrier are
described in [ACCESSIBILITY.md](./ACCESSIBILITY.md).

## Security

To report a security vulnerability, please follow the process described in
[SECURITY.md](./SECURITY.md). Do **not** report security issues via public
GitHub issues or discussions.

## Roadmap

Planned features, milestones, and the long-term direction of the project are
documented in [ROADMAP.md](./ROADMAP.md).

## License

This project is licensed under the **Creative Commons
Attribution-NonCommercial-ShareAlike 4.0 International License** (CC BY-NC-SA
4.0). See the [LICENSE](./LICENSE) and [NOTICE](./NOTICE) files for the full
license text and attribution requirements.
