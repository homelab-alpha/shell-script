#!/usr/bin/env python3

# Filename:    copyright_year.py
# Author:      Homelab-Alpha
# Date:        2026-12-02
# Version:     1.0.0

# Description: Sets the copyright year of the copyright holder to the current
#              year in the tracked text files of the repository, for example
#              "Copyright 2025 Holder" in NOTICE and LICENSE and
#              "© Holder 2025" in README.md. A range such as
#              "Copyright 2024-2025 Holder" keeps its first year and gets the
#              current year as its last. Only lines of the holder change, so
#              the notices of third parties stay as they are.
#
#              Skipped: CHANGELOG.md (history), .github/workflows/ (the
#              workflow token cannot change workflow files), binary files, and
#              files larger than 1 MB.
#
#              The script changes the files in the working tree and writes the
#              changed paths as a JSON list to standard output. The workflow
#              copyright_year.yml commits them.
#
#              Uses the Python standard library only.
#
# Usage:
#   python3 .github/scripts/copyright_year.py --holder "Homelab-Alpha"
#
# Options:
#   --holder   Name of the copyright holder (case-insensitive).
#   --year     Year to write (default: the current year, UTC).
#   --root     Root of the Git repository (default: the current directory).
#   --check    Only report the files that would change; write nothing.

import argparse
import datetime
import json
import logging
import os
import re
import subprocess
import sys

logging.basicConfig(level=logging.INFO, format="copyright_year.py: %(message)s")
logger = logging.getLogger(__name__)

MAX_SIZE = 1024 * 1024
SKIP_FILES = {"CHANGELOG.md"}
SKIP_DIRS = (".github/workflows/",)


def patterns(holder):
    """The copyright notations of the holder; group "year" (or "last" in a range) holds the year to set."""
    name = rf"(?i:{re.escape(holder)})"
    mark = r"(?:Copyright(?: \([cC]\)| ©| &copy;)?|©|&copy;)"
    return (
        # Copyright 2025 Holder, © 2025 Holder, Copyright 2024-2025 Holder
        re.compile(
            rf"(?P<lead>{mark} )(?:(?P<first>\d{{4}})(?P<dash>\s?[-–]\s?)(?P<last>\d{{4}})|(?P<year>\d{{4}}))(?P<tail>,? {name}\b)"
        ),
        # © Holder 2025, © Holder 2024-2025
        re.compile(
            rf"(?P<lead>{mark} {name},? )(?:(?P<first>\d{{4}})(?P<dash>\s?[-–]\s?)(?P<last>\d{{4}})|(?P<year>\d{{4}}))(?P<tail>\b)"
        ),
    )


def update_text(text, holder, year):
    """Return the text with the year of the holder set to the year, and the number of changed notations."""
    changed = 0

    def replace(match):
        nonlocal changed
        if match["year"] is not None:
            new = f"{match['lead']}{year}{match['tail']}"
        elif match["first"] == year:
            # A range that starts in this year is one year.
            new = f"{match['lead']}{year}{match['tail']}"
        else:
            new = f"{match['lead']}{match['first']}{match['dash']}{year}{match['tail']}"
        if new != match[0]:
            changed += 1
        return new

    for pattern in patterns(holder):
        text = pattern.sub(replace, text)
    return text, changed


def tracked_files(root):
    """Yield the paths that Git tracks, without the skipped files and directories."""
    result = subprocess.run(["git", "-C", root, "ls-files", "-z"], capture_output=True, text=True, check=False)
    if result.returncode != 0:
        logger.error("git ls-files failed: %s", result.stderr.strip())
        sys.exit(1)
    for path in result.stdout.split("\0"):
        if not path or path in SKIP_FILES or path.startswith(SKIP_DIRS):
            continue
        yield path


def main():
    parser = argparse.ArgumentParser(description="Set the copyright year of the holder to the current year.")
    parser.add_argument("--holder", required=True)
    parser.add_argument("--year", default=str(datetime.datetime.now(datetime.timezone.utc).year))
    parser.add_argument("--root", default=".")
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()

    if not re.fullmatch(r"\d{4}", args.year):
        logger.error("the year '%s' is not a year of four digits", args.year)
        sys.exit(1)
    if not args.holder.strip():
        logger.error("the holder is empty")
        sys.exit(1)

    changed_files = []
    for path in tracked_files(args.root):
        full = os.path.join(args.root, path)
        if not os.path.isfile(full) or os.path.islink(full) or os.path.getsize(full) > MAX_SIZE:
            continue
        # newline="" keeps the line endings of the file as they are.
        try:
            with open(full, encoding="utf-8", newline="") as handle:
                text = handle.read()
        except (UnicodeDecodeError, OSError):
            continue
        # A NUL byte marks a binary file that happens to decode as UTF-8.
        if "\0" in text:
            continue
        new_text, count = update_text(text, args.holder, args.year)
        if count == 0:
            continue
        changed_files.append(path)
        logger.info("%s: %d notation(s) set to %s", path, count, args.year)
        if not args.check:
            with open(full, "w", encoding="utf-8", newline="") as handle:
                handle.write(new_text)

    if not changed_files:
        logger.info("every copyright year of %s is already %s", args.holder, args.year)
    sys.stdout.write(json.dumps(changed_files) + "\n")


if __name__ == "__main__":
    main()
