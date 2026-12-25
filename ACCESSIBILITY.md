# Accessibility

Homelab-Alpha wants its documentation and tools to be usable by everyone,
including people who rely on assistive technology. This is a hobby project that
is maintained on a best-effort basis.

This statement covers the public repositories of Homelab-Alpha: `adguard-home`,
`docker`, `docs`, `dotfiles`, `homelab-alpha`, `kairos`, `openssl`, and
`shell-script`.

## Our goals

We aim for [WCAG 2.2](https://www.w3.org/TR/WCAG22/) Level AA where it applies.
This is a goal, not a claim of verified conformance.

## What is in place

### Documentation site (`docs`)

- Content in English and Dutch.
- A skip link to the page content.
- A reading menu to change the font (including Atkinson Hyperlegible and
  OpenDyslexic), text size, spacing, column width, and motion.
- Tools (calculators, text tools, and security tools) built from native form
  controls with labels, work with the keyboard, announce their results to screen
  readers, and mark errors in text, not only in color. In the crontab
  calculator, the IP calculator, and the case converter, Escape clears the
  input. On/off options are buttons with `aria-pressed` and a check mark, so
  their state does not rely on color. The chmod calculator also works in the
  e-reader version, without a script.
- A header that fits in 320 px: on every page outside the docs, Docs, Tools, and
  Links are in one menu (☰), which opens with the keyboard and closes with
  Escape.
- Development tests with axe-core and Lighthouse. The axe-core check runs in CI
  in the Build & Deploy workflow and covers `/tools/` and all twelve tool pages;
  a page with a violation is not deployed. Lighthouse is run manually.
- On December 8, 2026, axe-core found no violations on the pages tested at that
  time, including `/tools/` and the crontab, chmod, and IP calculators, in light
  and dark mode on desktop and smartphone. Lighthouse scored 100 for
  accessibility on all of them.

### Kairos card (`kairos`)

- ARIA labels and states on interactive elements.
- A table with all prices as an alternative to the chart.
- Support for user preferences such as reduced motion, increased contrast, and
  forced colors.
- Interface in English and Dutch.
- On November 27, 2026, an axe-core check of the card and its editor led to
  fixes for text contrast and button names.
- On December 1, 2026, a check with the keyboard, focus, target sizes, contrast,
  and color use led to more fixes: arrow keys in the option groups, zoom without
  dragging, Escape to hide a price callout, and a legend in the breakdown view.

## Supported environments

| Project          | Environment                              |
| :--------------- | :--------------------------------------- |
| `docs`           | Current desktop and mobile browsers.     |
| `kairos`         | Home Assistant dashboards in a browser.  |
| Scripts, configs | A text terminal and a text editor.       |
| All repositories | GitHub web interface and Markdown files. |

We have not yet systematically tested with screen readers such as NVDA, JAWS,
VoiceOver, or TalkBack.

## Known limitations

- The shell prompts and command color settings in `dotfiles` do not check the
  `NO_COLOR` environment variable.
- The statistics cards on the Homelab-Alpha profile are images. A text version
  is linked at the bottom of the profile, but it has no section headings.
- The OpenDyslexic font on the documentation site supports Latin script only.
- In the chart of the Kairos card, past bars and the yellow and orange bars of
  the light heatmap have less than 3:1 contrast against the card. All prices are
  also available in a data table.
- The contrast of custom Home Assistant themes in the Kairos card has not been
  checked.
- Not all content has been reviewed against WCAG 2.2.
- Third-party software and embedded content are outside our control.

## Keeping this statement current

We update this statement after each round of accessibility fixes. We aim to
repeat the manual checks once a year, and after a large redesign. Automated
tools find only part of all barriers.

## Reporting a barrier

Open an Accessibility Barrier issue in the repository where you found the
problem. Please include:

- What you were trying to do.
- What happened, and what you expected.
- The page, file, or script involved.
- Your operating system, browser or terminal, and assistive technology.

You never need to share a diagnosis or other medical information.

## What you can expect

We aim to respond to bug reports within 5 business days. This is a target, not a
guarantee. We do not promise a fixed resolution time. If we cannot fix a
barrier, we will explain why and suggest a workaround where possible.

## Contributing

When you change documentation or an interface:

- Use headings in a logical order.
- Write descriptive link text.
- Add alternative text to images.
- Do not use color as the only way to convey information.
- Keep interactive elements usable with a keyboard.
