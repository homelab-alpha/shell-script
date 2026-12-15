#!/usr/bin/env python3

# Filename:    announcement_body.py
# Author:      Homelab-Alpha
# Date:        2026-12-15
# Version:     1.0.0

# Description: Builds the body of the release announcement that the Release
#              Manager posts in GitHub Discussions, from the discussion form in
#              .github/DISCUSSION_TEMPLATE/announcements.yml. The API does not
#              use the form, so the body is written the way GitHub writes a
#              form that a person fills in: a "### <label>" heading and the
#              value for every field, and "_No response_" for an empty optional
#              field. The labels of the form are printed too, because the API
#              does not add them either. The priority label of the form is
#              replaced by one that fits the release: P1 for a hotfix, P2 for a
#              release with breaking changes, and P3 for a cold fix. Other
#              releases keep the priority of the form. The full label names come
#              from .github/labels.yml.
#
#              The script stops with an error when the form no longer has a
#              field it fills, or when no Type option matches, so a change of
#              the form is noticed and does not give a broken announcement.
#              Without the form file it writes the plain body that the Release
#              Manager used before, and no labels.
#
#              Uses the Python standard library only.
#
# Usage:
#   python3 .github/scripts/announcement_body.py \
#     --repo owner/name \
#     --tag v1.2.0 \
#     --bump-type minor \
#     --breaking 0 \
#     --notes release_notes.md \
#     --labels-file announcement_labels.txt \
#     > announcement_body.md
#
# Options:
#   --repo         Repository (owner/name), for the links.
#   --tag          Tag of the release, for example v1.2.0.
#   --bump-type    Bump of the Release Manager: testing, hotfix, coldfix,
#                  patch, minor, or major.
#   --breaking     Number of breaking changes in the release (default: 0).
#   --notes        Path of the release notes (Markdown).
#   --labels-file  Path to write the labels of the form to, one per line.
#   --template     Path of the form (default:
#                  .github/DISCUSSION_TEMPLATE/announcements.yml).
#   --label-list   Path of the label list (default: .github/labels.yml).

import argparse
import logging
import os
import re
import sys

logging.basicConfig(level=logging.INFO, format="announcement_body.py: %(message)s")

TEMPLATE = ".github/DISCUSSION_TEMPLATE/announcements.yml"
LABEL_LIST = ".github/labels.yml"

# A priority label starts with "P" and a digit, for example "P4: negligible".
PRIORITY = re.compile(r"^P\d+:")

# The ids of the form fields this script fills, in the order of the form.
FIELDS = ("announcement-title", "announcement-type", "announcement-details", "action-required", "additional-resources")

NO_RESPONSE = "_No response_"


def parse_form(text):
    """Return the labels and the fields of a form: [{id, type, label, options, required}]."""
    labels = []
    match = re.search(r"^labels:\s*\[(.*)\]\s*$", text, re.MULTILINE)
    if match:
        labels = [item.strip().strip("\"'") for item in match.group(1).split(",") if item.strip()]
    else:
        block = re.search(r"^labels:\s*\n((?:\s+-\s.*\n?)+)", text, re.MULTILINE)
        if block:
            labels = [line.strip()[1:].strip().strip("\"'") for line in block.group(1).splitlines() if line.strip()]

    fields = []
    for chunk in re.split(r"^  - type:\s*", text, flags=re.MULTILINE)[1:]:
        kind = chunk.split("\n", 1)[0].strip()
        field_id = re.search(r"^\s+id:\s*(\S+)\s*$", chunk, re.MULTILINE)
        label = re.search(r"^\s+label:\s*(.+?)\s*$", chunk, re.MULTILINE)
        required = re.search(r"^\s+required:\s*true\s*$", chunk, re.MULTILINE)
        options = []
        block = re.search(r"^\s+options:\s*\n((?:\s+-\s.*\n?)+)", chunk, re.MULTILINE)
        if block:
            options = [line.strip()[1:].strip().strip("\"'") for line in block.group(1).splitlines() if line.strip()]
        fields.append(
            {
                "id": field_id.group(1) if field_id else None,
                "type": kind,
                "label": label.group(1).strip("\"'") if label else None,
                "options": options,
                "required": bool(required),
            }
        )
    return labels, fields


def demote_headings(markdown, levels):
    """Lower every Markdown heading by `levels`, so the notes sit under a field heading."""

    def lower(match):
        return "#" * min(6, len(match.group(1)) + levels) + match.group(2)

    return re.sub(r"^(#{1,6})(\s)", lower, markdown, flags=re.MULTILINE)


def pick_option(options, emoji):
    """Return the dropdown option that starts with `emoji`."""
    for option in options:
        if option.startswith(emoji):
            return option
    return None


def priority_prefix(bump_type, breaking):
    """Return the priority that fits the release ("P1:" ...), or None to keep the priority of the form."""
    if bump_type == "hotfix":
        return "P1:"
    if breaking > 0:
        return "P2:"
    if bump_type == "coldfix":
        return "P3:"
    return None


