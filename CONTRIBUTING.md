# Contributing to shell-script

Thank you for your interest in contributing to **shell-script**! We welcome
contributions of all kinds — from bug reports and feature requests to code
improvements and documentation updates. This guide will walk you through
everything you need to know to contribute effectively.

> [!IMPORTANT]
>
> Please read this document carefully before submitting any contributions. Not
> all pull requests will be accepted. Following these guidelines ensures a
> smooth and efficient review process for everyone involved.

<details>
  <summary>Table of Contents (click to expand)</summary>
  <p>

1. [Contributing to shell-script](#contributing-to-shell-script)
   1. [Code of Conduct](#code-of-conduct)
   2. [Getting Started](#getting-started)
      1. [Prerequisites](#prerequisites)
      2. [Fork and Clone](#fork-and-clone)
   3. [How to Contribute](#how-to-contribute)
      1. [Reporting Bugs](#reporting-bugs)
      2. [Reporting Accessibility Barriers](#reporting-accessibility-barriers)
      3. [Reporting Security Vulnerabilities](#reporting-security-vulnerabilities)
      4. [Requesting Features](#requesting-features)
      5. [Improving Documentation](#improving-documentation)
      6. [Submitting Code Changes](#submitting-code-changes)
   4. [Development Guidelines](#development-guidelines)
      1. [Branch Naming](#branch-naming)
      2. [Commit Messages](#commit-messages)
      3. [Code Style](#code-style)
      4. [Linting](#linting)
      5. [Changelog](#changelog)
   5. [Pull Requests](#pull-requests)
      1. [Before You Submit](#before-you-submit)
      2. [Submitting a Pull Request](#submitting-a-pull-request)
      3. [Review Process](#review-process)
   6. [Community](#community)

  </p>
</details>

## Code of Conduct

This project follows the
[Contributor Covenant 3.0 Code of Conduct](./CODE_OF_CONDUCT.md). By
participating in this project, you agree to abide by its terms. Please treat
everyone with respect and help us maintain a welcoming and inclusive community.

To report a possible Code of Conduct violation, **send an email to the
[Homelab-Alpha team](mailto:homelab.api@gmail.com)**.

## Getting Started

### Prerequisites

Before contributing, make sure you have the following set up:

- **Git**: For version control.
- **Node.js** (the version in `engines` in `package.json`) and **Bash 4 or
  higher**: To run `npm run lint`. On macOS, install a newer Bash with
  `brew install bash`. On Linux, the official Node.js binaries since version 25
  need libatomic; some distributions install it separately (for example
  `sudo dnf install libatomic` or `sudo apt install libatomic1`).
- A **GitHub account**: Required to submit issues and pull requests.
- Familiarity with the project's purpose — read the [README](./README.md) to
  understand what shell-script is and how it works.

### Fork and Clone

1. Fork the repository by clicking **Fork** at the top of the
   [GitHub page](https://github.com/homelab-alpha/shell-script).
2. Clone your fork locally:

   ```bash
   git clone https://github.com/<your-username>/shell-script.git
   cd shell-script
   ```

3. Add the upstream remote so you can keep your fork up to date:

   ```bash
   git remote add upstream https://github.com/homelab-alpha/shell-script.git
   ```

4. Keep your fork in sync before starting any work:

   ```bash
   git fetch upstream
   git checkout main
   git merge upstream/main
   ```

## How to Contribute

### Reporting Bugs

If you encounter a bug, please
[open a Bug Report](https://github.com/homelab-alpha/shell-script/issues/new?template=bug_report.yml)
using our issue template. Before submitting, search the
[existing issues](https://github.com/homelab-alpha/shell-script/issues) to avoid
duplicates.

A good bug report includes:

- A clear and descriptive title.
- Steps to reproduce the issue.
- What you expected to happen vs. what actually happened.
- Relevant logs or error messages.
- Your environment details (OS, software version, runtime, etc.).

### Reporting Accessibility Barriers

If something is hard or impossible to use, for example with a keyboard or a
screen reader, please
[open an Accessibility Barrier issue](https://github.com/homelab-alpha/shell-script/issues/new?template=accessibility_report.yml).
You never need to share a diagnosis or other medical information.

See the [Accessibility Statement](./ACCESSIBILITY.md) for our goals, the known
limitations, and what to expect from contributions.

### Reporting Security Vulnerabilities

> [!WARNING]
>
> Do **not** report security vulnerabilities through public GitHub issues.

Please follow the process outlined in our [Security Policy](./SECURITY.md).
Submit a private
[GitHub Security Advisory](https://github.com/homelab-alpha/shell-script/security/advisories/new)
and then notify the team by
[opening a Security Issue](https://github.com/homelab-alpha/shell-script/issues/new?template=security_report.yml)
with only the advisory URL — no sensitive details in the issue itself.

We aim to respond to vulnerability reports within **72 hours**.

### Requesting Features

Feature requests are managed through
[GitHub Discussions](https://github.com/homelab-alpha/shell-script/discussions/categories/feature-request).
Please search existing discussions before opening a new one, and provide as much
context as possible: the problem you are solving, your proposed solution, and
any alternatives you have considered.

### Improving Documentation

Documentation improvements are always appreciated. This includes fixing typos,
clarifying existing content, or adding missing information. Follow the same
branch and commit conventions described below, and use the `docs` commit type.

### Submitting Code Changes

Code contributions are welcome! Please make sure your changes align with the
project's goals and follow the guidelines in this document before opening a pull
request.

If you use AI tools, read the
[AI Contribution Policy](./.github/policies/ai_contribution_policy.md) first.
You remain fully responsible for everything you submit.

## Development Guidelines

### Branch Naming

Create a new branch for every contribution. Branches must follow this format:

```none
type/short-description
```

- Use **lowercase** letters only.
- Separate words with **hyphens**.
- Keep the description **brief and specific** (under 50 characters).

| Prefix      | Purpose                             |
| :---------- | :---------------------------------- |
| `feat/`     | New features                        |
| `fix/`      | Bugfixes                            |
| `docs/`     | Documentation changes               |
| `refactor/` | Code restructuring (no feature/fix) |
| `chore/`    | General maintenance tasks           |
| `hotfix/`   | Urgent production fixes             |

**Valid examples:**

```none
feat/add-json-export
fix/null-reference-on-empty-list
docs/update-readme-installation
chore/update-dependencies
```

**Invalid examples:**

```none
bugfix-123          (missing type prefix)
Feature/AddExport   (wrong casing)
update              (too vague)
```

#### Development branches (maintainer only)

The maintainer works on a planned version in a development branch. Contributors
do not use these branches; they use the `type/short-description` format above.

```none
dev/v<major>.<minor>.<patch>/short-description
```

- Create the branch from `main`, with one branch per planned version and topic.
- Use **lowercase** letters and **hyphens** in the description.
- Use a concrete version. Wildcards such as `v1.2.*` are not allowed.
- The pull request still goes into `main`.

**Valid examples:**

```none
dev/v1.2.0/add-dry-run-option
dev/v1.2.1/fix-deprecated-params
```

### Commit Messages

All commit messages must be written in **English** and follow the
[Conventional Commits](https://conventionalcommits.org) specification. For a
quick reference, see the
[Conventional Commits Cheatsheet](./.github/docs/conventional_commits_cheatsheet.md).

**Format:**

```none
type(scope)!: brief subject
```

- The **type** must be one of: `feat`, `fix`, `docs`, `style`, `refactor`,
  `perf`, `test`, `chore`, `revert`, `build`, `ci`. `hotfix` is only a branch
  prefix, not a type: an urgent fix on a `hotfix/` branch has the type `fix`.
- The **scope** is optional and indicates the part of the codebase affected
  (e.g., `core`, `data`, `cli`).
- The **subject** must be written in imperative mood and kept under **50
  characters**.
- Mark a **breaking change** of any type with `!` directly before the colon
  (`feat(api)!: remove the v1 endpoints`). Use `!` in the title of the pull
  request too.

**Optional body:**

- Leave a blank line after the header.
- Explain _what_ changed and _why_ (not how).
- Use bullet points (`-`) for multiple items.
- Keep lines under **72 characters**.

**Optional footer:**

- Leave a blank line after the body.
- Use a token, then `: ` or ` #`, then a value (`Refs: 1a2b3c4`, `Closes #42`).
- Describe a breaking change with `BREAKING CHANGE: <description>`, in
  uppercase.

**Examples:**

```git
feat(cli): add JSON export command
```

```git
fix(parser): handle null reference on empty input

- Added a null check before iterating over the entries.
- Updated unit tests to cover the empty-input edge case.
```

```git
docs: update installation steps in README
```

### Code Style

We use **Prettier** for automatic code formatting. Please ensure your code is
consistently formatted before committing.

Follow these general principles:

- **Consistency**: Match the existing code style.
- **Simplicity**: Write clear, readable code with meaningful names.
- **Comments**: Add comments only to explain complex logic, not obvious steps.
- **Modularity**: Break code into small, reusable components or functions.
- **Error Handling**: Handle errors gracefully and log them appropriately.

For the full style reference, see
[code_style_and_standards_guides.md](./.github/docs/code_style_and_standards_guides.md).

### Linting

This repository uses
[Super Linter](https://github.com/super-linter/super-linter) to enforce code
quality. The following linters are active:

- **Bash** and **Bash Exec** — shell script validation and executable bits
- **Checkov** — infrastructure-as-code security scanning
- **ENV** — environment file validation
- **GitHub Actions** — workflow file validation (actionlint)
- **zizmor** — security audit of workflow files
- **Gitleaks** — secret detection
- **Git merge conflict markers** — conflict detection
- **JSON** — JSON formatting (Prettier)
- **Markdown** — Markdown formatting (Prettier)
- **Natural Language** — terminology checking (textlint)
- **Pre-commit** — pre-commit hook validation
- **Renovate** — dependency configuration validation
- **YAML** — YAML formatting (Prettier)

Run `npm ci` and `npm run lint` locally before submitting a pull request to
catch issues early. Pull requests targeting `main` or a `dev/**` branch run
`npm run lint` (Prettier, textlint terminology, and merge conflict markers)
automatically. The full Super Linter runs on every push to `main`.

### Changelog

The Update Changelog workflow adds an entry to `CHANGELOG.md` under the
`[Unreleased]` section for every merged pull request of a person; pull requests
of a bot get no entry. It runs every 8 hours, so the entry can appear a few
hours after the merge. You do not edit the file for it. The entry is made from
the title of the pull request:
`- feat(app): add export command [1a2b3c4](commit link) by [@anna](profile link)`.
The type of the title decides the category: `feat` is `Added`, `fix` is `Fixed`,
`fix(security)` is `Security`, and every other type is `Changed`. Two cases go
before the type: a breaking change (`!` or a `BREAKING CHANGE:` footer) is
listed under `Breaking Changes`, and any other pull request from a `hotfix/`
branch under `Hotfixes`.

Write the title as a conventional commit, from the user's perspective in
imperative mood: `feat(app): add export command`, not
`feat(app): added export command`.

See
[code_style_and_standards_guides.md](./.github/docs/code_style_and_standards_guides.md#changelog-practices)
for the full changelog conventions.

## Pull Requests

### Before You Submit

- [ ] Your branch follows the [branch naming convention](#branch-naming).
- [ ] Your commits follow the [commit message convention](#commit-messages).
- [ ] Your code follows the [code style guidelines](#code-style).
- [ ] You have tested your changes locally.
- [ ] You understand and have reviewed every line, and you have said in the pull
      request which AI tools you used, as described in the
      [AI Contribution Policy](./.github/policies/ai_contribution_policy.md).
- [ ] Linting passes locally.
- [ ] You have updated any relevant documentation.
- [ ] The title of your pull request is a conventional commit, because it
      becomes the changelog entry.
- [ ] Your pull request targets the `main` branch.

### Submitting a Pull Request

1. Push your branch to your fork:

   ```bash
   git push origin feat/your-feature-name
   ```

2. Open a pull request against the `main` branch of the upstream repository.
3. Fill in the [pull request template](./.github/pull_request_template.md)
   completely. Remove a section only where the template allows it.
4. Assign relevant labels if possible.
5. Wait for a maintainer to acknowledge your pull request — we aim to respond
   within **5 business days**.

On a pull request from a fork, the automation can only check the title. A
maintainer sets the labels and the draft status by hand, and there is no
automatic welcome message.

> [!NOTE]
>
> Pull requests that do not follow the template or guidelines may be closed
> without review.

### Review Process

All pull requests go through a structured review process to ensure code quality
and consistency. Here is what to expect:

- A maintainer will review your pull request and may request changes.
- Address all review comments by pushing additional commits to your branch.
- Once all discussions are resolved and checks pass, a maintainer will approve
  and merge your pull request.
- Straightforward contributions are typically reviewed within **two weeks**.
  Complex changes may take longer, and we will communicate any delays.

Dependency updates are opened automatically by
[Renovate](https://docs.renovatebot.com/), grouped by update type. All non-major
npm updates arrive in one pull request, and so do all non-major Docker Compose
image updates. A weekly pull request refreshes the lockfile, with the indirect
dependencies. Nothing is automerged; a maintainer reviews and merges every
update. Pull Request Automation leaves these pull requests open for review.

For a detailed overview of the review workflow, see
[`.github/policies/review_process.md`](./.github/policies/review_process.md).

## Community

We would love to hear from you! Here are the places where you can connect:

| Channel                                                                                                        | Purpose                                |
| :------------------------------------------------------------------------------------------------------------- | :------------------------------------- |
| [Announcements](https://github.com/homelab-alpha/shell-script/discussions/categories/announcements)            | Stay up to date with releases and news |
| [Feature Requests](https://github.com/homelab-alpha/shell-script/discussions/categories/feature-request)       | Propose new features                   |
| [Feedback](https://github.com/homelab-alpha/shell-script/discussions/categories/feedback)                      | Share thoughts and suggestions         |
| [Help & Support](https://github.com/homelab-alpha/shell-script/discussions/categories/help-support)            | Ask questions and get help             |
| [Q&A](https://github.com/homelab-alpha/shell-script/discussions/categories/q-a)                                | Get answers from the community         |
| [General Discussion](https://github.com/homelab-alpha/homelab-alpha/discussions/categories/general-discussion) | Off-topic conversations                |

For information about becoming a maintainer, see
[MAINTAINERS.md](./MAINTAINERS.md).

---

Thank you for taking the time to contribute to shell-script. Every contribution
— no matter how small — helps the project grow and improve. 🙏
