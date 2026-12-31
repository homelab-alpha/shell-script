# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Add a brand guide and branding files in `.github/branding/` (logo, icons,
  favicon, and social preview), and show the logo at the top of `README.md`
- Add the `badges.yml` workflow and `.github/scripts/generate_badges.py` to render the
  README badges, including Super Linter and CodeQL, as SVG files on the `badges`
  branch
- feat(github): add accessibility checks [545cb64](https://github.com/homelab-alpha/shell-script/commit/545cb64ff082666720007e2bef4e6c9021b99772) by [@homelab-alpha](https://github.com/homelab-alpha)
- feat(scripts): support NO_COLOR [3f049ca](https://github.com/homelab-alpha/shell-script/commit/3f049ca70c00ff34f1a527e85c3a02ec52a20406) by [@homelab-alpha](https://github.com/homelab-alpha)
- feat(ci): add yearly copyright year update [30ba054](https://github.com/homelab-alpha/shell-script/commit/30ba0547033dc384bdcf4faa2f7f3b5c61e07960) by [@homelab-alpha](https://github.com/homelab-alpha)
- feat(release): add hotfix, coldfix and breaking [b8c0ad5](https://github.com/homelab-alpha/shell-script/commit/b8c0ad50db89737400e2376f61a8fca8949a4020) by [@homelab-alpha](https://github.com/homelab-alpha)
- feat(release): post the announcement as a form [8313595](https://github.com/homelab-alpha/shell-script/commit/83135959f84cea3fee00f0f6575a94908ea5d8e8) by [@homelab-alpha](https://github.com/homelab-alpha)

### Changed

- Move the repository tooling (`lint.sh`, `generate_badges.py`, `setup_gpg.sh`,
  and `verify_signatures.sh`) from `scripts/` to `.github/scripts/`, the
  branding from `assets/branding/` to `.github/branding/`, and the code style
  guide from `docs/` to `.github/docs/`. `scripts/` keeps the user scripts
- Add a 20 px protective border to the logo SVGs and show the logo in
  `README.md` at a fixed height of 100 px
- Update the badges only after Lint Repository and CodeQL ran and passed for the
  same commit: remove the `push` trigger from `badges.yml` and add the
  `check-workflows` job
- Replace the `img.shields.io` badges in `README.md` with the self-hosted
  badges
- Explain in `.github/super_linter.env` when to enable PowerShell validation
- Explain in `codeql.yml` when to add a language
- Ignore `notes.md`, `super_linter.log`, and Python cache files in `.gitignore`
- List `.github/scripts/generate_badges.py` as repository tooling in `CLAUDE.md`
- Replace the deprecated `deny-licenses` option in `dependency_review.yml` with
  an `allow-licenses` list of permissive licenses and CC BY-NC-SA 4.0, so GPL
  and LGPL stay blocked
- Check development dependencies too in `dependency_review.yml`, by setting
  `fail-on-scopes` to `runtime, development`
- chore: adopt the shared template as the repository standard [ad95b7f](https://github.com/homelab-alpha/shell-script/commit/ad95b7f0683429013d1f7dde08e1a798deb21df4) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(deps): comment on the pull request only when the dependency review fails [85b86a6](https://github.com/homelab-alpha/shell-script/commit/85b86a64cd275dbf5b07318225933bbb6207b66f) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: add CLAUDE.md with the project rules for Claude Code [d0cb16e](https://github.com/homelab-alpha/shell-script/commit/d0cb16eef91236d7b13f381bbb063d5eb67c9d2b) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(repo): adopt the current repository standard [0f044da](https://github.com/homelab-alpha/shell-script/commit/0f044da721823d8b4dae6020951fb15669a692de) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(repo): sync the latest shared updates [6a54f2a](https://github.com/homelab-alpha/shell-script/commit/6a54f2a63378111ed0f8e636a9b04aeea001447d) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(workflows): replace deny-licenses with allow-licenses [fca8d11](https://github.com/homelab-alpha/shell-script/commit/fca8d112d1e90c4521043fb5eac2f8f45f16b135) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(repo): sync with the shared standard [4bcdb55](https://github.com/homelab-alpha/shell-script/commit/4bcdb559071a743e7783dfa454ad6e68e182831b) by [@homelab-alpha](https://github.com/homelab-alpha)
- ci(workflows): request a reviewer on bot PRs [a218c7e](https://github.com/homelab-alpha/shell-script/commit/a218c7ed59d0929b19c8edb00dc8b8c3372c8a3e) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(github): sync Hugo and Dart Sass rules [9fedf57](https://github.com/homelab-alpha/shell-script/commit/9fedf57880ad1427e35f46ea342cead79f9c597c) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(github): sync runners, Renovate, and linters [52ae3fd](https://github.com/homelab-alpha/shell-script/commit/52ae3fdae2f94bebf9a7b1a3bb9726c1262d4a64) by [@homelab-alpha](https://github.com/homelab-alpha)
- ci(workflows): run workflows for bots [5e39e9c](https://github.com/homelab-alpha/shell-script/commit/5e39e9c444e0fff5f587e79da9b2bea045346b3d) by [@homelab-alpha](https://github.com/homelab-alpha)
- ci(workflows): allow BlueOak-1.0.0 license [7273cbe](https://github.com/homelab-alpha/shell-script/commit/7273cbefe262213288327bac92477b303d9ddfa0) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(labels): add dependency update labels [8f83105](https://github.com/homelab-alpha/shell-script/commit/8f83105932cb8ebc0335a47c1c349d25b8b2f5ba) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(renovate): remove default assignees [294893b](https://github.com/homelab-alpha/shell-script/commit/294893ba7fa8b78657d019efe13e96f5ba6c093c) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(renovate): group and automerge updates [36a20d8](https://github.com/homelab-alpha/shell-script/commit/36a20d8f945992d971b36d289210a1dacc06d599) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(sync): sync shared files [e7507ab](https://github.com/homelab-alpha/shell-script/commit/e7507abb156298e72e1566ab17d676346246df8a) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: move and update AI contribution policy [530df19](https://github.com/homelab-alpha/shell-script/commit/530df19b94296272d195376df13d8f2d94de16b1) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore: sync files with the shared standard [e0edd2e](https://github.com/homelab-alpha/shell-script/commit/e0edd2e36f1ef40372ee4704c51eaa17f2ec7de1) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(workflows): allow the PSF-2.0 license [f6d62ed](https://github.com/homelab-alpha/shell-script/commit/f6d62ed424b78fca07876e1fc7bd4877ceb49b7c) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(workflows): allow more MIT-like licenses [264ad0e](https://github.com/homelab-alpha/shell-script/commit/264ad0e08dbf59da3f072b00d6c16664142a12e6) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(renovate): group npm updates in one pr [b8b5892](https://github.com/homelab-alpha/shell-script/commit/b8b5892babfd5fc7909e117622796647e15483ed) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(renovate): group docker compose images [c3c9dad](https://github.com/homelab-alpha/shell-script/commit/c3c9dad5d9b2e87835cfcaeb8dd2ba57c77c186e) by [@homelab-alpha](https://github.com/homelab-alpha)
- refactor(docker): generate Compose spec files [d783db3](https://github.com/homelab-alpha/shell-script/commit/d783db3106111410d2282f4b7eedd5e41dd02766) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(labels): add renovate dependency labels [e910a38](https://github.com/homelab-alpha/shell-script/commit/e910a384109fb1e0bc0c889b9f1b7d60a1dcd761) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: add conventional commits cheatsheet [250c19d](https://github.com/homelab-alpha/shell-script/commit/250c19d1ad2ae386586df7e1d193c2076287da5b) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(scripts): align versions with dotfiles [3b75de2](https://github.com/homelab-alpha/shell-script/commit/3b75de21c57bfc08d0b021cecb50121a9b377c85) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs(readme): add values to badge alt text [4f051bf](https://github.com/homelab-alpha/shell-script/commit/4f051bfc13a8f56496a3fda9d7fa8284ac18ac11) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: add accessibility statement [acb4049](https://github.com/homelab-alpha/shell-script/commit/acb404973b737a0fdae1171c5be8c601ac948eeb) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: link the accessibility statement [3d84811](https://github.com/homelab-alpha/shell-script/commit/3d8481145b0eb8c08b1761ea3da2cb5db75952de) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: document NO_COLOR support [f61d88d](https://github.com/homelab-alpha/shell-script/commit/f61d88dc6bb1e7576e00ddd9b7839576fd661f1c) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: update the accessibility statement [ff0dcb1](https://github.com/homelab-alpha/shell-script/commit/ff0dcb1b908480578c86e60b042f33808d5bd5c7) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(renovate): ignore bot and owner commits [7f969a2](https://github.com/homelab-alpha/shell-script/commit/7f969a244b544e445d4113d4fe0825295837318c) by [@homelab-alpha](https://github.com/homelab-alpha)
- ci(release): tag version commit, fix mentions [2f591a9](https://github.com/homelab-alpha/shell-script/commit/2f591a96a2c3b654289ee781112bb995f484885e) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs(policy): fix timeout-minutes indentation [446a7e0](https://github.com/homelab-alpha/shell-script/commit/446a7e0575da9abbc4b2463b2b7cd562ce94663d) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: record the Kairos card checks [09a50a7](https://github.com/homelab-alpha/shell-script/commit/09a50a7282897d5e4eb6363a0a90288f08908bfd) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: fix spelling and grammar [be286d4](https://github.com/homelab-alpha/shell-script/commit/be286d449f0f646cae44c75958d7111f6d48777e) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: improve code comments [08f94e2](https://github.com/homelab-alpha/shell-script/commit/08f94e2f82c06757f988c15b1fe71ac64965070f) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore: sync code comments [7b6114c](https://github.com/homelab-alpha/shell-script/commit/7b6114ca16a05835fa0fa444799b023d5af9db7e) by [@homelab-alpha](https://github.com/homelab-alpha)
- chore(workflow): sync release and changelog [95bc211](https://github.com/homelab-alpha/shell-script/commit/95bc211234dfdccb7c8fdc49c8724d23f9210851) by [@homelab-alpha](https://github.com/homelab-alpha)
- build(node): move dev tooling to Node.js 26 LTS [69da142](https://github.com/homelab-alpha/shell-script/commit/69da14273cb8e5d9028b5a7d0415070b3f962e54) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: sync documentation with the code [891218b](https://github.com/homelab-alpha/shell-script/commit/891218b7236f198dffcd3a7cfd71e8a0b9b8c3fe) by [@homelab-alpha](https://github.com/homelab-alpha)
- docs: correct outdated documentation [9fdf3ee](https://github.com/homelab-alpha/shell-script/commit/9fdf3eeaade0ed7fd5a7b64aeb23a6ff71b1ac00) by [@homelab-alpha](https://github.com/homelab-alpha)

### Deprecated

### Removed

### Fixed

- Fix the link to the documentation site in `README.md`, which pointed to
  `homelab-alpha.nl/docs/shell-script/` instead of `homelab-alpha.nl/shell-script/`
- Fix the GitHub link in `NOTICE`, which pointed to `github.com/shell-script`
  instead of `github.com/homelab-alpha`
- Fix the table of contents link of `CONTRIBUTING.md` to its first heading
- fix(renovate): fix invalid automergeType and vulnerability rule [bd2796c](https://github.com/homelab-alpha/shell-script/commit/bd2796c378e23101457236b5e92d2e4a19dc752d) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(scripts): fix hugo check, jetbrains mono timestamp, and cert name placeholder [4d7147f](https://github.com/homelab-alpha/shell-script/commit/4d7147f1927cde9dfa20bace7f0aca7357de9cb7) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(scripts): make lint.sh executable [9b583f9](https://github.com/homelab-alpha/shell-script/commit/9b583f9ff90fd021f3ebd41f99529f90d9fae806) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(labels): skip unchanged labels and retry failed writes [c7fd80d](https://github.com/homelab-alpha/shell-script/commit/c7fd80d44e1f930a89c36d5f66a61630b610d354) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(docs): fix the TOC link to the first heading [ffff585](https://github.com/homelab-alpha/shell-script/commit/ffff5851a7ddbba6c7d8200bce1390f6bf778d1e) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(docs): fix the documentation site link [291e478](https://github.com/homelab-alpha/shell-script/commit/291e4784c0261d622bb1e21ce6c6dcaccfbbe69f) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(changelog): remove the date from Unreleased [1045956](https://github.com/homelab-alpha/shell-script/commit/1045956782ff092eca0cee4d0c518ffb81df4380) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(scripts): restore pull_request_body.py logic [fc5bd79](https://github.com/homelab-alpha/shell-script/commit/fc5bd79781ad588f978e5f805d90bcab6c61196c) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(changelog): remove the Unreleased link [8eba1bb](https://github.com/homelab-alpha/shell-script/commit/8eba1bb34b0e4d23684dfa80554629630cbf4895) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(workflow): do not draft Renovate PRs [7b8d72d](https://github.com/homelab-alpha/shell-script/commit/7b8d72db08d869c9626fc2dbb4780f6f47434e38) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(renovate): remove invalid security rule that disabled grouping [4b82602](https://github.com/homelab-alpha/shell-script/commit/4b82602a1abb45000c9e39dfadeeb4b695a8138a) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(renovate): label all updates in a group [35634cd](https://github.com/homelab-alpha/shell-script/commit/35634cd8cccf532536937e6c49382b0dd666bfcf) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(scripts): test each throttling flag bit [9abfcbc](https://github.com/homelab-alpha/shell-script/commit/9abfcbc6939ef8f6995f2b0958039caffeab2dba) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(scripts): make risky scripts safer [8ecbc26](https://github.com/homelab-alpha/shell-script/commit/8ecbc2625d5c0c147b399ec14903994fa37396bb) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(scripts): correct sync_containers help text [aefd48f](https://github.com/homelab-alpha/shell-script/commit/aefd48fadbe2de78c8bba27ff638857a0b7450ac) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix: correct script bugs [858c4a0](https://github.com/homelab-alpha/shell-script/commit/858c4a0c630764e45bf1bd3c05001b2bcdd2ee3b) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(renovate): prevent broken npm lockfiles [b5efc2b](https://github.com/homelab-alpha/shell-script/commit/b5efc2b15088c452adaddd06766afb7778057cd4) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(functions): keep decrypted files private [ca680da](https://github.com/homelab-alpha/shell-script/commit/ca680da914cc658c8e6e87e3a68f029a031323d2) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(workflows): keep PRs open, check dev branches [069c604](https://github.com/homelab-alpha/shell-script/commit/069c604308f04c05781c065600135f41d7a8a204) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(workflows): repair workflows and docs [76d3879](https://github.com/homelab-alpha/shell-script/commit/76d3879a1433d5001eee5121e099128cd8e99a19) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(clearcache): log to ~/.bash-script [1380157](https://github.com/homelab-alpha/shell-script/commit/138015722eb9223ce89593b3b28d05abc97601d8) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(workflows): support pull requests from forks [848324d](https://github.com/homelab-alpha/shell-script/commit/848324d6ec78792089d353e67ad7ddf154d77e8d) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(scripts): repair GPG directory and depends_on [094f1a9](https://github.com/homelab-alpha/shell-script/commit/094f1a92db2b149145c166357d12e9aa1fef8041) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(scripts): correct the tmpdir example [e50e06a](https://github.com/homelab-alpha/shell-script/commit/e50e06a98b01be06f2b929be1585ef6a492caa8f) by [@homelab-alpha](https://github.com/homelab-alpha)
- fix(deps): update js-yaml and Renovate config [97e8478](https://github.com/homelab-alpha/shell-script/commit/97e847896e568cee6ed004481801951ecdc0998c) by [@homelab-alpha](https://github.com/homelab-alpha)

### Security

- Override the transitive dev dependencies `glob` (14.0.3) and `minimatch`
  (11.0.3) to fix Dependabot alerts, which textlint pulls in
- fix(security): verify downloads and hide keys [461b12c](https://github.com/homelab-alpha/shell-script/commit/461b12c97ebe05564f39fc243dc3b674c103a425) by [@homelab-alpha](https://github.com/homelab-alpha)