def set_priority(labels, prefix, label_list):
    """Replace the priority label of the form by the label in the label list that starts with `prefix`."""
    if prefix is None:
        return labels
    names = []
    if os.path.isfile(label_list):
        with open(label_list, encoding="utf-8") as handle:
            names = re.findall(r"name:\s*\"([^\"]+)\"", handle.read())
    match = next((name for name in names if name.startswith(prefix)), None)
    if match is None:
        logging.warning("%s has no label that starts with %s, so the priority of the form stays", label_list, prefix)
        return labels
    return [label for label in labels if not PRIORITY.match(label)] + [match]


def build(args, notes):
    tag = args.tag
    release_url = f"https://github.com/{args.repo}/releases/tag/{tag}"
    changelog_url = f"https://github.com/{args.repo}/blob/main/CHANGELOG.md"

    if args.bump_type == "hotfix":
        intro = f"**{tag}** is a hotfix: an urgent fix of the last release. Please update soon."
        summary = f"{tag} released — urgent fix"
    elif args.bump_type == "coldfix":
        intro = f"**{tag}** is a cold fix: a planned fix of the last release, ready for testing."
        summary = f"{tag} released — planned fix"
    else:
        intro = f"We are happy to announce the release of **{tag}**."
        summary = f"{tag} released"

    warning = ""
    actions = []
    if args.breaking > 0:
        summary += " with breaking changes"
        warning = (
            "> [!WARNING]\n>\n"
            f"> This release has {args.breaking} breaking change(s). Read **Breaking Changes** below before you\n"
            "> update: existing functionality behaves differently.\n\n"
        )
        actions.append("- Read **Breaking Changes** in the details before you update.")
    if args.bump_type == "hotfix":
        actions.append(f"- Update to **{tag}** soon.")

    resources = f"- [Release Notes]({release_url})\n- [Changelog]({changelog_url})"
    return {
        "summary": summary,
        "intro": intro,
        "warning": warning,
        "actions": "\n".join(actions),
        "resources": resources,
        "release_url": release_url,
        "notes": notes.strip(),
    }


def plain_body(parts, tag):
    """The body the Release Manager posted before the form was used."""
    return (
        f"## 📣 {tag} has been released!\n\n{parts['intro']}\n\n{parts['warning']}{parts['notes']}\n\n---\n\n"
        f"📦 **[View the full release on GitHub]({parts['release_url']})**\n\n"
        "Thank you to everyone who contributed to this release! 🙏\n"
    )


def form_body(parts, fields, breaking):
    by_id = {field["id"]: field for field in fields if field["id"]}
    missing = [field_id for field_id in FIELDS if field_id not in by_id]
    if missing:
        logging.error("The form has no field with the id: %s", ", ".join(missing))
        sys.exit(1)

    emoji = "⚠️" if breaking > 0 else "🚀"
    option = pick_option(by_id["announcement-type"]["options"], emoji)
    if option is None:
        logging.error("The Type field has no option that starts with %s", emoji)
        sys.exit(1)

    values = {
        "announcement-title": parts["summary"],
        "announcement-type": option,
        "announcement-details": f"{parts['intro']}\n\n{parts['warning']}{demote_headings(parts['notes'], 2)}",
        "action-required": parts["actions"],
        "additional-resources": parts["resources"],
    }

    sections = []
    for field in fields:
        if field["type"] == "markdown" or not field["id"]:
            continue
        value = values.get(field["id"], "").strip()
        if not value:
            if field["required"]:
                logging.error("The required field %s has no value", field["id"])
                sys.exit(1)
            value = NO_RESPONSE
        sections.append(f"### {field['label']}\n\n{value}")
    return "\n\n".join(sections) + "\n"


def main():
    parser = argparse.ArgumentParser(description="Build the body of a release announcement.")
    parser.add_argument("--repo", required=True)
    parser.add_argument("--tag", required=True)
    parser.add_argument("--bump-type", required=True)
    parser.add_argument("--breaking", type=int, default=0)
    parser.add_argument("--notes", required=True)
    parser.add_argument("--labels-file", required=True)
    parser.add_argument("--template", default=TEMPLATE)
    parser.add_argument("--label-list", default=LABEL_LIST)
    args = parser.parse_args()

    with open(args.notes, encoding="utf-8") as handle:
        notes = handle.read()
    parts = build(args, notes)

    labels = []
    if os.path.isfile(args.template):
        with open(args.template, encoding="utf-8") as handle:
            labels, fields = parse_form(handle.read())
        body = form_body(parts, fields, args.breaking)
        labels = set_priority(labels, priority_prefix(args.bump_type, args.breaking), args.label_list)
    else:
        logging.warning("No %s, so the announcement uses the plain body", args.template)
        body = plain_body(parts, args.tag)

    with open(args.labels_file, "w", encoding="utf-8") as handle:
        handle.write("".join(f"{label}\n" for label in labels))
    sys.stdout.write(body)


if __name__ == "__main__":
    main()
